using System.Linq.Expressions;
using AbiudPad.Auth;
using AbiudPad.Data;
using AbiudPad.Dtos;
using AbiudPad.Entities;
using AbiudPad.Errors;
using AbiudPad.Options;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Options;

namespace AbiudPad.Services;

/// <summary>Books, their chapters and covers. Every write checks the Writer role and ownership of the book.</summary>
public class BookService(AbiudPadContext db, IOptions<UploadOptions> uploadOptions, ILogger<BookService> logger)
{
    public const long MaxCoverBytes = 2 * 1024 * 1024;

    // Allowed cover extensions and the content type each one must declare. No SVG: it can carry scripts.
    private static readonly Dictionary<string, string> CoverTypes = new()
    {
        [".jpg"] = "image/jpeg",
        [".jpeg"] = "image/jpeg",
        [".png"] = "image/png",
        [".webp"] = "image/webp"
    };

    private static readonly Expression<Func<Book, BookResponse>> ToResponse = b => new BookResponse(
        b.Id,
        b.Title,
        CoverUrl(b.CoverFileName),
        b.Description,
        b.Views,
        b.Rating,
        b.EstimatedReadingHours,
        b.IsPaid,
        b.UpdatedAt,
        new AuthorResponse(b.Author.Id, b.Author.Name),
        b.Categories.OrderBy(c => c.Id).Select(c => new CategoryResponse(c.Id, c.Name)).ToList(),
        b.Chapters.OrderBy(c => c.Id).Select(c => new ChapterSummary(c.Id, c.Title)).ToList());

    /// <summary>
    /// Seed covers are SVGs shipped with the SPA (ClientApp/public); uploads can only be jpg/png/webp
    /// and live in <see cref="UploadOptions.CoversPath"/>, served at /uploads/covers.
    /// </summary>
    public static string? CoverUrl(string? fileName) =>
        fileName is null ? null
        : fileName.EndsWith(".svg", StringComparison.OrdinalIgnoreCase) ? $"/resources/portadas/{fileName}"
        : $"/uploads/covers/{fileName}";

    // Split queries: one join over categories and chapters would return categories x chapters rows per book.
    public Task<List<BookResponse>> ListAsync(CancellationToken ct) =>
        db.Books.AsNoTracking().AsSplitQuery().OrderBy(b => b.Id).Select(ToResponse).ToListAsync(ct);

    public async Task<BookResponse> GetAsync(int bookId, CancellationToken ct) =>
        await db.Books.AsNoTracking().AsSplitQuery().Where(b => b.Id == bookId).Select(ToResponse).SingleOrDefaultAsync(ct)
        ?? throw ProblemException.NotFound("Book");

    public async Task<BookResponse> CreateAsync(CurrentUser user, BookRequest request, CancellationToken ct)
    {
        EnsureWriter(user);
        var book = new Book
        {
            Title = request.Title,
            Description = request.Description,
            IsPaid = request.IsPaid,
            AuthorId = user.Id,
            UpdatedAt = DateTime.UtcNow,
            EstimatedReadingHours = 1,
            Categories = await LoadCategoriesAsync(request.CategoryIds, ct)
        };
        db.Books.Add(book);
        await db.SaveChangesAsync(ct);

        return await GetAsync(book.Id, ct);
    }

    public async Task UpdateAsync(CurrentUser user, int bookId, BookRequest request, CancellationToken ct)
    {
        var book = await GetOwnedBookAsync(user, bookId, ct, includeCategories: true);
        var categories = await LoadCategoriesAsync(request.CategoryIds, ct);

        book.Title = request.Title;
        book.Description = request.Description;
        book.IsPaid = request.IsPaid;
        book.UpdatedAt = DateTime.UtcNow;
        // Internal categories are not offered to writers, so the request never carries them: keep them.
        book.Categories.RemoveAll(c => !c.IsInternal);
        book.Categories.AddRange(categories);
        await db.SaveChangesAsync(ct);
    }

    public async Task DeleteAsync(CurrentUser user, int bookId, CancellationToken ct)
    {
        var book = await GetOwnedBookAsync(user, bookId, ct);
        db.Books.Remove(book);
        await db.SaveChangesAsync(ct);
        DeleteUploadedCover(book.CoverFileName);
    }

    /// <summary>Stores the cover under a server-generated name and deletes the one it replaces.</summary>
    public async Task<CoverResponse> UploadCoverAsync(CurrentUser user, int bookId, IFormFile file, CancellationToken ct)
    {
        var book = await GetOwnedBookAsync(user, bookId, ct);

        if (file.Length == 0 || file.Length > MaxCoverBytes)
            throw BadRequest("The cover must be between 1 byte and 2 MB.");

        var extension = Path.GetExtension(file.FileName).ToLowerInvariant();
        if (!CoverTypes.TryGetValue(extension, out var contentType) || file.ContentType != contentType)
            throw BadRequest("Only jpg, jpeg, png or webp covers are allowed.");

        var header = new byte[12];
        await using (var read = file.OpenReadStream())
            await read.ReadAtLeastAsync(header, header.Length, throwOnEndOfStream: false, ct);
        if (!HasImageSignature(header, contentType))
            throw BadRequest("The file is not a valid image.");

        // The name is ours (a GUID), so it cannot escape the folder or overwrite another cover.
        var fileName = $"{Guid.NewGuid():N}{extension}";
        var folder = uploadOptions.Value.CoversPath;
        Directory.CreateDirectory(folder);
        var path = Path.Combine(folder, fileName);
        await using (var stream = new FileStream(path, FileMode.CreateNew))
            await file.CopyToAsync(stream, ct);

        var previous = book.CoverFileName;
        book.CoverFileName = fileName;
        book.UpdatedAt = DateTime.UtcNow;
        try
        {
            await db.SaveChangesAsync(ct);
        }
        catch
        {
            File.Delete(path);
            throw;
        }

        DeleteUploadedCover(previous);
        logger.LogInformation("User {UserId} uploaded cover {FileName} ({Bytes} bytes) for book {BookId}",
            user.Id, fileName, file.Length, bookId);
        return new CoverResponse(CoverUrl(fileName)!);
    }

    public async Task<List<ChapterSummary>> ListChaptersAsync(int bookId, CancellationToken ct)
    {
        await EnsureBookExistsAsync(bookId, ct);
        return await db.Chapters.AsNoTracking()
            .Where(c => c.BookId == bookId)
            .OrderBy(c => c.Id)
            .Select(c => new ChapterSummary(c.Id, c.Title))
            .ToListAsync(ct);
    }

    public async Task<ChapterResponse> GetChapterAsync(int bookId, int chapterId, CancellationToken ct) =>
        await db.Chapters.AsNoTracking()
            .Where(c => c.BookId == bookId && c.Id == chapterId)
            .Select(c => new ChapterResponse(c.Id, c.BookId, c.Title, c.Content))
            .SingleOrDefaultAsync(ct)
        ?? throw ProblemException.NotFound("Chapter");

    /// <summary>
    /// Chapter ids are numbered per book (MAX + 1). Touching the book's updated_at first takes a row lock
    /// on the book that the transaction holds until commit, so two concurrent adds to the same book run one
    /// after the other and cannot pick the same id. Adds to different books do not block each other.
    /// </summary>
    public async Task<ChapterResponse> AddChapterAsync(CurrentUser user, int bookId, ChapterRequest request, CancellationToken ct)
    {
        EnsureWriter(user);
        await using var transaction = await db.Database.BeginTransactionAsync(ct);
        await db.Books.Where(b => b.Id == bookId)
            .ExecuteUpdateAsync(s => s.SetProperty(b => b.UpdatedAt, DateTime.UtcNow), ct);
        await GetOwnedBookAsync(user, bookId, ct);

        var lastId = await db.Chapters.Where(c => c.BookId == bookId).MaxAsync(c => (int?)c.Id, ct) ?? 0;
        var chapter = new Chapter { BookId = bookId, Id = lastId + 1, Title = request.Title, Content = request.Content };
        db.Chapters.Add(chapter);
        await db.SaveChangesAsync(ct);
        await transaction.CommitAsync(ct);

        return new ChapterResponse(chapter.Id, chapter.BookId, chapter.Title, chapter.Content);
    }

    public async Task UpdateChapterAsync(CurrentUser user, int bookId, int chapterId, ChapterRequest request, CancellationToken ct)
    {
        var chapter = await GetOwnedChapterAsync(user, bookId, chapterId, ct);
        chapter.Title = request.Title;
        chapter.Content = request.Content;
        await db.SaveChangesAsync(ct);
    }

    public async Task DeleteChapterAsync(CurrentUser user, int bookId, int chapterId, CancellationToken ct)
    {
        db.Chapters.Remove(await GetOwnedChapterAsync(user, bookId, chapterId, ct));
        await db.SaveChangesAsync(ct);
    }

    private void EnsureWriter(CurrentUser user)
    {
        if (user.IsWriter) return;
        logger.LogWarning("User {UserId} with role {Role} tried to write a book", user.Id, user.Role);
        throw ProblemException.Forbidden();
    }

    /// <summary>404 if the book does not exist, 403 if the caller is not a writer or not its author.</summary>
    private async Task<Book> GetOwnedBookAsync(CurrentUser user, int bookId, CancellationToken ct, bool includeCategories = false)
    {
        EnsureWriter(user);
        IQueryable<Book> books = includeCategories ? db.Books.Include(b => b.Categories) : db.Books;
        var book = await books.SingleOrDefaultAsync(b => b.Id == bookId, ct) ?? throw ProblemException.NotFound("Book");
        if (book.AuthorId == user.Id) return book;

        logger.LogWarning("User {UserId} tried to modify book {BookId} of author {AuthorId}", user.Id, bookId, book.AuthorId);
        throw ProblemException.Forbidden();
    }

    private async Task<Chapter> GetOwnedChapterAsync(CurrentUser user, int bookId, int chapterId, CancellationToken ct)
    {
        await GetOwnedBookAsync(user, bookId, ct);
        return await db.Chapters.SingleOrDefaultAsync(c => c.BookId == bookId && c.Id == chapterId, ct)
            ?? throw ProblemException.NotFound("Chapter");
    }

    private async Task EnsureBookExistsAsync(int bookId, CancellationToken ct)
    {
        if (!await db.Books.AnyAsync(b => b.Id == bookId, ct))
            throw ProblemException.NotFound("Book");
    }

    /// <summary>Every id must name a category a writer can pick (not internal), otherwise 400.</summary>
    private async Task<List<Category>> LoadCategoriesAsync(List<int> ids, CancellationToken ct)
    {
        var distinct = ids.Distinct().ToList();
        var categories = await db.Categories.Where(c => distinct.Contains(c.Id) && !c.IsInternal).ToListAsync(ct);
        if (categories.Count != distinct.Count)
            throw BadRequest("Unknown category.");
        return categories;
    }

    private void DeleteUploadedCover(string? fileName)
    {
        // Seed covers are not in the uploads folder, so File.Delete finds nothing for them (it ignores missing files).
        if (fileName is not null)
            File.Delete(Path.Combine(uploadOptions.Value.CoversPath, Path.GetFileName(fileName)));
    }

    private static ProblemException BadRequest(string title) => new(StatusCodes.Status400BadRequest, title);

    /// <summary>Compares the first bytes of the file with the signature of the declared format.</summary>
    internal static bool HasImageSignature(byte[] h, string contentType) => contentType switch
    {
        "image/jpeg" => h[0] == 0xFF && h[1] == 0xD8 && h[2] == 0xFF,
        "image/png" => h.AsSpan(0, 8).SequenceEqual(new byte[] { 0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A }),
        "image/webp" => h.AsSpan(0, 4).SequenceEqual("RIFF"u8) && h.AsSpan(8, 4).SequenceEqual("WEBP"u8),
        _ => false
    };
}

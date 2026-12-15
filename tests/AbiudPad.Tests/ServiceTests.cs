using System.ComponentModel.DataAnnotations;
using System.IdentityModel.Tokens.Jwt;
using System.Reflection;
using AbiudPad.Auth;
using AbiudPad.Data;
using AbiudPad.Dtos;
using AbiudPad.Entities;
using AbiudPad.Errors;
using AbiudPad.Options;
using AbiudPad.Services;
using Microsoft.Data.Sqlite;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging.Abstractions;
using Xunit;
using MsOptions = Microsoft.Extensions.Options.Options;

namespace AbiudPad.Tests;

/// <summary>Services against an in-memory SQLite database, seeded with two writers, a reader and one book.</summary>
public sealed class ServiceTests : IDisposable
{
    private const string Password = "secreto123";
    private static readonly CurrentUser Author = new(1, Roles.Writer);
    private static readonly CurrentUser OtherAuthor = new(2, Roles.Writer);
    private static readonly CurrentUser Reader = new(3, Roles.Reader);
    private static readonly BookRequest Request = new("Otro título", "Descripción", false, [1, 2, 3]);

    private readonly SqliteConnection connection = new("DataSource=:memory:");
    private readonly AbiudPadContext db;

    public ServiceTests()
    {
        connection.Open();
        db = new AbiudPadContext(new DbContextOptionsBuilder<AbiudPadContext>().UseSqlite(connection).Options);
        // SQLite has no varchar(max) (Chapter.Content), so create the schema from the script with TEXT instead.
        db.Database.ExecuteSqlRaw(db.Database.GenerateCreateScript().Replace("varchar(max)", "TEXT"));

        var hash = AuthService.HashPassword(Password);
        db.Users.AddRange(
            new User { Id = 1, Name = "Autora", Email = "autora@test", PasswordHash = hash, Role = Roles.Writer },
            new User { Id = 2, Name = "Otro", Email = "otro@test", PasswordHash = hash, Role = Roles.Writer },
            new User { Id = 3, Name = "Lector", Email = "lector@test", PasswordHash = hash, Role = Roles.Reader });
        db.Categories.AddRange(Enumerable.Range(1, 3).Select(i => new Category { Id = i, Name = $"Categoría {i}" }));
        db.Books.Add(new Book { Id = 1, Title = "Libro", Description = "D", AuthorId = 1 });
        db.SaveChanges();
        db.ChangeTracker.Clear();
    }

    public void Dispose()
    {
        db.Dispose();
        connection.Dispose();
    }

    private AuthService Auth() => new(db,
        MsOptions.Create(new JwtOptions { Key = new string('k', 32), Issuer = "test", Audience = "test" }),
        NullLogger<AuthService>.Instance);

    private BookService Books() => new(db,
        MsOptions.Create(new UploadOptions { CoversPath = Path.GetTempPath() }),
        NullLogger<BookService>.Instance);

    private static CancellationToken Ct => TestContext.Current.CancellationToken;

    [Fact]
    public void Password_hashes_are_salted_and_never_the_password()
    {
        var first = AuthService.HashPassword(Password);
        Assert.NotEqual(Password, first);
        Assert.NotEqual(first, AuthService.HashPassword(Password));
    }

    [Fact]
    public async Task Login_with_the_right_password_returns_a_token_with_the_role()
    {
        var token = await Auth().LoginAsync(new LoginRequest("autora@test", Password), Ct);

        var claims = new JwtSecurityTokenHandler().ReadJwtToken(token).Claims;
        Assert.Contains(claims, c => c.Value == Roles.Writer);
    }

    [Theory]
    [InlineData("autora@test", "incorrecta")]
    [InlineData("nadie@test", Password)]
    public async Task Login_fails_with_401_for_a_wrong_password_or_unknown_email(string email, string password)
    {
        var error = await Assert.ThrowsAsync<ProblemException>(() => Auth().LoginAsync(new LoginRequest(email, password), Ct));
        Assert.Equal(401, error.StatusCode);
    }

    [Fact]
    public async Task Another_author_cannot_update_or_delete_a_book()
    {
        var update = await Assert.ThrowsAsync<ProblemException>(() => Books().UpdateAsync(OtherAuthor, 1, Request, Ct));
        var delete = await Assert.ThrowsAsync<ProblemException>(() => Books().DeleteAsync(OtherAuthor, 1, Ct));

        Assert.Equal(403, update.StatusCode);
        Assert.Equal(403, delete.StatusCode);
        Assert.Equal("Libro", (await Books().GetAsync(1, Ct)).Title);
    }

    [Fact]
    public async Task A_reader_cannot_create_books()
    {
        var error = await Assert.ThrowsAsync<ProblemException>(() => Books().CreateAsync(Reader, Request, Ct));
        Assert.Equal(403, error.StatusCode);
    }

    [Fact]
    public async Task The_author_can_update_and_delete_their_book()
    {
        await Books().UpdateAsync(Author, 1, Request, Ct);
        Assert.Equal("Otro título", (await Books().GetAsync(1, Ct)).Title);

        await Books().DeleteAsync(Author, 1, Ct);
        var error = await Assert.ThrowsAsync<ProblemException>(() => Books().GetAsync(1, Ct));
        Assert.Equal(404, error.StatusCode);
    }

    [Fact]
    public async Task Chapter_ids_are_numbered_per_book()
    {
        var other = await Books().CreateAsync(Author, Request, Ct);
        var chapter = new ChapterRequest("Capítulo", "");

        var first = await Books().AddChapterAsync(Author, 1, chapter, Ct);
        var second = await Books().AddChapterAsync(Author, 1, chapter, Ct);
        var firstOfOther = await Books().AddChapterAsync(Author, other.Id, chapter, Ct);
        await Books().DeleteChapterAsync(Author, 1, second.Id, Ct);
        var third = await Books().AddChapterAsync(Author, 1, chapter, Ct);

        Assert.Equal([1, 2, 1, 2], new[] { first.Id, second.Id, firstOfOther.Id, third.Id });
    }

    [Theory]
    [InlineData(Roles.Reader, true)]
    [InlineData(Roles.Writer, true)]
    [InlineData("Admin", false)]
    [InlineData("writer", false)]
    public void Registration_accepts_only_the_reader_and_writer_roles(string role, bool valid)
    {
        // Record attributes sit on the constructor parameter, which is where MVC validation reads them.
        var allowList = typeof(RegisterRequest).GetConstructors().Single().GetParameters()
            .Single(p => p.Name == nameof(RegisterRequest.Role))
            .GetCustomAttribute<AllowedValuesAttribute>()!;
        Assert.Equal(valid, allowList.IsValid(role));
    }
}

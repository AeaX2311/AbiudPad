using System.ComponentModel.DataAnnotations;

namespace AbiudPad.Dtos;

/// <summary>Create or update a book. Views, rating, author and cover are set by the server.</summary>
public record BookRequest(
    [Required, MaxLength(100)] string Title,
    [Required, MaxLength(500)] string Description,
    bool IsPaid,
    [Required] List<int> CategoryIds);

/// <summary>A book without chapter bodies; chapter content comes from the chapter endpoint.</summary>
public record BookResponse(
    int Id,
    string Title,
    string? CoverUrl,
    string Description,
    int Views,
    decimal Rating,
    decimal EstimatedReadingHours,
    bool IsPaid,
    DateTime UpdatedAt,
    AuthorResponse Author,
    List<CategoryResponse> Categories,
    List<ChapterSummary> Chapters);

public record AuthorResponse(int Id, string Name);

public record CoverResponse(string CoverUrl);

public record CategoryResponse(int Id, string Name);

public record ChapterRequest(
    [Required, MaxLength(50)] string Title,
    [Required(AllowEmptyStrings = true)] string Content);

public record ChapterSummary(int Id, string Title);

public record ChapterResponse(int Id, int BookId, string Title, string Content);

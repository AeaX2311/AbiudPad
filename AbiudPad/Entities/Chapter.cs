namespace AbiudPad.Entities;

/// <summary>Key (BookId, Id): chapter ids are numbered per book, see BookService.AddChapterAsync.</summary>
public class Chapter
{
    public int Id { get; set; }
    public int BookId { get; set; }
    public required string Title { get; set; }
    public required string Content { get; set; }

    public Book Book { get; set; } = null!;
}

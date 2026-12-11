namespace AbiudPad.Entities;

public class Book
{
    public int Id { get; set; }
    public required string Title { get; set; }
    public string? CoverFileName { get; set; }
    public required string Description { get; set; }
    public int Views { get; set; }
    public decimal Rating { get; set; }
    public decimal EstimatedReadingHours { get; set; }
    public int AuthorId { get; set; }
    public DateTime UpdatedAt { get; set; }
    public bool IsPaid { get; set; }

    public User Author { get; set; } = null!;
    public List<Category> Categories { get; set; } = [];
    public List<Chapter> Chapters { get; set; } = [];
}

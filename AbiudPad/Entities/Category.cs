namespace AbiudPad.Entities;

public class Category
{
    public int Id { get; set; }
    public required string Name { get; set; }

    /// <summary>Internal categories belong to the community book and are not offered to writers.</summary>
    public bool IsInternal { get; set; }

    public List<Book> Books { get; set; } = [];
}

namespace AbiudPad.Models;

public partial class WCapitulo {
    public int IdLibro { get; set; }
    public int? IdCapitulo { get; set; }
    public string? Titulo { get; set; } = null!;
    public string? Contenido { get; set; } = null!;
    public virtual WLibro Libro { get; set; } = null!;

    public WCapitulo() { }

    public WCapitulo(int idLibro, int? idCapitulo, string? titulo, string? contenido) {
        IdLibro = idLibro;
        IdCapitulo = idCapitulo;
        Titulo = titulo;
        Contenido = contenido;
    }

    public override bool Equals(object? obj) {
        return obj != null && obj.GetType() == GetType() && IdLibro == ((WCapitulo) obj).IdLibro && IdCapitulo == ((WCapitulo) obj).IdCapitulo;
    }

    public override int GetHashCode() { return IdLibro.GetHashCode() ^ IdCapitulo.GetHashCode(); }
}
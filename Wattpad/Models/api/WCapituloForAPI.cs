namespace Wattpad.Models;

public class WCapituloForAPI
{
    public int? IdLibro { get; set; } = null!;

    public int? IdCapitulo { get; set; } = null!;
    
    public string? Titulo { get; set; } = null!;

    public string Contenido { get; set; } = null!;
}

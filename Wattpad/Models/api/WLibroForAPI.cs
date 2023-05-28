namespace Wattpad.Models;

public class WLibroForAPI
{
    public int? IdLibro { get; set; } = null!;
    
    public string? Nombre { get; set; } = null!;

    public string PortadaNombreImagen { get; set; } = null!;

    public string Descripcion { get; set; } = null!;

    public int Vistas { get; set; }

    public decimal Estrellas { get; set; }

    public decimal HorasLecturaEstimadas { get; set; }

    public int IdUsuarioAutor { get; set; }

    public bool EsHistoriaPagada { get; set; }

    public List<string> Categorias { get; set; } = new List<string>();
}

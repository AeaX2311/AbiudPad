using System.ComponentModel.DataAnnotations;

namespace AbiudPad.Models;

public class WLibroForAPI
{
    public int? IdLibro { get; set; }

    [Required, MaxLength(100)]
    public string? Nombre { get; set; }

    // Ignored on write: only SubirImagen sets the cover file name.
    [MaxLength(200)]
    public string? PortadaNombreImagen { get; set; }

    [Required, MaxLength(500)]
    public string Descripcion { get; set; } = null!;

    public int Vistas { get; set; }

    public decimal Estrellas { get; set; }

    public decimal HorasLecturaEstimadas { get; set; }

    // Ignored on write: the author is the logged-in user.
    public int IdUsuarioAutor { get; set; }

    public bool EsHistoriaPagada { get; set; }

    public List<string> Categorias { get; set; } = new List<string>();
}

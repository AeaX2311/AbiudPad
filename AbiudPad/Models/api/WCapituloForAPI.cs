using System.ComponentModel.DataAnnotations;

namespace AbiudPad.Models;

public class WCapituloForAPI
{
    [Required]
    public int? IdLibro { get; set; }

    public int? IdCapitulo { get; set; }

    [MaxLength(50)]
    public string? Titulo { get; set; }

    public string? Contenido { get; set; }
}

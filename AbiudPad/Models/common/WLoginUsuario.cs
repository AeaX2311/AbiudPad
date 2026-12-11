using System.ComponentModel.DataAnnotations;

namespace AbiudPad.Models;

public class WLoginUsuario
{
    [Required, MaxLength(200)]
    public string? CorreoElectronico { get; set; }

    [Required, MaxLength(100)]
    public string? Contrasenia { get; set; }
}

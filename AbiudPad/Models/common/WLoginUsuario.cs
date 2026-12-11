using System.ComponentModel.DataAnnotations;

namespace Wattpad.Models;

public class WLoginUsuario
{
    [Required, MaxLength(200)]
    public string? CorreoElectronico { get; set; }

    [Required, MaxLength(100)]
    public string? Contrasenia { get; set; }
}

using System.ComponentModel.DataAnnotations;

namespace AbiudPad.Models;

/// <summary>Body of POST api/WUsuario (sign-up).</summary>
public class WRegistroUsuarioForAPI
{
    [Required, MaxLength(100)]
    public string Nombre { get; set; } = null!;

    [Required, EmailAddress, MaxLength(200)]
    public string CorreoElectronico { get; set; } = null!;

    [Required]
    public DateTime? FechaNacimiento { get; set; }

    // Upper bound only limits hashing cost.
    [Required, MinLength(6), MaxLength(100)]
    public string Contrasenia { get; set; } = null!;

    /// <summary>"L" = lector, "A" = autor (elegido al registrarse).</summary>
    [Required, RegularExpression("^[LA]$")]
    public string TipoUsuario { get; set; } = null!;
}

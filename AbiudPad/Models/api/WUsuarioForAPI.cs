using System.ComponentModel.DataAnnotations;

namespace AbiudPad.Models;

/// <summary>Body of PUT api/WUsuario (self update). The user type cannot be changed.</summary>
public class WUsuarioForAPI
{
    [Required, MaxLength(100)]
    public string? Nombre { get; set; }

    [Required, EmailAddress, MaxLength(200)]
    public string? CorreoElectronico { get; set; }

    [Required]
    public DateTime? FechaNacimiento { get; set; }

    [Required, Range(1, 3)]
    public int? IdTipoMembresia { get; set; }
}

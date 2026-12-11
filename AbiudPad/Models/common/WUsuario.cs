using System.ComponentModel.DataAnnotations.Schema;

namespace AbiudPad.Models;

public partial class WUsuario {
    [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
    public int? IdUsuario { get; set; } = null!;

    public string? Nombre { get; set; } = null!;

    public string? CorreoElectronico { get; set; } = null!;

    public DateTime? FechaNacimiento { get; set; } = null!;

    public string? Contrasenia { get; set; } = null!;

    public string? TipoUsuario { get; set; } = null!;

    public int? IdTipoMembresia { get; set; } = null!;

    public virtual ICollection<WLibro> WLibros { get; } = new List<WLibro>();
}

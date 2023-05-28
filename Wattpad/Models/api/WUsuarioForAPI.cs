namespace Wattpad.Models;

public class WUsuarioForAPI
{
    public string? Nombre { get; set; } = null!;

    public string? CorreoElectronico { get; set; } = null!;

    public DateTime? FechaNacimiento { get; set; } = null!;

    public string? TipoUsuario { get; set; } = null!;

    public int? IdTipoMembresia { get; set; } = null!;

}

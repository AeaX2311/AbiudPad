namespace AbiudPad.Models;

/// <summary>User data returned by the API. Never carries the password.</summary>
public record WUsuarioResponse(int? IdUsuario, string? Nombre, string? CorreoElectronico, DateTime? FechaNacimiento, string? TipoUsuario, int? IdTipoMembresia)
{
    public static WUsuarioResponse From(WUsuario u) =>
        new(u.IdUsuario, u.Nombre, u.CorreoElectronico, u.FechaNacimiento, u.TipoUsuario, u.IdTipoMembresia);
}

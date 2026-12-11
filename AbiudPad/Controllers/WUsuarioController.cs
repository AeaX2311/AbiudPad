using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using Microsoft.IdentityModel.Tokens;
using AbiudPad.Models;

namespace AbiudPad.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class WUsuarioController : ControllerBase
    {
        private static readonly PasswordHasher<WUsuario> _hasher = new();

        private readonly AbiudPadContext _context;

        private IConfiguration _config;

        public WUsuarioController(AbiudPadContext context, IConfiguration config)
        {
            _context = context;
            _config = config;
        }

        private int UsuarioId => int.Parse(User.FindFirstValue(ClaimTypes.NameIdentifier)!);

        /// <summary>
        /// Agrega un nuevo usuario (registro). La membresia siempre inicia en 1 (Basica).
        /// </summary>
        /// <param name="registro">Datos del usuario a registrar</param>
        [HttpPost]
        public IActionResult Post([FromBody] WRegistroUsuarioForAPI registro)
        {
            //Verificar que no haya un usuario duplicado
            if (_context.WUsuarios.Any(u => u.CorreoElectronico == registro.CorreoElectronico))
                return StatusCode(StatusCodes.Status409Conflict, new { message = "Ya existe un usuario con ese correo electronico." });

            var usuario = new WUsuario
            {
                Nombre = registro.Nombre,
                CorreoElectronico = registro.CorreoElectronico,
                FechaNacimiento = registro.FechaNacimiento,
                TipoUsuario = registro.TipoUsuario,
                IdTipoMembresia = 1
            };
            usuario.Contrasenia = _hasher.HashPassword(usuario, registro.Contrasenia);

            _context.WUsuarios.Add(usuario);
            _context.SaveChanges();
            return StatusCode(StatusCodes.Status201Created, WUsuarioResponse.From(usuario));
        }

        /// <summary>
        /// Actualiza el usuario logeado (solo a si mismo). No permite cambiar el tipo de usuario.
        /// Regresa un token nuevo con los datos actualizados.
        /// </summary>
        /// <param name="usuario">Usuario actualizado</param>
        [HttpPut]
        [Authorize]
        public IActionResult Put([FromBody] WUsuarioForAPI usuario)
        {
            var usuarioEncontrado = _context.WUsuarios.Find(UsuarioId);
            if (usuarioEncontrado == null)
                return NotFound(new { mensaje = "Usuario no encontrado." });

            if (_context.WUsuarios.Any(u => u.CorreoElectronico == usuario.CorreoElectronico && u.IdUsuario != usuarioEncontrado.IdUsuario))
                return StatusCode(StatusCodes.Status409Conflict, new { message = "Ya existe un usuario con ese correo electronico." });

            usuarioEncontrado.Nombre = usuario.Nombre;
            usuarioEncontrado.CorreoElectronico = usuario.CorreoElectronico;
            usuarioEncontrado.FechaNacimiento = usuario.FechaNacimiento;
            usuarioEncontrado.IdTipoMembresia = usuario.IdTipoMembresia;
            _context.SaveChanges();

            return Ok(new { token = GenerarToken(usuarioEncontrado) });
        }

        /// <summary>
        /// Obtiene el usuario que se encuentra logeado (desde la base de datos, sin contraseña).
        /// </summary>
        [HttpGet]
        [Route("GetUsuarioLogeado")]
        [Authorize]
        public IActionResult GetUsuarioLogeado()
        {
            var usuario = _context.WUsuarios.Find(UsuarioId);
            if (usuario == null)
                return NotFound(new { mensaje = "Usuario no encontrado." });

            return Ok(WUsuarioResponse.From(usuario));
        }

        /// <summary>
        /// Valida correo y contraseña y regresa un token de acceso.
        /// Correo inexistente y contraseña incorrecta regresan el mismo error.
        /// </summary>
        /// <param name="loginUsuario">Modelo tipo login usuario del usuario que se quiere loguear</param>
        [HttpPost]
        [Route("Login")]
        public async Task<ActionResult> Login([FromBody] WLoginUsuario loginUsuario)
        {
            var usuario = await _context.WUsuarios.SingleOrDefaultAsync(u => u.CorreoElectronico == loginUsuario.CorreoElectronico);
            var resultado = usuario == null
                ? PasswordVerificationResult.Failed
                : _hasher.VerifyHashedPassword(usuario, usuario.Contrasenia ?? "", loginUsuario.Contrasenia!);

            if (usuario == null || resultado == PasswordVerificationResult.Failed)
                return Unauthorized(new { mensaje = "Nombre de usuario o contraseña incorrectos." });

            if (resultado == PasswordVerificationResult.SuccessRehashNeeded)
            {
                usuario.Contrasenia = _hasher.HashPassword(usuario, loginUsuario.Contrasenia!);
                await _context.SaveChangesAsync();
            }

            return Ok(new { token = GenerarToken(usuario) });
        }

        /// <summary>
        /// Genera un token de acceso para el usuario. El token expira en 1 hora.
        /// </summary>
        /// <param name="usuario">Usuario para el que se genera el token</param>
        private string GenerarToken(WUsuario usuario)
        {
            // Two Role claims: user type ("A"/"L") and membership id. Stage 4 redesigns the claims.
            var claims = new[]
            {
                new Claim(ClaimTypes.NameIdentifier, usuario.IdUsuario.ToString()??""),
                new Claim(ClaimTypes.Name, usuario.Nombre??""),
                new Claim(ClaimTypes.Role, usuario.TipoUsuario??""),
                new Claim(ClaimTypes.Role, usuario.IdTipoMembresia.ToString()??"")
            };

            var securityKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(_config["JWT:key"]!));
            var credentials = new SigningCredentials(securityKey, SecurityAlgorithms.HmacSha256);
            var token = new JwtSecurityToken(
                _config["JWT:issuer"],
                _config["JWT:audience"],
                claims,
                expires: DateTime.UtcNow.AddHours(1),
                signingCredentials: credentials
            );

            return new JwtSecurityTokenHandler().WriteToken(token);
        }
    }
}

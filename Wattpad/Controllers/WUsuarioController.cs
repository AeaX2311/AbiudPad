using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Primitives;
using Microsoft.IdentityModel.Tokens;
using Wattpad.Models;

namespace Wattpad.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class WUsuarioController : ControllerBase
    {
        private readonly WattpadContext _context;

        private IConfiguration _config;

        public WUsuarioController(WattpadContext context, IConfiguration config)
        {
            _context = context;
            _config = config;
        }

        /// <summary>
        /// Obtiene todos los usuarios.
        /// Este metodo solo sera utilizado como auxiliar para CRUD de usuarios.
        /// </summary>            
        [HttpGet]
        [Route("GetAll")]
        public IActionResult GetAll()
        {
            List<WUsuario> usuarios = _context.WUsuarios.ToList();
            return StatusCode(StatusCodes.Status200OK, usuarios);
        }

        /// <summary>
        /// Agrega un nuevo usuario.
        /// </summary>
        /// <param name="usuario">Usuario a agregar</param>
        [HttpPost]
        public IActionResult Post([FromBody] WUsuario usuario)
        {
            if (usuario == null)
                return BadRequest(new { message = "Usuario no puede ser nulo." });

            //Verificar que no haya un usuario duplicado
            if (_context.WUsuarios.SingleOrDefault(u => u.CorreoElectronico == usuario.CorreoElectronico) != null)
                return StatusCode(StatusCodes.Status409Conflict, new { message = "Ya existe un usuario con ese correo electronico." });

            _context.WUsuarios.Add(usuario);
            _context.SaveChanges();
            return StatusCode(StatusCodes.Status201Created, usuario);
        }

        /// <summary>
        /// Elimina un usuario.
        /// </summary>
        /// <param name="id">Id del usuario a eliminar</param>        
        [HttpDelete("{id}")]
        [Authorize]
        public IActionResult Delete(int id)
        {
            var usuario = _context.WUsuarios.Find(id);
            if (usuario == null)
                return BadRequest(new { mensaje = "Usuario no encontrado." });
            _context.WUsuarios.Remove(usuario);
            _context.SaveChanges();
            return StatusCode(StatusCodes.Status200OK, usuario);
        }

        /// <summary>
        /// Actualiza un usuario.
        /// </summary>
        /// <param name="usuario">Usuario actualizado</param>
        [HttpPut]
        [Authorize]
        public IActionResult Put([FromBody] WUsuarioForAPI usuario)
        {
            if (usuario == null)
                return BadRequest(new { mensaje = "Usuario no puede ser nulo." });

            if (Request.Headers.TryGetValue("idUsuario", out StringValues headerValues))
            {
                int idUsuario = int.Parse(headerValues.FirstOrDefault() ?? "-1");
                var usuarioEncontrado = _context.WUsuarios.Find(idUsuario);
                if (usuarioEncontrado == null)
                    return BadRequest(new { mensaje = "Usuario no encontrado." });

                usuarioEncontrado.Nombre = usuario.Nombre;
                usuarioEncontrado.CorreoElectronico = usuario.CorreoElectronico;
                usuarioEncontrado.FechaNacimiento = usuario.FechaNacimiento;
                usuarioEncontrado.TipoUsuario = usuario.TipoUsuario;
                usuarioEncontrado.IdTipoMembresia = usuario.IdTipoMembresia;

                _context.WUsuarios.Update(usuarioEncontrado);
                _context.SaveChanges();

                return StatusCode(StatusCodes.Status200OK, usuarioEncontrado);
            }

            return BadRequest(new { mensaje = "No se pudo obtener el id del usuario logeado." });
        }

        /// <summary>
        /// Obtiene el usuario que se encuentra logeado.
        /// </summary>
        [HttpGet]
        [Route("GetUsuarioLogeado")]
        [Authorize]
        public IActionResult GetUsuarioLogeado()
        {
            var currentUser = getUsuarioLogeado();
            if (currentUser == null)
                return BadRequest(new { mensaje = "Usuario no encontrado." });

            return StatusCode(StatusCodes.Status200OK, currentUser);
        }

        /// <summary>
        /// Determina si un usuario que se intenta logear, en realidad existe.
        /// </summary>
        /// <param name="loginUsuario">Modelo tipo login usuario del usuario que se quiere loguear</param>
        [HttpPost]
        [Route("Login")]
        public async Task<ActionResult> Login([FromBody] WLoginUsuario loginUsuario)
        {
            var usuario = await _context.WUsuarios.SingleOrDefaultAsync(u => u.Contrasenia == loginUsuario.Contrasenia && u.CorreoElectronico == loginUsuario.CorreoElectronico);

            if (usuario == null)
                return BadRequest(new { mensaje = "Nombre de usuario o contraseña incorrectos." });

            // Generar token de acceso
            var token = GenerarToken(usuario);
            return Ok(new { token = token });
        }

        /// <summary>
        /// Genera un token de acceso para el usuario.
        /// El token expira en 1 hora.        
        /// </summary>
        /// <param name="usuario">Usuario para el que se genera el token</param>
        private string GenerarToken(WUsuario usuario)
        {
            var claims = new[]
            {
                new Claim(ClaimTypes.NameIdentifier, usuario.IdUsuario.ToString()??""),
                new Claim(ClaimTypes.Name, usuario.Nombre??""),
                new Claim(ClaimTypes.Email, usuario.CorreoElectronico??""),
                new Claim(ClaimTypes.DateOfBirth, usuario.FechaNacimiento.ToString()??""),
                new Claim(ClaimTypes.Role, usuario.TipoUsuario??""),
                new Claim(ClaimTypes.Role, usuario.IdTipoMembresia.ToString()??"")
            };

            var securityKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(_config.GetSection("JWT:key").Value ?? ""));
            var credentials = new SigningCredentials(securityKey, SecurityAlgorithms.HmacSha256);
            var token = new JwtSecurityToken(
                _config.GetSection("JWT:issuer").Value,
                _config.GetSection("JWT:audience").Value,
                claims,
                expires: DateTime.Now.AddHours(5),
                signingCredentials: credentials
            );

            return new JwtSecurityTokenHandler().WriteToken(token);
        }

        /// <summary>
        /// Obtiene el usuario que se encuentra logeado y lo busca en .
        /// </summary>
        private WUsuario? getUsuarioLogeado()
        {
            var identity = HttpContext.User.Identity as ClaimsIdentity;
            if (identity == null) return null;

            var id = identity.FindFirst(ClaimTypes.NameIdentifier)?.Value ?? "-1";
            if (id == "-1") return null;

            return new WUsuario
            {
                IdUsuario = int.Parse(id),
                Nombre = identity.FindFirst(ClaimTypes.Name)?.Value,
                CorreoElectronico = identity.FindFirst(ClaimTypes.Email)?.Value,
                FechaNacimiento = DateTime.Parse(identity.FindFirst(ClaimTypes.DateOfBirth)?.Value ?? ""),
                TipoUsuario = identity.FindFirst(ClaimTypes.Role)?.Value,
                IdTipoMembresia = int.Parse(identity.FindAll(ClaimTypes.Role).ElementAt(1)?.Value ?? "1")
            };
        }
    }
}

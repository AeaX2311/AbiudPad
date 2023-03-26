using System.Web;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using Wattpad.Models;

namespace Wattpad.Controllers {
    [Route("api/[controller]")]
    [ApiController]
    public class WUsuarioController : ControllerBase {
        private readonly WattpadContext _context;

        public WUsuarioController(WattpadContext context) {
            _context = context;
        }

        // GET: api/WUsuario        
        [HttpGet]
        public IActionResult Get() {
            List<WUsuario> usuarios = _context.WUsuarios.ToList();
            return StatusCode(StatusCodes.Status200OK, usuarios);
        }

        // GET: api/WUsuario/IniciarSesion?correoElectronico=correoElectronico&contrasenia=contrasenia
        [HttpGet]
        [Route("IniciarSesion")]
        public IActionResult Get([FromQuery(Name = "correoElectronico")] string correoElectronico, [FromQuery(Name = "contrasenia")] string contrasenia) {        
            WUsuario? usuarioEncontrado = _context.WUsuarios
                .Where(u =>u.CorreoElectronico == HttpUtility.UrlDecode(correoElectronico) && u.Contrasenia == HttpUtility.UrlDecode(contrasenia)).FirstOrDefault();

            if(usuarioEncontrado == null)
                return StatusCode(StatusCodes.Status404NotFound, "Usuario no encontrado");
            else
                return StatusCode(StatusCodes.Status200OK, usuarioEncontrado);
        }

        [HttpPost]
        [Route("Login")]
        public async Task<ActionResult> Login(WUsuario model)
        {
            model.Contrasenia = "q";
            model.CorreoElectronico = "alan@wp.com";
            var usuario = await _context.WUsuarios.SingleOrDefaultAsync(u => u.Contrasenia == model.Contrasenia && u.CorreoElectronico == model.CorreoElectronico);
            
            if (usuario == null)
            {
                return BadRequest(new { mensaje = "Nombre de usuario o contraseña incorrectos." });
            }
            
            // Generar token de acceso
            // ...
            
            return Ok("TOKEN_DE_ACCESO");
        }

        // POST: api/WUsuario/
        [HttpPost]
        public IActionResult Post([FromBody] WUsuario usuario) {
            _context.WUsuarios.Add(usuario);
            _context.SaveChanges();
            return StatusCode(StatusCodes.Status201Created, usuario);
        }

        // DELETE: api/WUsuario
        [HttpDelete]
        public IActionResult Delete([FromBody] WUsuario usuario) {
            _context.WUsuarios.Remove(usuario);
            _context.SaveChanges();
            return StatusCode(StatusCodes.Status200OK, usuario);
        }

        // PUT: api/WUsuario
        [HttpPut]
        public IActionResult Put([FromBody] WUsuario usuario) {
            _context.WUsuarios.Update(usuario);
            _context.SaveChanges();
            return StatusCode(StatusCodes.Status200OK, usuario);
        }
    }
}

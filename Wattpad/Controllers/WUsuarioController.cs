using Microsoft.AspNetCore.Mvc;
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

        // GET: api/WUsuario/usuario
        [HttpGet]
        public IActionResult Get([FromBody] WUsuario usuario) {
            WUsuario? usuarioEncontrado = _context.WUsuarios
                .Where(u =>
                    (u.CorreoElectronico == usuario.CorreoElectronico || u.Nombre == usuario.Nombre) //Validar por nombre o por correo
                    && u.Contrasenia == usuario.Contrasenia
                ).FirstOrDefault();
            return StatusCode(StatusCodes.Status200OK, usuarioEncontrado);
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

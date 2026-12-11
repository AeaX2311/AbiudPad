using Microsoft.AspNetCore.Mvc;
using Wattpad.Models;

namespace Wattpad.Controllers {
    [Route("api/[controller]")]
    [ApiController]
    public class WCategoriaController : ControllerBase {
        private readonly WattpadContext _context;

        public WCategoriaController(WattpadContext context) {
            _context = context;
        }

        /// <summary>
        /// Obtener todas las categorias -> api/WCategoria/GetAll
        /// </summary>
        [HttpGet]
        [Route("GetAll")]
        public IActionResult Get() {
            List<WCategoria> categorias = _context.WCategorias.ToList();

            //Eliminar de mi listado las categorias con id 16 al 20 (Son exclusivas de la app)
            categorias.RemoveAll(c => c.IdCategoria >= 16 && c.IdCategoria <= 20);

            return StatusCode(StatusCodes.Status200OK, categorias);
        }
    }
}

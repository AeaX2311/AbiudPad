using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Wattpad.Models;

namespace Wattpad.Controllers
{

    /// <summary>
    /// api/WLibro
    /// </summary>
    [Route("api/[controller]")]
    [ApiController]
    public class WLibroController : ControllerBase
    {
        private readonly WattpadContext _context;

        public WLibroController(WattpadContext context)
        {
            _context = context;
        }

        /// <summary>
        /// Obtener todos los libros -> api/WLibro/GetAll
        /// </summary>
        /// <returns>Listado completo. Todos los libros</returns>
        [HttpGet]
        [Route("GetAll")]
        public List<WLibro> GetAll()
        {
            var libros = _context.WLibros
                //.Where(l => l != null)
                .Select(l => new WLibro()
                {
                    IdLibro = l.IdLibro,
                    Nombre = l.Nombre,
                    PortadaNombreImagen = l.PortadaNombreImagen,
                    Descripcion = l.Descripcion,
                    Contenido = l.Contenido,
                    Vistas = l.Vistas,
                    Estrellas = l.Estrellas,
                    HorasLecturaEstimadas = l.HorasLecturaEstimadas,
                    IdUsuarioAutor = l.IdUsuarioAutor,
                    UsuarioAutor = new WUsuario()
                    {
                        IdUsuario = l.UsuarioAutor.IdUsuario,
                        Nombre = l.UsuarioAutor.Nombre
                    },
                    Categorias = _context.WCategorias
                                .Where(c => l.Categorias.Contains(c))
                                .Select(c => new WCategoria(
                                    c.IdCategoria,
                                    c.Nombre
                                )).ToList()
                }).ToList();

            return libros;
        }

        /// <summary>
        /// Obtener un libro por su id -> api/WLibro/findById?idLibro=1
        /// </summary>
        /// <param name="idLibro">Id del libro a obtener</param>
        [HttpGet]
        [Route("findById")]
        [Authorize]
        public WLibro? FindById([FromQuery(Name = "idLibro")] int idLibro)
        {
            var libro = _context.WLibros
                .Where(l => l.IdLibro == idLibro)
                .Select(l => new WLibro()
                {
                    IdLibro = l.IdLibro,
                    Nombre = l.Nombre,
                    PortadaNombreImagen = l.PortadaNombreImagen,
                    Descripcion = l.Descripcion,
                    Contenido = l.Contenido,
                    Vistas = l.Vistas,
                    Estrellas = l.Estrellas,
                    HorasLecturaEstimadas = l.HorasLecturaEstimadas,
                    IdUsuarioAutor = l.IdUsuarioAutor,
                    UsuarioAutor = new WUsuario()
                    {
                        IdUsuario = l.UsuarioAutor.IdUsuario,
                        Nombre = l.UsuarioAutor.Nombre
                    },
                    Categorias = _context.WCategorias
                                .Where(c => l.Categorias.Contains(c))
                                .Select(c => new WCategoria(
                                    c.IdCategoria,
                                    c.Nombre
                                )).ToList()
                }).FirstOrDefault();

            return libro;
        }

        /// <summary>
        /// Agregar un libro -> api/WLibro/Post
        /// Solo los autores pueden agregar libros.
        /// </summary>
        /// <param name="libro">Libro a agregar</param>
        [HttpPost]
        // [Authorize(Roles = "A")]
        public IActionResult Post([FromBody] WLibroForAdd libro)
        {
            try
            {
                if (libro == null || libro.Nombre == null)
                    return BadRequest(new { mensaje = "Libro no puede ser nulo." });

                var miLibro = new WLibro
                {
                    Nombre = libro.Nombre,
                    PortadaNombreImagen = libro.PortadaNombreImagen,
                    Descripcion = libro.Descripcion,
                    Contenido = libro.Contenido,
                    Vistas = libro.Vistas,
                    Estrellas = libro.Estrellas,
                    HorasLecturaEstimadas = libro.HorasLecturaEstimadas,
                    IdUsuarioAutor = libro.IdUsuarioAutor,
                };

                _context.WLibros.Add(miLibro);
                _context.SaveChanges();

                var categorias = _context.WCategorias
                    .Where(c => libro.Categorias.Contains(c.Nombre))
                    .ToList();

                miLibro.Categorias = categorias;
                _context.WLibros.Update(miLibro);
                _context.SaveChanges();

                return Ok(libro);
            }
            catch (Exception e)
            {
                return BadRequest(new { mensaje = e.Message });
            }
        }

        /// <summary>
        /// Actualizar un libro -> api/WLibro/Put
        /// Solo los autores pueden actualizar sus libros.
        /// </summary>
        /// <param name="libro">Libro con los datos actualizados</param>
        [HttpPut]
        [Authorize(Roles = "A")]
        public IActionResult Put([FromBody] WLibro libro)
        {
            if (libro == null)
                return BadRequest(new { mensaje = "Libro no puede ser nulo." });

            var libroEncontrado = _context.WLibros.FirstOrDefault(l => l.IdLibro == libro.IdLibro);

            if (libroEncontrado == null)
                return NotFound(new { mensaje = "Libro no encontrado." });

            libroEncontrado.Nombre = libro.Nombre;
            libroEncontrado.PortadaNombreImagen = libro.PortadaNombreImagen;
            libroEncontrado.Descripcion = libro.Descripcion;
            libroEncontrado.Contenido = libro.Contenido;
            libroEncontrado.Vistas = libro.Vistas;
            libroEncontrado.Estrellas = libro.Estrellas;
            libroEncontrado.HorasLecturaEstimadas = libro.HorasLecturaEstimadas;
            libroEncontrado.IdUsuarioAutor = libro.IdUsuarioAutor;
            libroEncontrado.UsuarioAutor = libro.UsuarioAutor;
            libroEncontrado.Categorias = libro.Categorias;

            _context.WLibros.Update(libroEncontrado);
            _context.SaveChanges();

            return Ok(libroEncontrado);
        }

        /// <summary>
        /// Eliminar un libro -> api/WLibro/Delete?idLibro=1
        /// Solo los autores pueden eliminar sus libros.
        /// </summary>
        /// <param name="idLibro">Id del libro que se quiere eliminar</param>
        [HttpDelete("{idLibro}")]
        [Authorize(Roles = "A")]
        public IActionResult Delete(int idLibro)
        {
            var libroEncontrado = _context.WLibros.FirstOrDefault(l => l.IdLibro == idLibro);

            if (libroEncontrado == null)
                return NotFound(new { mensaje = "Libro no encontrado." });

            _context.WLibros.Remove(libroEncontrado);
            _context.SaveChanges();

            return Ok(new { mensaje = "Libro eliminado." });
        }

        /// <summary>
        /// Buscar un libro por su titulo -> api/WLibro/findByTitulo?titulo=El nombre del libro
        /// </summary>
        /// <param name="titulo">Titulo del libro a buscar</param>     
        /// <returns>True si el libro existe, false si no existe</returns>
        [HttpGet]
        [Route("exists")]
        // [Authorize]
        public IActionResult exists([FromQuery(Name = "titulo")] string titulo)
        {
            var libro = _context.WLibros.FirstOrDefault(l => l.Nombre == titulo);
            return libro == null ? NotFound() : Ok();
        }

        /// <summary>
        /// Subir una imagen -> api/WLibro/SubirImagen
        /// El usuario debe estar autentificado para poder subir imagenes, de libros o de fotos de perfil.
        /// </summary>
        /// <param name="image">Imagen a subir</param>        
        [HttpPost]
        [Route("SubirImagen")]
        // [Authorize]
        public async Task<IActionResult> SubirImagen([FromForm] IFormFile image, [FromForm] string title)
        {
            if (image == null || image.Length == 0)
            {
                return BadRequest("La imagen no se subio de manera correcta.");
            }

            var fileName = $"{title}{Path.GetExtension(image.FileName)}";
            string path = $"{Directory.GetCurrentDirectory()}\\ClientApp\\public\\resources\\portadas\\";

            var fullPath = Path.Combine(path, fileName);

            using (var stream = new FileStream(fullPath, FileMode.Create))
            {
                await image.CopyToAsync(stream);
            }

            return Ok(new { mensaje = "Imagen guardada correctamente" });
        }

    }
}

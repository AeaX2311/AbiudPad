using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Primitives;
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
        [Authorize]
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
                    Vistas = l.Vistas,
                    Estrellas = l.Estrellas,
                    HorasLecturaEstimadas = l.HorasLecturaEstimadas,
                    IdUsuarioAutor = l.IdUsuarioAutor,
                    EsHistoriaPagada = l.EsHistoriaPagada,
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
                                )).ToList(),
                    Capitulos = _context.WCapitulos
                                .Where(c => l.Capitulos.Contains(c))
                                .Select(c => new WCapitulo(
                                    c.IdLibro,
                                    c.IdCapitulo,
                                    c.Titulo,
                                    c.Contenido
                                )).ToList()
                }).ToList();

            return libros;
        }

        /// <summary>
        /// Agregar un libro -> api/WLibro/Post
        /// Solo los autores pueden agregar libros.
        /// </summary>
        /// <param name="libro">Libro a agregar</param>
        /// <returns>libro agregado</returns>
        [HttpPost]
        [Authorize(Roles = "A")]
        public IActionResult Post([FromBody] WLibroForAPI libro)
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
                    Vistas = libro.Vistas,
                    Estrellas = libro.Estrellas,
                    HorasLecturaEstimadas = libro.HorasLecturaEstimadas,
                    IdUsuarioAutor = libro.IdUsuarioAutor,
                    FechaModifica = DateTime.Now,
                    EsHistoriaPagada = libro.EsHistoriaPagada
                };

                _context.WLibros.Add(miLibro);
                _context.SaveChanges();

                var categorias = _context.WCategorias
                    .Where(c => libro.Categorias.Contains(c.Nombre))
                    .ToList();

                miLibro.Categorias = categorias;
                _context.WLibros.Update(miLibro);
                _context.SaveChanges();

                libro.IdLibro = miLibro.IdLibro;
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
        public IActionResult Put([FromBody] WLibroForAPI libro)
        {
            if (libro == null)
                return BadRequest(new { mensaje = "Libro no puede ser nulo." });

            if (Request.Headers.TryGetValue("idLibro", out StringValues headerValues))
            {
                int idLibro = int.Parse(headerValues.FirstOrDefault() ?? "0");
                var libroEncontrado = _context.WLibros
                    .Include(l => l.Categorias)
                    .FirstOrDefault(l => l.IdLibro == idLibro);

                if (libroEncontrado == null)
                    return NotFound(new { mensaje = "Libro no encontrado." });

                libroEncontrado.Nombre = libro.Nombre ?? libroEncontrado.Nombre;
                libroEncontrado.PortadaNombreImagen = libro.PortadaNombreImagen;
                libroEncontrado.Descripcion = libro.Descripcion;
                libroEncontrado.Vistas = libro.Vistas;
                libroEncontrado.Estrellas = libro.Estrellas;
                libroEncontrado.HorasLecturaEstimadas = libro.HorasLecturaEstimadas;
                libroEncontrado.IdUsuarioAutor = libro.IdUsuarioAutor;
                libroEncontrado.EsHistoriaPagada = libro.EsHistoriaPagada;

                var categorias = _context.WCategorias
                        .Where(c => libro.Categorias.Contains(c.Nombre))
                        .ToList();

                libroEncontrado.Categorias = categorias;

                _context.WLibros.Update(libroEncontrado);
                _context.SaveChanges();

                return Ok(new { mensaje = "Libro actualizado." });
            }
            else
            {
                return BadRequest(new { mensaje = "No se ha enviado el id del libro." });
            }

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
        /// Subir una imagen -> api/WLibro/SubirImagen
        /// El usuario debe estar autentificado para poder subir imagenes, de libros o de fotos de perfil.
        /// </summary>
        /// <param name="image">Imagen a subir</param>        
        [HttpPost]
        [Route("SubirImagen")]
        [Authorize]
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

        /// <summary>
        /// Actualiza un capitulo de un libro -> api/WLibro/UpdateCapitulo
        /// </summary>
        /// <param name="idLibro">Id del libro que se quiere obtener</param>
        [HttpPut]
        [Route("UpdateCapitulo")]
        [Authorize(Roles = "A")]
        public IActionResult UpdateCapitulo([FromBody] WCapituloForAPI capitulo)
        {
            if (capitulo == null)
                return BadRequest(new { mensaje = "Capitulo no puede ser nulo." });

            var capituloEncontrado = _context.WCapitulos
                .FirstOrDefault(c => c.IdCapitulo == capitulo.IdCapitulo && c.IdLibro == capitulo.IdLibro);

            if (capituloEncontrado == null)
                return NotFound(new { mensaje = "Capitulo no encontrado." });

            capituloEncontrado.Titulo = capitulo.Titulo;
            capituloEncontrado.Contenido = capitulo.Contenido;

            _context.WCapitulos.Update(capituloEncontrado);
            _context.SaveChanges();

            return Ok(new { mensaje = "Capitulo actualizado." });
        }

        /// <summary>
        /// Agrega un nuevo capitulo a un libro -> api/WLibro/AddCapitulo
        /// </summary>
        /// <param name="capitulo">capitulo</param>        
        [HttpPost]
        [Route("AddCapitulo")]
        [Authorize(Roles = "A")]
        public IActionResult AddCapitulo([FromBody] WCapituloForAPI capitulo)
        {
            if (capitulo == null)
                return BadRequest(new { mensaje = "Capitulo no puede ser nulo." });


            var idCapitulo = _context.WCapitulos
                .Where(c => c.IdLibro == capitulo.IdLibro)
                .Select(c => c.IdCapitulo)
                .Max() ?? 0;

            var miCapitulo = new WCapitulo
            {
                IdLibro = capitulo.IdLibro ?? 0,
                IdCapitulo = idCapitulo + 1,
                Titulo = capitulo.Titulo,
                Contenido = capitulo.Contenido
            };

            _context.WCapitulos.Add(miCapitulo);
            _context.SaveChanges();

            capitulo.IdCapitulo = miCapitulo.IdCapitulo;
            return Ok(capitulo);
        }

        [HttpDelete]
        [Route("DeleteCapitulo")]
        [Authorize(Roles = "A")]
        public IActionResult DeleteCapitulo([FromBody] WCapituloForAPI capitulo)
        {
            if (capitulo == null)
                return BadRequest(new { mensaje = "Capitulo no puede ser nulo." });

            var capituloEncontrado = _context.WCapitulos
                .FirstOrDefault(c => c.IdCapitulo == capitulo.IdCapitulo && c.IdLibro == capitulo.IdLibro);

            if (capituloEncontrado == null)
                return NotFound(new { mensaje = "Capitulo no encontrado." });

            _context.WCapitulos.Remove(capituloEncontrado);
            _context.SaveChanges();

            return Ok(new { mensaje = "Capitulo eliminado." });
        }
    }
}

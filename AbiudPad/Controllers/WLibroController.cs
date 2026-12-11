using System.Security.Claims;
using System.Text;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using AbiudPad.Models;

namespace AbiudPad.Controllers
{

    /// <summary>
    /// api/WLibro
    /// </summary>
    [Route("api/[controller]")]
    [ApiController]
    public class WLibroController : ControllerBase
    {
        private readonly AbiudPadContext _context;

        public WLibroController(AbiudPadContext context)
        {
            _context = context;
        }

        private const long MaxPortadaBytes = 2 * 1024 * 1024;

        // Allowed cover extensions and the content type each one must declare.
        private static readonly Dictionary<string, string> TiposPortada = new()
        {
            [".jpg"] = "image/jpeg",
            [".jpeg"] = "image/jpeg",
            [".png"] = "image/png",
            [".webp"] = "image/webp"
        };

        private int UsuarioId => int.Parse(User.FindFirstValue(ClaimTypes.NameIdentifier)!);

        /// <summary>
        /// 404 si el libro no existe, 403 si no pertenece al usuario logeado, null si es suyo.
        /// </summary>
        private IActionResult? ValidarPropietario(int? idLibro)
        {
            var idAutor = _context.WLibros
                .Where(l => l.IdLibro == idLibro)
                .Select(l => (int?)l.IdUsuarioAutor)
                .FirstOrDefault();

            if (idAutor == null)
                return NotFound(new { mensaje = "Libro no encontrado." });
            if (idAutor != UsuarioId)
                return Forbid();
            return null;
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
        /// Solo los autores pueden agregar libros. El autor es el usuario logeado.
        /// </summary>
        /// <param name="libro">Libro a agregar</param>
        /// <returns>libro agregado</returns>
        [HttpPost]
        [Authorize(Roles = "A")]
        public IActionResult Post([FromBody] WLibroForAPI libro)
        {
            var miLibro = new WLibro
            {
                Nombre = libro.Nombre!,
                Descripcion = libro.Descripcion,
                Vistas = libro.Vistas,
                Estrellas = libro.Estrellas,
                HorasLecturaEstimadas = libro.HorasLecturaEstimadas,
                IdUsuarioAutor = UsuarioId,
                FechaModifica = DateTime.Now,
                EsHistoriaPagada = libro.EsHistoriaPagada,
                Categorias = _context.WCategorias
                    .Where(c => libro.Categorias.Contains(c.Nombre))
                    .ToList()
            };

            _context.WLibros.Add(miLibro);
            _context.SaveChanges();

            libro.IdLibro = miLibro.IdLibro;
            libro.IdUsuarioAutor = miLibro.IdUsuarioAutor;
            libro.PortadaNombreImagen = null;
            return Ok(libro);
        }

        /// <summary>
        /// Actualizar un libro -> api/WLibro/Put (id en el header idLibro)
        /// Solo el autor del libro puede actualizarlo.
        /// </summary>
        /// <param name="libro">Libro con los datos actualizados</param>
        [HttpPut]
        [Authorize(Roles = "A")]
        public IActionResult Put([FromBody] WLibroForAPI libro)
        {
            // shortcut: id in a custom header, Stage 4 moves it to the route.
            if (!int.TryParse(Request.Headers["idLibro"], out int idLibro))
                return BadRequest(new { mensaje = "No se ha enviado un id de libro valido." });

            var error = ValidarPropietario(idLibro);
            if (error != null) return error;

            var libroEncontrado = _context.WLibros
                .Include(l => l.Categorias)
                .First(l => l.IdLibro == idLibro);

            libroEncontrado.Nombre = libro.Nombre ?? libroEncontrado.Nombre;
            libroEncontrado.Descripcion = libro.Descripcion;
            libroEncontrado.Vistas = libro.Vistas;
            libroEncontrado.Estrellas = libro.Estrellas;
            libroEncontrado.HorasLecturaEstimadas = libro.HorasLecturaEstimadas;
            libroEncontrado.EsHistoriaPagada = libro.EsHistoriaPagada;
            libroEncontrado.Categorias = _context.WCategorias
                    .Where(c => libro.Categorias.Contains(c.Nombre))
                    .ToList();

            _context.SaveChanges();

            return Ok(new { mensaje = "Libro actualizado." });
        }

        /// <summary>
        /// Eliminar un libro -> api/WLibro/{idLibro}
        /// Solo el autor del libro puede eliminarlo.
        /// </summary>
        /// <param name="idLibro">Id del libro que se quiere eliminar</param>
        [HttpDelete("{idLibro}")]
        [Authorize(Roles = "A")]
        public IActionResult Delete(int idLibro)
        {
            var error = ValidarPropietario(idLibro);
            if (error != null) return error;

            _context.WLibros.Remove(_context.WLibros.Find(idLibro)!);
            _context.SaveChanges();

            return Ok(new { mensaje = "Libro eliminado." });
        }

        /// <summary>
        /// Subir la portada de un libro propio -> api/WLibro/SubirImagen
        /// El nombre del archivo lo genera el servidor; se guarda en el libro y se regresa.
        /// </summary>
        /// <param name="image">Imagen jpg, jpeg, png o webp de maximo 2 MB</param>
        /// <param name="idLibro">Libro al que pertenece la portada</param>
        [HttpPost]
        [Route("SubirImagen")]
        [Authorize(Roles = "A")]
        [RequestSizeLimit(MaxPortadaBytes + 64 * 1024)] // + multipart overhead
        public async Task<IActionResult> SubirImagen([FromForm] IFormFile image, [FromForm] int idLibro)
        {
            if (image.Length == 0 || image.Length > MaxPortadaBytes)
                return BadRequest(new { mensaje = "La imagen debe pesar entre 1 byte y 2 MB." });

            var extension = Path.GetExtension(image.FileName).ToLowerInvariant();
            if (!TiposPortada.TryGetValue(extension, out var contentType) || image.ContentType != contentType)
                return BadRequest(new { mensaje = "Solo se permiten imagenes jpg, jpeg, png o webp." });

            var cabecera = new byte[12];
            await using (var lectura = image.OpenReadStream())
                await lectura.ReadAtLeastAsync(cabecera, cabecera.Length, throwOnEndOfStream: false);
            if (!TieneFirmaDeImagen(cabecera, contentType))
                return BadRequest(new { mensaje = "El archivo no es una imagen valida." });

            var error = ValidarPropietario(idLibro);
            if (error != null) return error;

            // shortcut: covers live in the SPA source tree, Stage 4 moves them out.
            var carpeta = Path.GetFullPath(Path.Combine(Directory.GetCurrentDirectory(), "ClientApp", "public", "resources", "portadas"));
            var nombreArchivo = $"{Guid.NewGuid():N}{extension}";
            var rutaCompleta = Path.GetFullPath(Path.Combine(carpeta, nombreArchivo));
            if (!rutaCompleta.StartsWith(carpeta + Path.DirectorySeparatorChar))
                return BadRequest(new { mensaje = "Nombre de archivo invalido." });

            Directory.CreateDirectory(carpeta);
            await using (var stream = new FileStream(rutaCompleta, FileMode.CreateNew))
                await image.CopyToAsync(stream);

            var libro = _context.WLibros.Find(idLibro)!;
            libro.PortadaNombreImagen = nombreArchivo;
            _context.SaveChanges();

            return Ok(new { portadaNombreImagen = nombreArchivo });
        }

        /// <summary>
        /// Compara los primeros bytes del archivo con la firma del formato declarado.
        /// </summary>
        internal static bool TieneFirmaDeImagen(byte[] h, string contentType) => contentType switch
        {
            "image/jpeg" => h[0] == 0xFF && h[1] == 0xD8 && h[2] == 0xFF,
            "image/png" => h.Take(8).SequenceEqual(new byte[] { 0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A }),
            "image/webp" => h.Take(4).SequenceEqual(Encoding.ASCII.GetBytes("RIFF")) && h.Skip(8).Take(4).SequenceEqual(Encoding.ASCII.GetBytes("WEBP")),
            _ => false
        };

        /// <summary>
        /// Actualiza un capitulo de un libro propio -> api/WLibro/UpdateCapitulo
        /// </summary>
        [HttpPut]
        [Route("UpdateCapitulo")]
        [Authorize(Roles = "A")]
        public IActionResult UpdateCapitulo([FromBody] WCapituloForAPI capitulo)
        {
            var error = ValidarPropietario(capitulo.IdLibro);
            if (error != null) return error;

            var capituloEncontrado = _context.WCapitulos
                .FirstOrDefault(c => c.IdCapitulo == capitulo.IdCapitulo && c.IdLibro == capitulo.IdLibro);

            if (capituloEncontrado == null)
                return NotFound(new { mensaje = "Capitulo no encontrado." });

            capituloEncontrado.Titulo = capitulo.Titulo;
            capituloEncontrado.Contenido = capitulo.Contenido;
            _context.SaveChanges();

            return Ok(new { mensaje = "Capitulo actualizado." });
        }

        /// <summary>
        /// Agrega un nuevo capitulo a un libro propio -> api/WLibro/AddCapitulo
        /// </summary>
        /// <param name="capitulo">capitulo</param>
        [HttpPost]
        [Route("AddCapitulo")]
        [Authorize(Roles = "A")]
        public IActionResult AddCapitulo([FromBody] WCapituloForAPI capitulo)
        {
            var error = ValidarPropietario(capitulo.IdLibro);
            if (error != null) return error;

            var idCapitulo = _context.WCapitulos
                .Where(c => c.IdLibro == capitulo.IdLibro)
                .Select(c => c.IdCapitulo)
                .Max() ?? 0;

            var miCapitulo = new WCapitulo
            {
                IdLibro = capitulo.IdLibro!.Value,
                IdCapitulo = idCapitulo + 1,
                Titulo = capitulo.Titulo,
                Contenido = capitulo.Contenido
            };

            _context.WCapitulos.Add(miCapitulo);
            _context.SaveChanges();

            capitulo.IdCapitulo = miCapitulo.IdCapitulo;
            return Ok(capitulo);
        }

        /// <summary>
        /// Elimina un capitulo de un libro propio -> api/WLibro/DeleteCapitulo
        /// </summary>
        [HttpDelete]
        [Route("DeleteCapitulo")]
        [Authorize(Roles = "A")]
        public IActionResult DeleteCapitulo([FromBody] WCapituloForAPI capitulo)
        {
            var error = ValidarPropietario(capitulo.IdLibro);
            if (error != null) return error;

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

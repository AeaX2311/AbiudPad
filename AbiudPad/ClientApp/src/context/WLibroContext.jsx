import { createContext, useState, useEffect, useContext } from "react";
import makeApiAuthenticatedRequest from "./AuthenticatedRequest";
import { WCategoriaContext, toCategoria } from "./WCategoriaContext";
export const WLibroContext = createContext();

// The API speaks English; components keep the Spanish shape until Stage 5 renames them.
const toCapitulo = (chapter, idLibro) => ({
  idLibro,
  idCapitulo: chapter.id,
  titulo: chapter.title,
  contenido: chapter.content, // only on a single chapter, the book list has no bodies
});

const toLibro = (book) => ({
  idLibro: book.id,
  nombre: book.title,
  portadaUrl: book.coverUrl,
  descripcion: book.description,
  vistas: book.views,
  estrellas: book.rating,
  horasLecturaEstimadas: book.estimatedReadingHours,
  esHistoriaPagada: book.isPaid,
  idUsuarioAutor: book.author.id,
  usuarioAutor: { idUsuario: book.author.id, nombre: book.author.name },
  categorias: book.categories.map(toCategoria),
  capitulos: book.chapters.map((chapter) => toCapitulo(chapter, book.id)),
});

const toChapterRequest = (capitulo) => ({
  title: capitulo.titulo,
  content: capitulo.contenido ?? "",
});

export function WLibroContextProvider(props) {
  const [libros, setLibros] = useState([]);
  const { categorias } = useContext(WCategoriaContext);

  useEffect(() => {
    makeApiAuthenticatedRequest("books", "GET")
      .then((result) => setLibros(result.map(toLibro)))
      .catch(() => console.log("No se pudo cargar los libros"));
  }, []);

  /** Los formularios manejan las categorias por nombre; la API las recibe por id. */
  const toBookRequest = (libro) => ({
    title: libro.nombre,
    description: libro.descripcion,
    isPaid: libro.esHistoriaPagada,
    categoryIds: categorias
      .filter((categoria) => libro.categorias.includes(categoria.nombre))
      .map((categoria) => categoria.idCategoria),
  });

  /**
   * Busca un libro por su id
   * @param {Int16Array} idLibro
   * @returns WLibro
   */
  function findById(idLibro) {
    return libros.find((libro) => libro.idLibro.toString() === idLibro);
  }

  /**
   * Agrega un nuevo libro a la lista de libros
   * @param {WLibro} libro
   * @returns id del libro creado
   */
  async function addLibro(libro) {
    const result = await makeApiAuthenticatedRequest(
      "books",
      "POST",
      JSON.stringify(toBookRequest(libro))
    );

    setLibros([...libros, toLibro(result)]);

    return result.id;
  }

  /**
   * Actualiza los datos de un libro
   * @param {WLibro} libro
   */
  async function updateLibro(libro) {
    await makeApiAuthenticatedRequest(
      `books/${libro.idLibro}`,
      "PUT",
      JSON.stringify(toBookRequest(libro))
    );
  }

  /**
   * Guarda la portada de un libro en el servidor (el servidor genera el nombre del archivo)
   * @param {File} image
   * @param {Int16Array} idLibro
   * @returns url de la portada guardada
   */
  async function addPortada(image, idLibro) {
    const formData = new FormData();
    formData.append("file", image);

    const { coverUrl } = await makeApiAuthenticatedRequest(
      `books/${idLibro}/cover`,
      "POST",
      formData,
      ""
    );

    setLibros((actuales) =>
      actuales.map((libro) =>
        libro.idLibro === idLibro ? { ...libro, portadaUrl: coverUrl } : libro
      )
    );

    return coverUrl;
  }

  /**
   * Determina si el titulo de un libro se encuentra actualmenente en uso. (Titulo repetido)
   * @param {String} titulo
   * @returns true si el titulo se encuentra en uso, false en caso contrario
   */
  function exists(titulo) {
    return libros.some((libro) => libro.nombre === titulo);
  }

  /**
   * Obtiene los libros que pertenecen a una categoria
   * @param {Int16Array} idCategoria
   * @returns
   */
  function findByCategoria(idCategoria) {
    return libros.filter((libro) =>
      libro.categorias.some((categoria) => categoria.idCategoria == idCategoria)
    );
  }

  /**
   * Obtiene los libros que pertenecen a un autor
   * @param {Int16Array} idAutor
   * @returns
   */
  function findByAutor(idAutor) {
    return libros.filter((libro) => libro.idUsuarioAutor == idAutor);
  }

  /**
   * Obtiene el id del capitulo que sigue a idCapitulo (los ids pueden tener huecos tras borrar)
   * @param {WLibro} libro
   * @param {Int16Array} idCapitulo
   * @returns ID del siguiente capitulo, null si no existe
   */
  function findNextCap(libro, idCapitulo) {
    const index = libro.capitulos.findIndex(
      (capitulo) => capitulo.idCapitulo == idCapitulo
    );
    return index < 0 ? null : (libro.capitulos[index + 1]?.idCapitulo ?? null);
  }

  /**
   * Obtiene un capitulo con su contenido desde el servidor
   * @param {Int16Array} idLibro
   * @param {Int16Array} idCapitulo
   * @returns WCapitulo
   */
  async function getCap(idLibro, idCapitulo) {
    const chapter = await makeApiAuthenticatedRequest(
      `books/${idLibro}/chapters/${idCapitulo}`,
      "GET"
    );
    return toCapitulo(chapter, chapter.bookId);
  }

  // shortcut: updateCap/addCap/deleteCap mutate the cached book in place (as before Stage 4); Stage 5 fixes the state handling.

  /**
   * Actualiza un capitulo de un libro
   * @param {WCapitulo} capitulo
   */
  async function updateCap(capitulo) {
    await makeApiAuthenticatedRequest(
      `books/${capitulo.idLibro}/chapters/${capitulo.idCapitulo}`,
      "PUT",
      JSON.stringify(toChapterRequest(capitulo))
    );

    const libro = findById(capitulo.idLibro.toString());
    const index = libro.capitulos.findIndex(
      (cap) => cap.idCapitulo === capitulo.idCapitulo
    );
    libro.capitulos[index].titulo = capitulo.titulo;
  }

  /**
   * Agrega un nuevo capitulo a un libro
   * @param {WCapitulo} capitulo
   */
  async function addCap(capitulo) {
    const result = await makeApiAuthenticatedRequest(
      `books/${capitulo.idLibro}/chapters`,
      "POST",
      JSON.stringify(toChapterRequest(capitulo))
    );

    const libro = findById(capitulo.idLibro.toString());
    libro.capitulos.push(toCapitulo({ id: result.id, title: result.title }, result.bookId));
  }

  /**
   * Elimina un capitulo de un libro
   * @param {WCapitulo} capitulo
   */
  async function deleteCap(capitulo) {
    await makeApiAuthenticatedRequest(
      `books/${capitulo.idLibro}/chapters/${capitulo.idCapitulo}`,
      "DELETE"
    );

    const libro = findById(capitulo.idLibro.toString());
    const index = libro.capitulos.findIndex(
      (cap) => cap.idCapitulo === capitulo.idCapitulo
    );
    libro.capitulos.splice(index, 1);
  }

  return (
    <WLibroContext.Provider
      value={{
        findByCategoria,
        findByAutor,
        findById,
        findNextCap,
        getCap,
        addLibro,
        addPortada,
        addCap,
        updateLibro,
        updateCap,
        exists,
        deleteCap,
      }}
    >
      {props.children}
    </WLibroContext.Provider>
  );
}

import { createContext, useState, useEffect } from "react";
import makeApiAuthenticatedRequest from "./AuthenticatedRequest";
export const WLibroContext = createContext();

export function WLibroContextProvider(props) {
  const [libros, setLibros] = useState([]);

  useEffect(() => {
    try {
      makeApiAuthenticatedRequest("WLibro/GetAll", "GET").then((result) => {
        setLibros(result);
      });
    } catch (error) {
      console.log("No se pudo cargar los libros");
    }
  }, []);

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
    try {
      const result = await makeApiAuthenticatedRequest(
        "WLibro",
        "POST",
        JSON.stringify(libro)
      );

      setLibros([...libros, result]);

      return result.idLibro;
    } catch (error) {
      throw new Error(error.message);
    }
  }

  /**
   * Actualiza los datos de un libro
   * @param {WLibro} libro
   */
  async function updateLibro(libro) {
    try {
      await makeApiAuthenticatedRequest(
        `WLibro`,
        "PUT",
        JSON.stringify(libro),
        "application/json; charset=UTF-8",
        { idLibro: libro.idLibro }
      );
    } catch (error) {
      throw new Error(error.message);
    }
  }

  /**
   * Guarda la portada de un libro en el servidor (el servidor genera el nombre del archivo)
   * @param {File} image
   * @param {Int16Array} idLibro
   * @returns nombre del archivo guardado
   */
  async function addPortada(image, idLibro) {
    try {
      const formData = new FormData();
      formData.append("image", image);
      formData.append("idLibro", idLibro);

      const { portadaNombreImagen } = await makeApiAuthenticatedRequest(
        "WLibro/SubirImagen",
        "POST",
        formData,
        ""
      );

      setLibros((actuales) =>
        actuales.map((libro) =>
          libro.idLibro === idLibro ? { ...libro, portadaNombreImagen } : libro
        )
      );

      return portadaNombreImagen;
    } catch (error) {
      throw new Error(error.message);
    }
  }

  /**
   * Determina si el titulo de un libro se encuentra actualmenente en uso. (Titulo repetido)
   * @param {String} titulo
   * @returns true si el titulo se encuentra en uso, false en caso contrario
   */
  function exists(titulo) {
    try {
      return libros.some((libro) => libro.nombre === titulo);
    } catch (error) {
      throw new Error(error.message);
    }
  }

  /**
   * Obtiene los libros que pertenecen a una categoria
   * @param {Int16Array} idCategoria
   * @returns
   */
  function findByCategoria(idCategoria) {
    try {
      return libros.filter((libro) => {
        return libro.categorias.some(
          (categoria) => categoria.idCategoria == idCategoria
        );
      });
    } catch (error) {
      throw new Error(error.message);
    }
  }

  /**
   * Obtiene los libros que pertenecen a un autor
   * @param {Int16Array} idAutor
   * @returns
   */
  function findByAutor(idAutor) {
    try {
      return libros.filter((libro) => libro.idUsuarioAutor == idAutor);
    } catch (error) {
      throw new Error(error.message);
    }
  }

  /**
   * Obtiene el id del siguiente capitulo de un libro
   * @param {WLibro} libro
   * @param {Int16Array} idCapitulo
   * @returns ID del siguiente capitulo, null si no existe
   */
  function findNextCap(libro, idCapitulo) {
    try {
      return libro.capitulos[parseInt(idCapitulo)].idCapitulo;
    } catch (error) {
      return null;
    }
  }

  /**
   * Obtiene un capitulo de un libro
   * @param {Int16Array} idLibro
   * @param {Int16Array} idCapitulo
   * @returns WCapitulo
   */
  function findCap(idLibro, idCapitulo) {
    try {
      return findById(idLibro).capitulos.find(
        (capitulo) => capitulo.idCapitulo == idCapitulo
      );
    } catch (error) {
      return null;
    }
  }

  /**
   * Actualiza un capitulo de un libro
   * @param {WCapituloForAPI} capitulo
   */
  function updateCap(capitulo) {
    try {
      makeApiAuthenticatedRequest(
        "WLibro/UpdateCapitulo",
        "PUT",
        JSON.stringify(capitulo)
      );

      const libro = findById(capitulo.idLibro.toString());
      const index = libro.capitulos.findIndex(
        (cap) => cap.idCapitulo === capitulo.idCapitulo
      );
      libro.capitulos[index].titulo = capitulo.titulo;
      libro.capitulos[index].contenido = capitulo.contenido;
    } catch (error) {
      throw new Error(error.message);
    }
  }

  /**
   * Agrega un nuevo capitulo a un libro
   * @param {WCapituloForAPI} capitulo
   */
  async function addCap(capitulo) {
    try {
      const result = await makeApiAuthenticatedRequest(
        "WLibro/AddCapitulo",
        "POST",
        JSON.stringify(capitulo)
      );

      const libro = findById(capitulo.idLibro.toString());
      libro.capitulos.push(result);
    } catch (error) {
      throw new Error(error.message);
    }
  }

  function deleteCap(capitulo) {
    try {
      makeApiAuthenticatedRequest(
        "WLibro/DeleteCapitulo",
        "DELETE",
        JSON.stringify(capitulo)
      );

      const libro = findById(capitulo.idLibro.toString());
      const index = libro.capitulos.findIndex(
        (cap) => cap.idCapitulo === capitulo.idCapitulo
      );
      libro.capitulos.splice(index, 1);
    } catch (error) {
      throw new Error(error.message);
    }
  }

  return (
    <WLibroContext.Provider
      value={{
        findByCategoria,
        findByAutor,
        findById,
        findNextCap,
        findCap,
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

import { createContext, useState, useEffect } from "react";

export const WLibroContext = createContext();

export function WLibroContextProvider(props) {
  const [libros, setLibros] = useState([]);

  useEffect(() => {
    fetch("api/WLibro/GetAll")
      .then((response) => {
        return response.json();
      })
      .then((responseJson) => {
        setLibros(responseJson);
      });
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
   */
  async function addLibro(libro) {
    try {
      console.log(libro)
      console.log(JSON.stringify(libro))

      const response = await fetch("api/WLibro", {
        method: "POST",
        headers: {
          "Content-Type": "application/json;charset=UTF-8",
        },
        body: JSON.stringify(libro),
      });

      console.log("respuesta", response)
      if (response.ok) {
        const data = await response.json();
        setLibros([...libros, data]);
      } else {
        const error = await response.json();
        throw new Error(error.message);
      }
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
      const response = await fetch("api/WLibro/" + libro.idLibro, {
        method: "PUT",
        headers: {
          "Content-Type": "application/json;charset=UTF-8",
        },
        body: JSON.stringify(libro),
      });

      if (response.ok) {
        const data = await response.json();
        setLibros([...libros, data]);
      } else {
        const error = await response.json();
        throw new Error(error.message);
      }
    } catch (error) {
      throw new Error(error.message);
    }
  }

  /**
   * Guarda una imagen en el servidor
   * @param {File} image
   * @param {String} name
   */
  async function addPortada(image, name) {
    const formData = new FormData();
    formData.append("image", image);
    formData.append("title", name);

    try {
      const response = await fetch("api/WLibro/SubirImagen", {
        method: "POST",
        body: formData,
      });

      await response.json();
      if (!response.ok) throw new Error(response.message);
    } catch (error) {
      throw new Error(error.message);
    }
  }

  /**
   * Determina si el titulo de un libro se encuentra actualmenente en uso. (Titulo repetido)
   * @param {String} titulo 
   * @returns true si el titulo se encuentra en uso, false en caso contrario
   */
  async function exists(titulo) {
    const response = await fetch(`api/WLibro/exists?titulo=${titulo}`);
    console.log(response)
    return response.ok;
  }

  return (
    <WLibroContext.Provider
      value={{
        libros,
        addLibro,
        addPortada,
        updateLibro,
        findById,
        exists,
      }}
    >
      {props.children}
    </WLibroContext.Provider>
  );
}

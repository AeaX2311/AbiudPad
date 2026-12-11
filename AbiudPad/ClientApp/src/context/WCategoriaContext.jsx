import { createContext, useState, useEffect } from "react";
import { makeApiRequest } from "./AuthenticatedRequest";

export const WCategoriaContext = createContext();

// The API speaks English; components keep the Spanish shape until Stage 5 renames them.
export const toCategoria = (category) => ({
  idCategoria: category.id,
  nombre: category.name,
});

export function WCategoriaContextProvider(props) {
  const [categorias, setCategorias] = useState([]);

  useEffect(() => {
    makeApiRequest("categories", "GET")
      .then((result) => setCategorias(result.map(toCategoria)))
      .catch(() => console.log("No se pudo cargar las categorias"));
  }, []);

  /**
   * Busca una categoria por su id
   * @param {Int16Array} idCategoria
   * @returns
   */
  function findById(idCategoria) {
    return categorias.find(
      (categoria) => categoria.idCategoria.toString() === idCategoria
    );
  }

  return (
    <WCategoriaContext.Provider value={{ categorias, findById }}>
      {props.children}
    </WCategoriaContext.Provider>
  );
}

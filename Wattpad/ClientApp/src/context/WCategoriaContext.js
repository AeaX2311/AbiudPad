import { createContext, useState, useEffect } from "react";
import { makeApiRequest } from "./AuthenticatedRequest";

export const WCategoriaContext = createContext();

export function WCategoriaContextProvider(props) {
  const [categorias, setCategorias] = useState([]);

  useEffect(() => {
    try {
      makeApiRequest("WCategoria/GetAll", "GET").then((result) => {
        setCategorias(result);
      });
    } catch (error) {
      console.log("No se pudo cargar las categorias");
    }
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

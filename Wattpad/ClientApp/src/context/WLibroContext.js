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

  function getLibroById(idLibro) {
    return libros.find((libro) => libro.idLibro.toString() === idLibro);
  }

  return (
    <WLibroContext.Provider value={{ libros, getLibroById }}>
      {props.children}
    </WLibroContext.Provider>
  );
}

import { useContext, useState, useEffect } from "react";
import { useParams } from "react-router-dom";
import { WLibroContext } from "../../../context/WLibroContext";
import Skeleton from "@mui/material/Skeleton";

export default function LeerCapitulo() {
  const { findById } = useContext(WLibroContext);
  const { idLibro, idCapitulo } = useParams();

  const [libro, setLibro] = useState(null);
  useEffect(() => {
    setLibro(findById(idLibro));
  }, []);
  
  const [capitulo, setCapitulo] = useState(null);
  useEffect(() => {
    if (!libro) return;
  
    setCapitulo(libro.capitulos.find((cap) => cap.idCapitulo.toString() === idCapitulo));
  }, [libro]);

  return (
    <>
      {capitulo ? (
        <>
          <h1>{capitulo.titulo}</h1>
          <p>{capitulo.contenido}</p>
        </>
      ) : (
        <Skeleton variant="rectangular" height={1000} />
      )}
    </>
  );
}

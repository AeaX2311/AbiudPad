import { useContext, useState, useEffect } from "react";
import { useParams } from "react-router-dom";
import { WLibroContext } from "../../../context/WLibroContext";
import Skeleton from "@mui/material/Skeleton";
import ContenidoCapitulo from "./ContenidoCapitulo";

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

    setCapitulo(
      libro.capitulos.find((cap) => cap.idCapitulo.toString() === idCapitulo)
    );
  }, [libro]);

  return (
    <>
      {capitulo ? (
        <>
          <center>
            <ContenidoCapitulo capitulo={capitulo} libro={libro} />
          </center>
        </>
      ) : (
        <Skeleton variant="rectangular" height={1000} />
      )}
    </>
  );
}

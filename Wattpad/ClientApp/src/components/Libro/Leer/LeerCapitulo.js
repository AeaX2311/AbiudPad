import { useContext, useState, useEffect } from "react";
import { useParams } from "react-router-dom";
import { WLibroContext } from "../../../context/WLibroContext";
import Skeleton from "@mui/material/Skeleton";
import ContenidoCapitulo from "./ContenidoCapitulo";
import Funbar from "./Funbar";

export default function LeerCapitulo() {
  const { findById } = useContext(WLibroContext);
  const { idLibro, idCapitulo } = useParams();

  const [libro, setLibro] = useState(null);
  useEffect(() => {
    setLibro(findById(idLibro));
    console.log("gjjhg")
  }, [idLibro]);

  const [capitulo, setCapitulo] = useState(null);
  useEffect(() => {
    if (!libro) return;

    setCapitulo(
      libro.capitulos.find((cap) => cap.idCapitulo.toString() === idCapitulo)
    );
  }, [libro]);

  useEffect(() => {
    if (!libro) return;

    setCapitulo(
      libro.capitulos.find((cap) => cap.idCapitulo.toString() === idCapitulo)
    );
  }, [idCapitulo]);

  return (
    <>
      {capitulo ? (
        <>
          <Funbar libro={libro} selectedIdCapitulo={capitulo.idCapitulo}/>
          <center>
            <div
              style={{ background: "#9f8c8c", width: "100%", height: "340px" }}
            />
            <ContenidoCapitulo capitulo={capitulo} libro={libro} />
          </center>
        </>
      ) : (
        <Skeleton variant="rectangular" height={1000} />
      )}
    </>
  );
}

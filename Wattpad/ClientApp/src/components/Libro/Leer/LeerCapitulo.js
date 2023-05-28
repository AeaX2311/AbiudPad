import { useContext, useState, useEffect } from "react";
import { useParams } from "react-router-dom";
import { WLibroContext } from "../../../context/WLibroContext";
import { WUsuarioContext } from "../../../context/WUsuarioContext";
import Skeleton from "@mui/material/Skeleton";
import ContenidoCapitulo from "./ContenidoCapitulo";
import Funbar from "../../Navbar/Funcional/Funbar";

export default function LeerCapitulo() {
  const { findById } = useContext(WLibroContext);
  const { idLibro, idCapitulo } = useParams();
  const [libro, setLibro] = useState(null);
  const { getTipoMembresia } = useContext(WUsuarioContext);

  useEffect(() => {
    setLibro(findById(idLibro));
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

  console.log(getTipoMembresia());
  return (
    <>
      {capitulo ? (
        <>
          <Funbar libro={libro} selectedIdCapitulo={capitulo.idCapitulo} />
          <center>
            <div
              style={{
                background: "#9f8c8c",
                width: "100%",
                height: "340px",
              }}
            />
            <ContenidoCapitulo
              capitulo={capitulo}
              libro={libro}
              rendered={
                !libro.esHistoriaPagada || getTipoMembresia() === "Premium+"
              }
            />
          </center>
        </>
      ) : (
        <Skeleton variant="rectangular" height={1000} />
      )}
    </>
  );
}

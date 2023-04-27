import { useContext, useEffect, useState } from "react";
import { useParams } from "react-router-dom";
import { WLibroContext } from "../../../context/WLibroContext";
import Skeleton from "@mui/material/Skeleton";
import EncabezadoDetalleLibro from "./EncabezadoDetalleLibro";
import CuerpoDetalleLibro from "./CuerpoDetalleLibro";
import { Container } from "@mui/material";

export default function DetalleLibro() {
  const { idLibro } = useParams();
  const { findById } = useContext(WLibroContext);

  const [libro, setLibro] = useState(null);

  useEffect(() => {
    setLibro(findById(idLibro));
  }, []);

  return (
    <>
      {libro ? (
        <>
          <EncabezadoDetalleLibro libro={libro} />
          <Container maxWidth="lg">
            <CuerpoDetalleLibro libro={libro} />
          </Container>
        </>
      ) : (
        <Skeleton variant="rectangular" height={1000} />
      )}
    </>
  );
}

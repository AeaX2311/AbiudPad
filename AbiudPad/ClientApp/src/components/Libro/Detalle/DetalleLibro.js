import { useContext, useEffect, useState } from "react";
import { useParams } from "react-router-dom";
import { WLibroContext } from "../../../context/WLibroContext";
import Skeleton from "@mui/material/Skeleton";
import EncabezadoDetalleLibro from "./EncabezadoDetalleLibro";
import CuerpoDetalleLibro from "./CuerpoDetalleLibro";
import { Container } from "@mui/material";
import Box from "@mui/material/Box";
import PropiedadesLibroStack from "../Listado/PropiedadesLibroStack";
import BotonLeer from "../Leer/BotonLeer";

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
          <Box sx={{ display: { xs: "flex", md: "none" } }} className="detalleLibroMContainerHeader">
            <PropiedadesLibroStack libro={libro} />
            <BotonLeer toCapitulo={`/LeerCapitulo/${libro.idLibro}/1`} />
            <br/><br/>
          </Box>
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

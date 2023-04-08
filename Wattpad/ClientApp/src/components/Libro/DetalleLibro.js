import { useContext, useEffect, useState } from "react";
import { useParams } from "react-router-dom";
import { WLibroContext } from "../../context/WLibroContext";
import Skeleton from "@mui/material/Skeleton";
import EncabezadoDetalleLibro from "./EncabezadoDetalleLibro";
import Container from "@mui/material/Container";
import CuerpoDetalleLibro from "./CuerpoDetalleLibro";

export default function DetalleLibro() {
  const { idLibro } = useParams();
  const { getLibroById } = useContext(WLibroContext);

  const [libro, setLibro] = useState(null);

  useEffect(() => {
    setLibro(getLibroById(idLibro));
  }, []);

  return (
    <>
      {libro ? (
        <>            
        <EncabezadoDetalleLibro libro={libro} />
        <CuerpoDetalleLibro libro={libro} />
        </>
      ) : (
        <Skeleton variant="rectangular" height={1000} />
      )}
    </>
  );
}

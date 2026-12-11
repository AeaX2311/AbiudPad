import React, { useContext, useEffect, useState } from "react";
import { WLibroContext } from "../../../context/WLibroContext";
import { Divider } from "@mui/material";
import TarjetaLibro from "../../Libro/Listado/TarjetaLibro";

export default function LecturasActuales() {
  const { findById } = useContext(WLibroContext);
  const [libro, setLibro] = useState(null);

  useEffect(() => {
    setLibro(findById("16"));
  }, []);

  return (
    <>
      <h1>Lecturas actuales</h1>
      <Divider />
      <TarjetaLibro
        libro={libro}
        multiplicador={window.matchMedia("(max-width: 767px)").matches ? 1 : 2}
        directoADetalle={true}
      />
    </>
  );
}

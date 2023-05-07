import { useContext, useEffect, useState } from "react";
import { WLibroContext } from "../../../context/WLibroContext";
import { Skeleton } from "@mui/material";

export default function Capitulobar({ idLibro }) {
  const { findById } = useContext(WLibroContext);
  const [libro, setLibro] = useState(null);
  
  useEffect(() => {
    console.log("idLibro: ", idLibro);
    setLibro(findById(idLibro));
  }, []);

  return <div>{libro ? <h1>{libro.nombre}</h1> : <Skeleton />}</div>;
}

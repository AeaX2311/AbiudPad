import "../Libro.css";
import { useContext } from "react";
import { WUsuarioContext } from "../../../context/WUsuarioContext";
import { useParams } from "react-router-dom";
import { WCategoriaContext } from "../../../context/WCategoriaContext";
import { WLibroContext } from "../../../context/WLibroContext";
import TarjetaLibro from "./TarjetaLibro";
import Grid from "@mui/material/Grid";

function ListadoLibros() {
  const { idCategoria } = useParams();
  const { findByCategoria } = useContext(WLibroContext);
  const { findById } = useContext(WCategoriaContext);
  const { getTipoMembresia } = useContext(WUsuarioContext);

  const libros = findByCategoria(idCategoria);
  const categoria = findById(idCategoria);

  return (
    <>
      <h1>Historias de {categoria.nombre}</h1>
      <Grid
        container
        spacing={{ xs: 1, md: 3 }}
        columns={{ xs: 1, sm: 1, md: 12 }}
        id="listadoLibros"
      >
        {libros?.length ?? 0 !== 0 ? (
          libros.map((libro) => (
            <Grid
              item
              xs={1}
              sm={1}
              md={6}
              key={libro.idLibro}
              sx={{ height: 250 }}
            >
              <TarjetaLibro libro={libro} multiplicador={1} directoADetalle={window.matchMedia('(max-width: 670px)').matches}/>
            </Grid>
          ))
        ) : (
          <h1>No hay libros con esta categoria aún.</h1>
        )}
        {getTipoMembresia() === "Básica" && (
          <Grid item xs={12}>
            <center>
              <img
                src="/resources/Anuncio3.svg"
                alt="Anuncio"
                style={{ marginTop: "70px", marginBottom: "30px", maxWidth: "100%"}}
              />
            </center>
          </Grid>
        )}
      </Grid>
    </>
  );
}

export default ListadoLibros;

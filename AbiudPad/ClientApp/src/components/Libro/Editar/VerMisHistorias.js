import { useContext } from "react";
import { WLibroContext } from "../../../context/WLibroContext";
import { WUsuarioContext } from "../../../context/WUsuarioContext";
import { Grid } from "@mui/material";
import { useNavigate } from "react-router-dom";
import TarjetaLibroForEdit from "../Listado/TarjetaLibroForEdit";

export default function VerMisHistorias() {
  const navigate = useNavigate();
  const { findByAutor } = useContext(WLibroContext);
  const { usuarioAutentificado } = useContext(WUsuarioContext);
  const libros = findByAutor(usuarioAutentificado.idUsuario);

  return (
    <>
      <h1>Mis historias</h1>

      <Grid
        container
        spacing={{ xs: 1, md: 3 }}
        columns={{ xs: 1, sm: 1, md: 1 }}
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
              onClick={() => {
                navigate("/EditarLibro/" + libro.idLibro);
              }}
              sx={{ cursor: "pointer" }}
            >
              <TarjetaLibroForEdit libro={libro} />
            </Grid>
          ))
        ) : (
          <p>Aún no has escrito historias.</p>
        )}
      </Grid>
    </>
  );
}

import { useContext, useEffect, useState } from "react";
import { useNavigate } from "react-router-dom";
import { WLibroContext } from "../../../context/WLibroContext";
import { Divider, Grid } from "@mui/material";
import Button from "@mui/material/Button";
import PropiedadesLibroStack from "../Listado/PropiedadesLibroStack";
import FollowAutor from "../../Autor/FollowAutor";
import ContenidoPorLineas from "./ContenidoPorLineas";

export default function ContenidoCapitulo({ capitulo, libro }) {
  return (
    <Grid container spacing={2} maxWidth="lg">
      <Grid item xs={3}>
        <LeftContent autor={libro.usuarioAutor} />
      </Grid>
      <Grid item xs={6}>
        <MiddleContent capitulo={capitulo} libro={libro} />
      </Grid>
      <Grid item xs={3}>
        <RightContent />
      </Grid>
      <Grid item xs={12}>
        <img
          src="/resources/Anuncio3.png"
          alt="Anuncio"
          style={{ marginTop: "70px", marginBottom: "30px" }}
        />
      </Grid>
    </Grid>
  );
}

function LeftContent({ autor }) {
  return (
    <div style={{ marginTop: "200px" }}>
      <FollowAutor autor={autor} />
    </div>
  );
}

function MiddleContent({ capitulo, libro }) {
  const { findNextCap } = useContext(WLibroContext);
  const navigate = useNavigate();

  const [nextCap, setNextCap] = useState(null);
  useEffect(() => {
    if (!capitulo) return;
    setNextCap(findNextCap(libro, capitulo.idCapitulo));
  }, [capitulo]);

  function toNextCap() {
    navigate(`/LeerCapitulo/${libro.idLibro}/${nextCap}`);
    window.scrollTo({
      top: 0,
      left: 0,
      behavior: "smooth",
    });
  }

  return (
    <>
      <h2 style={{ fontWeight: 600, color: "#222", margin: "48px 30px 24px" }}>
        {capitulo.titulo}
      </h2>
      <div style={{ width: "fit-content" }}>
        <PropiedadesLibroStack libro={libro} />
      </div>
      <Divider sx={{ marginTop: "60px", marginBottom: "60px" }} />
      <ContenidoPorLineas contenido={capitulo.contenido} />

      {nextCap ? (
        <Button onClick={toNextCap} className="btnLeerSiguiente">
          Continuar siguiente parte
        </Button>
      ) : (
        <></>
      )}
    </>
  );
}

function RightContent() {
  return (
    <img
      src="/resources/Anuncio2.png"
      alt="Anuncio"
      style={{ marginTop: "200px" }}
    />
  );
}

import { useContext, useEffect, useState } from "react";
import { useNavigate } from "react-router-dom";
import { WLibroContext } from "../../../context/WLibroContext";
import { WUsuarioContext } from "../../../context/WUsuarioContext";
import { Divider, Grid } from "@mui/material";
import Button from "@mui/material/Button";
import PropiedadesLibroStack from "../Listado/PropiedadesLibroStack";
import FollowAutor from "../../Autor/FollowAutor";
import ContenidoPorLineas from "./ContenidoPorLineas";
import PremiumBoton from "../../Usuario/Premium/PremiumBoton";

export default function ContenidoCapitulo({ capitulo, libro, rendered }) {
  const { getTipoMembresia } = useContext(WUsuarioContext);

  return (
    <Grid container spacing={2} maxWidth="lg">
      <Grid item xs={12} sm={3}>
        <LeftContent autor={libro.usuarioAutor} />
      </Grid>
      <Grid item xs={12} sm={6}>
        <MiddleContent capitulo={capitulo} libro={libro} rendered={rendered} />
        <br/>
      </Grid>
      <Grid item xs={12} sm={3}>
        <RightContent />
      </Grid>
      {getTipoMembresia() === "Básica" && (
        <Grid item xs={12}>
          <img
            src="/resources/Anuncio3.svg"
            alt="Anuncio"
            style={{ marginTop: "70px", marginBottom: "30px", maxWidth: "100%" }}
          />
        </Grid>
      )}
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

function MiddleContent({ capitulo, libro, rendered }) {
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
      {rendered ? (
        <div style={{padding: 15}}>
          <ContenidoPorLineas contenido={capitulo.contenido} />
          {nextCap ? (
            <Button onClick={toNextCap} className="btnLeerSiguiente">
              Continuar siguiente parte
            </Button>
          ) : (
            <></>
          )}
        </div>
      ) : (
        <div>
          <p>
            No te pierdas de esta innédita historia! Cámbiate a Premium+ y
            disfruta de todas tus historias favoritas sin límites!
          </p>
          <PremiumBoton />
        </div>
      )}
    </>
  );
}

function RightContent() {
  const { getTipoMembresia } = useContext(WUsuarioContext);

  return (
    <>
      {getTipoMembresia() === "Básica" && (
        <img
          src="/resources/Anuncio2.svg"
          alt="Anuncio"
          style={{ marginTop: "200px" }}
        />
      )}
    </>
  );
}

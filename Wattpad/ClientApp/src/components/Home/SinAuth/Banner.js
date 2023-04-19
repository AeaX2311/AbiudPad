import { Container } from "@mui/material";
import Grid from "@mui/material/Grid";
import Button from "@mui/material/Button";

export default function Banner() {
  return (
    <div className="containerBanner">
      <Container maxWidth="lg">
        <Grid container spacing={2}>
          <LeftContent />
          <RightContent />
        </Grid>
      </Container>
    </div>
  );
}

function LeftContent() {
  return (
    <Grid item xs={6}>
      <h2 className="h2Banner">Hola, somos Wattpad.</h2>
      <h3 className="h3Banner">
        La plataforma social de historias más amada en el mundo
      </h3>
      <h4 className="h4Banner">
        Wattpad conecta a una comunidad global de 90 millones de lectores y
        escritores a través del poder de la historia.
      </h4>
      <BotonesLeerEscribir />
    </Grid>
  );
}

function RightContent() {
  return (
    <Grid item xs={6}>
      <div className="imgContainer">
        <img
          src="/resources/BannerInfo.png"
          alt="this is wattpad"
          style={{ width: "100%" }}
        />
      </div>
    </Grid>
  );
}

export function BotonesLeerEscribir() {
  return (
    <div style={{ marginBottom: "50px" }}>
      <Button variant="contained" className="btnBanner">
        Empezar a leer
      </Button>
      <Button variant="contained" className="btnBanner">
        Empezar a escribir
      </Button>
    </div>
  );
}

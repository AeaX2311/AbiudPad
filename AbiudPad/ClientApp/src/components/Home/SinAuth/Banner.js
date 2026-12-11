import { Container } from "@mui/material";
import Grid from "@mui/material/Grid";
import BotonesLeerEscribir from "../../common/BotonLeerEscribir";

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
    <Grid item xs={12} sm={6}>
      <h2 className="h2Banner">Hola, somos AbiudPad.</h2>
      <h3 className="h3Banner">
        La plataforma social de historias más amada en el mundo
      </h3>
      <h4 className="h4Banner">
        AbiudPad conecta a una comunidad de lectores y escritores
        a través del poder de la historia.
      </h4>
      <BotonesLeerEscribir />
    </Grid>
  );
}

function RightContent() {
  return (
    <Grid item xs={12} sm={6}>
      <div className="imgContainer">
        <img
          src="/resources/BannerInfo.svg"
          alt="Ilustración de libros y lectores de AbiudPad"
          style={{ width: "100%" }}
        />
      </div>
    </Grid>
  );
}

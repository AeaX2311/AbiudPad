import { Container } from "@mui/material";
import Grid from "@mui/material/Grid";

export default function WattpadStudiosInfo() {
  return (
    <Container maxWidth="md">
      <Grid container spacing={2}>
        <LeftContent />
        <RightContent />
      </Grid>
    </Container>
  );
}

function LeftContent() {
  return (
    <Grid item xs={12} sm={6}>
      <div className="imgContainer">
        <img
          src="/resources/wattpadStudiosPoster.png"
          alt="wattpad studios poster"
          style={{ width: "100%" }}
        />
      </div>
    </Grid>
  );
}

function RightContent() {
  return (
    <Grid item xs={12} sm={6}>
      <div className="imgContainer left">
        <img
          src="/resources/wattpadStudiosLogo.svg"
          alt="wattpad studios logo"
          style={{ width: "203px", textAlign: "initial" }}
        />
      </div>
      <h3>Tu historia original puede ser el siguiente hit.</h3>
      <p>
        Wattpad studios descubre talento sin explotar o sin asignar, y conecta a
        diversos escritores de manera global como una de las compañias mas
        grandes de entretenimiento.
      </p>
      <p>Wattpad studios trabaja con patrocinadores como:</p>
      <div className="partners">
        <img src="/resources/sony.svg" alt="Sony logo" />
        <img src="/resources/hulu.svg" alt="Hulu logo" />
        <img src="/resources/syfy.svg" alt="Syfy logo" />
      </div>
    </Grid>
  );
}

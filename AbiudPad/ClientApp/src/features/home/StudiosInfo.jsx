import { Container } from "@mui/material";
import Grid from "@mui/material/Grid";

export default function StudiosInfo() {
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
          src="/resources/StudiosPoster.svg"
          alt="Póster ilustrado de AbiudPad Studios"
          width="828"
          height="466"
          loading="lazy"
          decoding="async"
          style={{ width: "100%", height: "auto" }}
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
          src="/resources/StudiosLogo.svg"
          alt="AbiudPad Studios"
          width="203"
          height="27"
          loading="lazy"
          decoding="async"
          style={{ textAlign: "initial" }}
        />
      </div>
      <h3>Tu historia original puede ser el siguiente hit.</h3>
      <p>
        AbiudPad Studios es un estudio ficticio de esta demo: imagina cómo
        descubrir talento sin explotar y llevar las historias de la comunidad a
        nuevos formatos.
      </p>
      <p>AbiudPad Studios imagina adaptaciones para:</p>
      <div className="partners">
        <strong>Cine</strong>
        <strong>Series</strong>
        <strong>Audiolibros</strong>
      </div>
    </Grid>
  );
}

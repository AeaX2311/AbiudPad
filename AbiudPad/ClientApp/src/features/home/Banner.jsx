import { Container } from "@mui/material";
import Grid from "@mui/material/Grid";
import ReadWriteButtons from "./ReadWriteButtons";

export default function Banner() {
  return (
    <div className="homeBanner">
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
      <h2 className="bannerTitle">Hola, somos AbiudPad.</h2>
      <h3 className="bannerSubtitle">
        La plataforma social de historias más amada en el mundo
      </h3>
      <h4 className="bannerText">
        AbiudPad conecta a una comunidad de lectores y escritores a través del
        poder de la historia.
      </h4>
      <ReadWriteButtons />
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
          width="984"
          height="622"
          style={{ width: "100%", height: "auto" }}
        />
      </div>
    </Grid>
  );
}

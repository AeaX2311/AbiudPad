import { Container } from "@mui/material";
import Grid from "@mui/material/Grid";
import Button from "@mui/material/Button";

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
      <Grid item xs={6}>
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
      <Grid item xs={6}>
        <div className="imgContainer">
          <img
            src="/resources/wattpadStudiosLogo.svg"
            alt="wattpad studios logo"
            style={{ width: '203px' }}
          />
        </div>
      </Grid>
    );
  }
  
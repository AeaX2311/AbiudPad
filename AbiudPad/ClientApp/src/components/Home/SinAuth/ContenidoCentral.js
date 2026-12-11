import { Container } from "@mui/material";
import SeeYourStory from "./SeeYourStory";
import Carrusel from "../ConAuth/Carrusel";
import AbiudPadStudiosInfo from "./AbiudPadStudiosInfo";

export default function ContenidoCentral() {
  return (
    <div className="containerContenidoCentral">
      <Container maxWidth="lg">
        <SeeYourStory />
        <AbiudPadStudiosInfo />
        <Carrusel />
      </Container>
    </div>
  );
}

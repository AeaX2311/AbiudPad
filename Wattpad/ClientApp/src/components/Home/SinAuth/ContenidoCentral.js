import { Container } from "@mui/material";
import SeeYourStory from "./SeeYourStory";
import Carrusel from "../ConAuth/Carrusel";
import WattpadStudiosInfo from "./WattpadStudiosInfo";

export default function ContenidoCentral() {
  return (
    <div className="containerContenidoCentral">
      <Container maxWidth="lg">
        <SeeYourStory />
        <WattpadStudiosInfo />
        <Carrusel />
      </Container>
    </div>
  );
}

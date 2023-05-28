import { Container } from "@mui/material";
import BotonesLeerEscribir from "../../common/BotonLeerEscribir";

export default function Footer() {
  return (
    <div className="footerHome">
      <Container maxWidth="lg" style={{ textAlign: "center" }}>
        <h3 style={{ color: "white", fontWeight: "700" }}>
          Lleva a Wattpad contigo.
        </h3>
        <p style={{ color: "white", marginBottom: "40px" }}>
          Lee y escribe donde sea, siempre offline.
        </p>
        <BotonesLeerEscribir />
        <img
          src="/resources/footer-devices.png"
          alt="devices"
          style={{ width: "100%", zIndex: "100" }}
        />
      </Container>
    </div>
  );
}

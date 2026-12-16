import { Container } from "@mui/material";
import ReadWriteButtons from "./ReadWriteButtons";

export default function HomeFooter() {
  return (
    <div className="homeFooter">
      <Container maxWidth="lg" style={{ textAlign: "center" }}>
        <h3 style={{ color: "white", fontWeight: "700" }}>
          Lleva a AbiudPad contigo.
        </h3>
        <p style={{ color: "white", marginBottom: "40px" }}>
          Lee y escribe donde sea, siempre offline.
        </p>
        <ReadWriteButtons />
        <img
          src="/resources/footer-devices.svg"
          alt="AbiudPad en distintos dispositivos"
          width="1698"
          height="735"
          loading="lazy"
          decoding="async"
          style={{ width: "100%", height: "auto", zIndex: "100" }}
        />
      </Container>
    </div>
  );
}

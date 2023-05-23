import { Button, TextField } from "@mui/material";
import Card from "@mui/material/Card";

export default function EncabezadoAyuda() {
  return (
    <div
      style={{
        width: "98%",
        height: "390px",
        marginBottom: "40px",
        padding: "20px",
        backgroundImage: "url(/resources/HelpHeader.jpeg)",
        backgroundSize: "cover",
        backgroundColor: "#000000",
      }}
    >
      <center>
        <div
          style={{
            display: "flex",
            flexDirection: "column",
            justifyContent: "center",
            alignItems: "center",
            height: 390,
          }}
        >
          <h1 style={{ color: "white" }}>¿Cómo te podemos ayudar?</h1>
          <div style={{ display: "flex" }}>
            <TextField
              id="outlined-basic"
              label="Buscar"
              variant="filled"
              sx={{ width: 500, backgroundColor: "white" }}
            />
            <Button className="btnBanner">Buscar</Button>
          </div>
          <p style={{ color: "white" }}>
            Búsquedas populares: Verificar cuenta, Olvidé mi contraseña ...
          </p>
        </div>
      </center>
    </div>
  );
}

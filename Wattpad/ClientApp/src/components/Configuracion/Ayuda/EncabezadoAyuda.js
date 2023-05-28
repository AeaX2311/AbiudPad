import { Button, TextField } from "@mui/material";
import Card from "@mui/material/Card";

export default function EncabezadoAyuda() {
  return (
    <div className="bannerAyuda">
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
          <div className="ayudaHeader">
            <TextField
              id="outlined-basic"
              label="Buscar"
              variant="filled"
              className="txtAyuda"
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

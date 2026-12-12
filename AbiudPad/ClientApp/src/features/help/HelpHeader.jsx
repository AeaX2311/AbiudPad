import { Button, TextField } from "@mui/material";

export default function HelpHeader() {
  return (
    <div className="helpBanner">
      <div className="centered">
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
          <div className="helpSearch">
            <TextField
              id="help-search"
              label="Buscar"
              variant="filled"
              className="helpSearchInput"
            />
            <Button className="accentButton">Buscar</Button>
          </div>
          <p style={{ color: "white" }}>
            Búsquedas populares: Verificar cuenta, Olvidé mi contraseña ...
          </p>
        </div>
      </div>
    </div>
  );
}

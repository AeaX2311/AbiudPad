import { Button, TextField } from "@mui/material";
import { useNotAvailable } from "../../components/DemoNotice/DemoNotice";

export default function HelpHeader() {
  const notAvailable = useNotAvailable();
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
          <form
            className="helpSearch"
            role="search"
            onSubmit={(event) => {
              event.preventDefault();
              notAvailable(event);
            }}
          >
            <TextField
              id="help-search"
              label="Buscar"
              variant="filled"
              className="helpSearchInput"
            />
            <Button type="submit" className="accentButton">
              Buscar
            </Button>
          </form>
          <p style={{ color: "white" }}>
            Búsquedas populares: Verificar cuenta, Olvidé mi contraseña ...
          </p>
        </div>
      </div>
    </div>
  );
}

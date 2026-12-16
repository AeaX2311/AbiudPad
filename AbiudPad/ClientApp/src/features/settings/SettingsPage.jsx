import { Button, Divider } from "@mui/material";
import ResetDemoData from "../../components/ResetDemoData";

export default function SettingsPage() {
  return (
    <>
      <h1>Configuraciones</h1>
      <Divider />
      <ResetDemoData>
        {(open) =>
          open ? (
            <>
              <p>
                Esta demo guarda tus cambios solo en este navegador. Puedes
                volver a los datos de ejemplo cuando quieras.
              </p>
              <Button variant="outlined" color="error" onClick={open}>
                Restablecer datos de la demo
              </Button>
            </>
          ) : (
            <p>No hay configuraciones por modificar.</p>
          )
        }
      </ResetDemoData>
    </>
  );
}

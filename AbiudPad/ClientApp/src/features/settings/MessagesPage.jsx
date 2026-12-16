import { Button, Divider } from "@mui/material";
import AddIcon from "@mui/icons-material/Add";
import { useNotAvailable } from "../../components/DemoNotice/DemoNotice";

export default function MessagesPage() {
  const notAvailable = useNotAvailable();

  return (
    <>
      <div
        style={{
          display: "flex",
          justifyContent: "space-between",
          alignItems: "center",
        }}
      >
        <h1>Mis mensajes</h1>
        <Button
          startIcon={<AddIcon />}
          className="accentButton"
          onClick={notAvailable}
        >
          Nuevo mensaje
        </Button>
      </div>
      <Divider />
      <p className="centered">Tu no tienes mensajes</p>
    </>
  );
}

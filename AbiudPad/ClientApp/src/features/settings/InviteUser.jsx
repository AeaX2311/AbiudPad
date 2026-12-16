import { Button, CardMedia, TextField } from "@mui/material";
import { useNotAvailable } from "../../components/DemoNotice/DemoNotice";

export default function InviteUser() {
  const notAvailable = useNotAvailable();
  return (
    <div className="inviteBox">
      <div style={{ marginTop: 43 }}>
        <h2>Quién falta?</h2>
        <h3>Invítalo a AbiudPad</h3>
        <div className="inviteImage">
          <CardMedia
            component="img"
            image="/resources/Invitar.svg"
            alt="Invitar"
          />
        </div>
        <div
          style={{
            display: "flex",
            alignItems: "center",
            justifyContent: "space-evenly",
          }}
        >
          <TextField
            placeholder="Correo electrónico"
            inputProps={{ "aria-label": "Correo electrónico" }}
          />
          <Button
            className="accentButton"
            sx={{ minWidth: "110px !important" }}
            onClick={notAvailable}
          >
            Invitar
          </Button>
        </div>
      </div>
    </div>
  );
}

import { Button, CardMedia, TextField } from "@mui/material";

export default function InvitarUsuario() {
  return (
    <div className="invitarUsuarioContainer">
      <div style={{marginTop: 43}}>
        <h2>Quién falta?</h2>
        <h3>Invítalo a AbiudPad</h3>
        <div className="imgInvitar">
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
          <TextField placeholder="Correo electrónico" />
          <Button className="btnBanner" sx={{ minWidth: "110px !important" }}>
            Invitar
          </Button>
        </div>
      </div>
    </div>
  );
}

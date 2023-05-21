import "./Common.css";
import { CardMedia } from "@mui/material";

export default function Notificacion({ mensaje, fecha }) {
  return (
    <div className="notificationContainer">
      <CardMedia
        component="img"
        image="/resources/Icon.png"
        alt="Notificacion"
        sx={{ width: 40, height: 40, borderRadius: 5 }}
      />

      <div style={{ width: 600 }}>
        <p className="pMensaje">{mensaje}</p>
        <p className="pFecha">{fecha}</p>
      </div>
      <CardMedia
        component="img"
        image="/resources/portadas/ComunnityHappenings.jpg"
        alt="Notificacion"
        sx={{ width: 28, height: 43 }}
      />
    </div>
  );
}

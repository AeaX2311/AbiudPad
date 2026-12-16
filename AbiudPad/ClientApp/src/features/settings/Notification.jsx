import { CardMedia } from "@mui/material";

export default function Notification({ message, date }) {
  return (
    <div className="notificationContainer">
      <CardMedia
        component="img"
        image="/resources/Icon.svg"
        alt="Notificacion"
        sx={{ width: 40, height: 40, borderRadius: 5 }}
      />
      <div style={{ width: 600 }}>
        <p className="notificationMessage">{message}</p>
        <p className="notificationDate">{date}</p>
      </div>
      <CardMedia
        component="img"
        image="/resources/portadas/ComunidadAbiudPad.svg"
        alt="Notificacion"
        sx={{ width: 28, height: 43 }}
      />
    </div>
  );
}

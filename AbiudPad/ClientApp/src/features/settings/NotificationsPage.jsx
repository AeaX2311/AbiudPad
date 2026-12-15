import { Grid } from "@mui/material";
import TwitterIcon from "@mui/icons-material/Twitter";
import EmailIcon from "@mui/icons-material/Email";
import LabelIconButton from "../../components/LabelIconButton";
import Notification from "./Notification";
import InviteUser from "./InviteUser";
import { useNotAvailable } from "../../components/DemoNotice/DemoNotice";

const notifications = [
  {
    message:
      "AbiudPad actualizó Comunidad AbiudPad - ¡Ya abrió el reto de microrrelatos de invierno!",
    date: " El miércoles pasado a las 12:01 p. m.",
  },
  {
    message:
      "AbiudPad actualizó Comunidad AbiudPad - Consejos para escribir tu primer capítulo",
    date: " Jue, 11 de mayo de 2023, 9:24 a. m.",
  },
  {
    message:
      "AbiudPad actualizó Comunidad AbiudPad - Conoce las nuevas listas de lectura recomendadas",
    date: " Mié, 12 de abril de 2023, 10:25 a. m.",
  },
];

export default function NotificationsPage() {
  const notAvailable = useNotAvailable();
  return (
    <Grid container spacing={1} columns={{ xs: 1, sm: 3, md: 3 }}>
      <Grid item xs={1} sm={2} md={2}>
        <h1>Notificaciones</h1>
        {notifications.map((notification) => (
          <Notification key={notification.message} {...notification} />
        ))}
      </Grid>
      <Grid item xs={1} sm={1} md={1}>
        <InviteUser />
        <div>
          <LabelIconButton
            text="Twitter"
            icon={TwitterIcon}
            onClick={notAvailable}
          />
          <LabelIconButton
            text="Correo electrónico"
            icon={EmailIcon}
            onClick={notAvailable}
          />
        </div>
        <p className="centered">
          Nosotros no contactaremos a nadie sin tu consentimiento.
        </p>
      </Grid>
    </Grid>
  );
}

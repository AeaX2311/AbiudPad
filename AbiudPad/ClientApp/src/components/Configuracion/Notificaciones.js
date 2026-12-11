import React from "react";
import { Button, Grid } from "@mui/material";
import Item from "@mui/material/Grid";
import Notificacion from "../common/Notificacion";
import InvitarUsuario from "../Usuario/Perfil/InvitarUsuario";
import LabelIconButton from "../common/LabelIconButton";
import TwitterIcon from "@mui/icons-material/Twitter";
import EmailIcon from "@mui/icons-material/Email";

export default function Notificaciones() {
  return (
    <Grid container spacing={1} columns={{ xs: 1, sm: 3, md: 3 }}>
      <Grid item xs={1} sm={2} md={2}>
        <Item>
          <LeftContent />
        </Item>
      </Grid>
      <Grid item xs={1} sm={1} md={1}>
        <Item>
          <RightContent />
        </Item>
      </Grid>
    </Grid>
  );
}

function LeftContent() {
  return (
    <>
      <h1>Notificaciones</h1>

      {notificaciones.map((notificacion, i) => (
        <Notificacion
          key={i}
          mensaje={notificacion.mensaje}
          fecha={notificacion.fecha}
        />
      ))}
    </>
  );
}

function RightContent() {
  return (
    <div>
      <InvitarUsuario />

      <div>
        <LabelIconButton text="Twitter" icon={TwitterIcon} />
        <LabelIconButton text="Correo electrónico" icon={EmailIcon} />
      </div>

      <center>
        <p>Nosotros no contactaremos a nadie sin tu consentimiento.</p>
      </center>
    </div>
  );
}

const notificaciones = [
  {
    mensaje:
      "AbiudPad actualizó Comunidad AbiudPad - ¡Ya abrió el reto de microrrelatos de invierno!",
    fecha: " El miércoles pasado a las 12:01 p. m.",
  },
  {
    mensaje:
      "AbiudPad actualizó Comunidad AbiudPad - Consejos para escribir tu primer capítulo",
    fecha: " Jue, 11 de mayo de 2023, 9:24 a. m.",
  },
  {
    mensaje:
      "AbiudPad actualizó Comunidad AbiudPad - Conoce las nuevas listas de lectura recomendadas",
    fecha: " Mié, 12 de abril de 2023, 10:25 a. m.",
  },
];

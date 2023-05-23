import EncabezadoAyuda from "./EncabezadoAyuda";
import FlagIcon from "@mui/icons-material/Flag";
import LockIcon from "@mui/icons-material/Lock";
import MenuBookIcon from "@mui/icons-material/MenuBook";
import CreateIcon from "@mui/icons-material/Create";
import BoltIcon from "@mui/icons-material/Bolt";
import AccountCircleIcon from "@mui/icons-material/AccountCircle";
import ChatIcon from "@mui/icons-material/Chat";
import GppGoodIcon from "@mui/icons-material/GppGood";
import CopyrightIcon from "@mui/icons-material/Copyright";
import StyledButton from "../../common/StyledButton";
import { Container } from "@mui/material";

export default function Ayuda() {
  return (
    <>
      <EncabezadoAyuda />
      <Container maxWidth="lg">
        <div style={{ display: "grid", gridTemplateColumns: "repeat(3, 1fr)" }}>
          {buttons.map((button, it) => (
            <StyledButton
              title={button.title}
              content={button.content}
              icon={button.icon}
              key={it}
            />
          ))}
        </div>
      </Container>
    </>
  );
}

const buttons = [
  {
    title: "PRIMERA VEZ",
    content: "¿Cómo me registro?",
    icon: <FlagIcon />,
  },
  {
    title: "TU CUENTA",
    content: "Contraseña, email y seguridad",
    icon: <LockIcon />,
  },
  {
    title: "LECTURA",
    content: "Librerias, busquedas y lectura",
    icon: <MenuBookIcon />,
  },
  {
    title: "ESCRIBIENDO Y MIS HISTORIAS",
    content: "Publicando historias",
    icon: <CreateIcon />,
  },
  {
    title: "WATTPAD PREMIUM",
    content: "Suscripciones y pagos",
    icon: <BoltIcon />,
  },
  {
    title: "PERFIL",
    content: "Configuración y siguiendo",
    icon: <AccountCircleIcon />,
  },
  {
    title: "INTERACTUANDO",
    content: "Mensajeando y comentando",
    icon: <ChatIcon />,
  },
  {
    title: "POLITICAS Y SEGURIDAD",
    content: "Terminos y condiciones",
    icon: <GppGoodIcon />,
  },
  {
    title: "COPYRIGHT",
    content: "Reportando, FAQ y DMCA",
    icon: <CopyrightIcon />,
  },
];

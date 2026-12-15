import { Container } from "@mui/material";
import FlagIcon from "@mui/icons-material/Flag";
import LockIcon from "@mui/icons-material/Lock";
import MenuBookIcon from "@mui/icons-material/MenuBook";
import CreateIcon from "@mui/icons-material/Create";
import BoltIcon from "@mui/icons-material/Bolt";
import AccountCircleIcon from "@mui/icons-material/AccountCircle";
import ChatIcon from "@mui/icons-material/Chat";
import GppGoodIcon from "@mui/icons-material/GppGood";
import CopyrightIcon from "@mui/icons-material/Copyright";
import HelpHeader from "./HelpHeader";
import HelpTile from "./HelpTile";
import { useNotAvailable } from "../../components/DemoNotice/DemoNotice";

const topics = [
  ["PRIMERA VEZ", "¿Cómo me registro?", FlagIcon],
  ["TU CUENTA", "Contraseña, email y seguridad", LockIcon],
  ["LECTURA", "Librerias, busquedas y lectura", MenuBookIcon],
  ["ESCRIBIENDO Y MIS HISTORIAS", "Publicando historias", CreateIcon],
  ["ABIUDPAD PREMIUM", "Suscripciones y pagos", BoltIcon],
  ["PERFIL", "Configuración y siguiendo", AccountCircleIcon],
  ["INTERACTUANDO", "Mensajeando y comentando", ChatIcon],
  ["POLITICAS Y SEGURIDAD", "Terminos y condiciones", GppGoodIcon],
  ["COPYRIGHT", "Reportando, FAQ y DMCA", CopyrightIcon],
];

export default function HelpPage() {
  const notAvailable = useNotAvailable();
  return (
    <>
      <HelpHeader />
      <Container maxWidth="lg">
        <div className="helpTopics">
          {topics.map(([title, content, Icon]) => (
            <HelpTile
              key={title}
              title={title}
              content={content}
              icon={<Icon />}
              onClick={notAvailable}
            />
          ))}
        </div>
      </Container>
    </>
  );
}

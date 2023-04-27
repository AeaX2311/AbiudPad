import { WUsuarioContext } from "../../../context/WUsuarioContext";
import { useContext } from "react";
import { Container } from "@mui/system";
import EncabezadoPerfil from "./EncabezadoPerfil";
import PerfilDetalle from "./PerfilDetalle";

export default function Perfil() {
  const { usuarioAutentificado } = useContext(WUsuarioContext);

  return (
    <div>
      <center>
        <EncabezadoPerfil usuario={usuarioAutentificado} />
      </center>
      <Container maxWidth="lg">
        <PerfilDetalle />
      </Container>
    </div>
  );
}

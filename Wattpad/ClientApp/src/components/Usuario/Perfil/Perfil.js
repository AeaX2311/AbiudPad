import { WUsuarioContext } from "../../../context/WUsuarioContext";
import { useContext } from "react";
import Avatar from "@mui/material/Avatar";
import { Container } from "@mui/system";

export default function Perfil() {
  const { usuarioAutentificado } = useContext(WUsuarioContext);

  return (
    <div>
      <center>
        <EncabezadoPerfil usuario={usuarioAutentificado} />
      </center>
      <Container maxWidth="lg">
        <h1>Perfil</h1>
      </Container>
    </div>
  );
}

function EncabezadoPerfil({ usuario }) {
  return (
    <div style={{ background: "#CCCCCC", paddingTop: "108px" }}>
      <Avatar sx={{ width: "100px !important", height: "100px !important" }}>
        {usuario.nombre[0]}
      </Avatar>
      <h1 style={{ color: "white", textShadow: "0 0 10px rgba(0,0,0,.5)" }}>
        {usuario.nombre}
      </h1>
      <h3 style={{ color: "white" }}>{usuario.correoElectronico}</h3>
      <AyudaLectura />
    </div>
  );
}

function AyudaLectura() {
  return (
    <div className="listaLectura">
      <ItemAyuda texto="Trabajos" numero={0} />
      <ItemAyuda texto="Lista lectura" numero={0} />
      <ItemAyuda texto="Seguidores" numero={0} />
    </div>
  );
}

function ItemAyuda({ texto, numero }) {
  return (
    <div>
      <p style={{ color: "white", marginBottom: "5px" }}>{numero}</p>
      <p style={{ color: "white", marginTop: "5px" }}>{texto}</p>
    </div>
  );
}

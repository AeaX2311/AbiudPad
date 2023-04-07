import { WUsuarioContext } from "../../context/WUsuarioContext";
import { useContext } from "react";
import Avatar from "@mui/material/Avatar";

function Perfil() {
  const { usuarioAutentificado } = useContext(WUsuarioContext);

  return (
    <center>
      <Avatar sx={{width: '100px !important', height: '100px !important'}}>{usuarioAutentificado.nombre[0]}</Avatar>
      <h1>{usuarioAutentificado.nombre}</h1>
      <h3>{usuarioAutentificado.correoElectronico}</h3>
    </center>
  );
}

export default Perfil;

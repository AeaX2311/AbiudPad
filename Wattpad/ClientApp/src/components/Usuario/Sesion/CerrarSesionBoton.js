import { useContext } from "react";
import { WUsuarioContext } from "../../../context/WUsuarioContext";
import { Link as LinkR } from "react-router-dom";
import Typography from "@mui/material/Typography";

export default function CerrarSesionBoton() {
  const { cerrarSesion } = useContext(WUsuarioContext);

  const cerrarSesionActual = async () => {
    await cerrarSesion();
    window.location.href = "/";
  };

  return (
    <LinkR to="/" onClick={cerrarSesionActual}>
      <Typography textAlign="center">Cerrar Sesion</Typography>
    </LinkR>
  );
}

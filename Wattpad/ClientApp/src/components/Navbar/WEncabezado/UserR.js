import { useContext } from "react";
import { Link as LinkR } from "react-router-dom";
import { WUsuarioContext } from "../../../context/WUsuarioContext";
import CrearUsuarioDialog from "../../Usuario/Agregar/CrearUsuarioDialog";
import IniciarSesionDialog from "../../Usuario/Sesion/IniciarSesionDialog";
import LabelIconUsuario from "../../Usuario/Perfil/LabelIconUsuario";

export default function UserR() {
  const { isAuthenticated, usuarioAutentificado, userRole } =
    useContext(WUsuarioContext);

  return (
    <div className="divBotones">
      <CrearUsuarioDialog />

      <IniciarSesionDialog />

      {userRole != null && userRole === "A" && (
        <LinkR
          to="/AgregarLibro"
          underline="none"
          className="btnLinkEncabezado"
        >
          Escribir
        </LinkR>
      )}

      {isAuthenticated && (
        <LabelIconUsuario usuario={usuarioAutentificado} esEncabezado={true} />
      )}
    </div>
  );
}

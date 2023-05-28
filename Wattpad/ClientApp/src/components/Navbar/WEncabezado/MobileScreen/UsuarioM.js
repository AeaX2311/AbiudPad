import { useContext } from "react";
import { WUsuarioContext } from "../../../../context/WUsuarioContext";
import CrearUsuarioDialog from "../../../Usuario/Agregar/CrearUsuarioDialog";
import IniciarSesionDialog from "../../../Usuario/Sesion/IniciarSesionDialog";
import LabelIconUsuario from "../../../Usuario/Perfil/LabelIconUsuario";

export default function UsuarioM() {
  const { isAuthenticated, usuarioAutentificado } = useContext(WUsuarioContext);

  return (
    <div className="divBotonesM">
      <CrearUsuarioDialog />
      <IniciarSesionDialog />
      {isAuthenticated && (
        <LabelIconUsuario usuario={usuarioAutentificado} esEncabezado={true} />
      )}
    </div>
  );
}

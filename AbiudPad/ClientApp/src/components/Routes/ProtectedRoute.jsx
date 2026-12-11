import { Navigate } from "react-router-dom";
import { Container } from "@mui/material";
import { useContext } from "react";
import { WUsuarioContext, ROLES } from "../../context/WUsuarioContext";

export default function ProtectedRoute({ withAutorRol, container, children }) {
  //Verificar si el usuario esta autenticado
  const { userRole, isAuthenticated } = useContext(WUsuarioContext);

  //Si debo validar el rol, revisar que el rol sea A. Si no debo validar el rol, aceptame esta condicion siempre
  const validacionAutorONA = withAutorRol
    ? userRole != null && userRole === ROLES.writer
    : true;

  if (isAuthenticated && validacionAutorONA)
    return container ? (
      <Container maxWidth="lg" className="appContainer">
        {children}
      </Container>
    ) : (
      children
    );
  else return <Navigate to="/" />;
}

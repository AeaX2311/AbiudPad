import { useContext } from "react";
import { WUsuarioContext, ROLES } from "../../context/WUsuarioContext";
import Button from "@mui/material/Button";
import { Link as LinkR } from "react-router-dom";
import IniciarSesionDialog from "../Usuario/Sesion/IniciarSesionDialog";

export default function BotonesLeerEscribir() {
  const { isAuthenticated } = useContext(WUsuarioContext);

  return (
    <div style={{ marginBottom: "50px" }}>
      {isAuthenticated ? <LeerEscribirAuth /> : <LeerEscribirNoAuth />}
    </div>
  );
}

function LeerEscribirAuth() {
  const { userRole } = useContext(WUsuarioContext);
  const startRead = () => document.getElementById("toRead").click();
  const startWrite = () => document.getElementById("toWrite").click();

  return (
    <>
      <LinkR id="toRead" to="/Libros/4" style={{ display: "none" }} />
      <Button variant="contained" className="btnBanner" onClick={startRead}>
        Empezar a leer
      </Button>

      <LinkR id="toWrite" to="/AgregarLibro" style={{ display: "none" }} />
      {userRole === ROLES.writer && (
        <Button variant="contained" className="btnBanner" onClick={startWrite}>
          Empezar a escribir
        </Button>
      )}
    </>
  );
}

function LeerEscribirNoAuth() {
  const iniciarSesion = () => document.getElementById("btnIniciarSesion").click();
  const registrarse = () => document.getElementById("btnRegistrarse").click();

  return (
    <>
      <Button variant="contained" className="btnBanner" onClick={iniciarSesion}>
        Empezar a leer
      </Button>

      <Button variant="contained" className="btnBanner" onClick={registrarse}>
        Empezar a escribir
      </Button>
    </>
  );
}

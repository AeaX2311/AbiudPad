import { createContext, useState, useEffect } from "react";
import makeApiAuthenticatedRequest, {
  makeApiRequest,
} from "./AuthenticatedRequest";

export const WUsuarioContext = createContext();

/** Roles as the API names them (`role` of `GET api/users/me`). */
export const ROLES = { writer: "Writer", reader: "Reader" };

// The API speaks English; components keep the Spanish shape until Stage 5 renames them.
const toUsuario = (user) => ({
  idUsuario: user.id,
  nombre: user.name,
  correoElectronico: user.email,
  fechaNacimiento: user.birthDate,
  tipoUsuario: user.role,
  idTipoMembresia: user.membershipTier,
});

/** Date -> "yyyy-MM-dd" in local time (the API takes a date without time zone). */
const toDateOnly = (date) =>
  [
    date.getFullYear(),
    String(date.getMonth() + 1).padStart(2, "0"),
    String(date.getDate()).padStart(2, "0"),
  ].join("-");

export function WUsuarioContextProvider(props) {
  const [usuarioAutentificado, setUsuarioAutentificado] = useState([]); //Datos del usuario autentificado
  const [isAuthenticated, setIsAuthenticated] = useState(false); //Usuario autentificado
  const [userRole, setUserRole] = useState("T"); //Rol del usuario autentificado: T = Temporal, o un valor de ROLES

  //Cada vez que el usuario inicie o cierre sesion, se actualiza el estado de autenticacion
  useEffect(() => {
    try {
      getUserLogueado();
    } catch (error) {
      console.log("Usuario no autentificado, se usara usuario temporal");
    }
  }, [isAuthenticated]);

  /**
   * Inicia sesion en la aplicacion
   * @param {WLoginUsuario} usuario
   */
  async function iniciarSesion(usuario) {
    try {
      const result = await makeApiRequest(
        "auth/login",
        "POST",
        JSON.stringify({
          email: usuario.correoElectronico,
          password: usuario.contrasenia,
        })
      );

      localStorage.setItem("accessToken", result.token);
      setIsAuthenticated(true);
    } catch (error) {
      setIsAuthenticated(false);
      throw new Error(
        `Lo sentimos, no podemos encontrar una cuenta para el usuario: ${usuario.correoElectronico}.`
      );
    }
  }

  /**
   * Cierra sesion en la aplicacion
   */
  async function cerrarSesion() {
    try {
      localStorage.removeItem("accessToken");
      setIsAuthenticated(false);
      setUserRole("T");
    } catch {} //Ignore
  }

  /**
   * Obtiene un usuario en base a un token de autenticacion
   */
  async function getUserLogueado() {
    if (localStorage.getItem("accessToken") == null) return;

    try {
      const result = await makeApiAuthenticatedRequest("users/me", "GET");

      setUsuarioAutentificado(toUsuario(result));
      setIsAuthenticated(true);
      setUserRole(result.role);
    } catch (error) {
      setIsAuthenticated(false);
      setUserRole("T");
    }
  }

  /**
   * Crea un nuevo usuario
   * @param {WUsuario} usuario
   */
  async function addUsuario(usuario) {
    try {
      await makeApiRequest(
        "users",
        "POST",
        JSON.stringify({
          name: usuario.nombre,
          email: usuario.correoElectronico,
          birthDate: toDateOnly(usuario.fechaNacimiento),
          password: usuario.contrasenia,
          role: usuario.tipoUsuario,
        })
      );
    } catch (error) {
      throw new Error(error.message);
    }
  }

  /**
   * Genera el nombre del tipo de membresia del usuario autentificado, en base a su id
   * @returns {String} Tipo de membresia del usuario autentificado
   */
  function getTipoMembresia() {
    if (usuarioAutentificado == null) return "Básica";

    switch (
      usuarioAutentificado.idTipoMembresia // ids of membership_tiers
    ) {
      case 1:
        return "Básica";
      case 2:
        return "Premium";
      case 3:
        return "Premium+";
      default:
        return "Básica";
    }
  }

  /**
   * Cambia el tipo de membresia del usuario autentificado
   * @param {Int16Array} idTipoMembresia ...
   * @returns
   */
  async function setTipoMembresia(idTipoMembresia) {
    if (usuarioAutentificado == null) return;

    // The membership is a token claim, so the API answers with a new token.
    const result = await makeApiAuthenticatedRequest(
      "users/me/membership",
      "PUT",
      JSON.stringify({ membershipTier: idTipoMembresia })
    );
    localStorage.setItem("accessToken", result.token);
    await getUserLogueado();
  }

  return (
    <WUsuarioContext.Provider
      value={{
        isAuthenticated,
        usuarioAutentificado,
        userRole,
        getTipoMembresia,
        setTipoMembresia,
        addUsuario,
        iniciarSesion,
        cerrarSesion,
      }}
    >
      {props.children}
    </WUsuarioContext.Provider>
  );
}

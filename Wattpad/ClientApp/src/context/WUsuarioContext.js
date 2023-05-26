import { createContext, useState, useEffect } from "react";
import makeApiAuthenticatedRequest, {
  makeApiRequest,
} from "./AuthenticatedRequest";

export const WUsuarioContext = createContext();

export function WUsuarioContextProvider(props) {
  const [usuarioAutentificado, setUsuarioAutentificado] = useState([]); //Datos del usuario autentificado
  const [isAuthenticated, setIsAuthenticated] = useState(false); //Usuario autentificado
  const [userRole, setUserRole] = useState("T"); //Rol del usuario autentificado: T = Temporal, A = Autor, L = Lector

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
      const result = await makeApiAuthenticatedRequest(
        "WUsuario/Login",
        "POST",
        JSON.stringify(usuario)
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
      const result = await makeApiAuthenticatedRequest(
        "WUsuario/GetUsuarioLogeado",
        "GET"
      );

      setUsuarioAutentificado(result);
      setIsAuthenticated(true);
      setUserRole(result.tipoUsuario);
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
      await makeApiRequest("WUsuario", "POST", JSON.stringify(usuario));
    } catch (error) {
      throw new Error(error.message);
    }
  }

  /**
   * Actualiza un usuario
   * @param {WUsuario} usuario
   */
  async function updateUsuario(usuario) {
    try {
      const result = await makeApiAuthenticatedRequest(
        "WUsuario",
        "PUT",
        JSON.stringify(usuario),
        "application/json charset=utf-8",
        { idUsuario: usuario.idUsuario }
      );

      await cerrarSesion();
      await iniciarSesion(result);
    } catch (error) {
      throw new Error(error.message);
    }
  }

  /**
   * Elimina un usuario
   * @param {Int16Array} id
   */
  async function deleteUsuario(id) {
    try {
      await makeApiRequest("WUsuario/" + id, "DELETE");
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
      usuarioAutentificado.idTipoMembresia //It should be with a relation in w_tipos_membresias... xdd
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
    usuarioAutentificado.idTipoMembresia = idTipoMembresia;
    await updateUsuario(usuarioAutentificado);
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
        updateUsuario,
        deleteUsuario,
        iniciarSesion,
        cerrarSesion,
      }}
    >
      {props.children}
    </WUsuarioContext.Provider>
  );
}

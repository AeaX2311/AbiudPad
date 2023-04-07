import { createContext, useState, useEffect } from "react";
import api from "./WAutenticacionContext";

export const WUsuarioContext = createContext();

export function WUsuarioContextProvider(props) {
  const [usuarios, setUsuarios] = useState([]); //Lista de usuarios, CRUD
  const [usuarioAutentificado, setUsuarioAutentificado] = useState([]); //Datos del usuario autentificado
  const [isAuthenticated, setIsAuthenticated] = useState(false); //Usuario autentificado
  const [userRole, setUserRole] = useState("T"); //Rol del usuario autentificado: T = Temporal, A = Autor, L = Lector

  //TODO: ELIMINAR ESTO?????????????????????
  //Cuando inicies, carga los usuarios
  useEffect(() => {
    fetch("api/WUsuario", {
      method: "GET",
    })
      .then((response) => response.json())
      .then((data) => {
        setUsuarios(data);
      });
  }, []);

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
      const response = await fetch("api/WUsuario/Login", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify(usuario),
      });

      if (response.ok) {
        const data = await response.json();
        const tokenn = data.token;
        localStorage.setItem("accessToken", tokenn);

        setIsAuthenticated(true);
      } else {
        setIsAuthenticated(false);
        throw new Error("Lo sentimos, no podemos encontrar una cuenta para el usuario: " + usuario.correoElectronico + ".");
      }
    } catch (error) {
      throw new Error("Lo sentimos, no podemos encontrar una cuenta para el usuario: " + usuario.correoElectronico + ".");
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
    } catch (error) {
      console.log("Se cerro sesion");
    }
  }

  /**
   * Obtiene un usuario en base a un token de autenticacion
   */
  async function getUserLogueado() {
    if (localStorage.getItem("accessToken") == null || isAuthenticated) return;

    try {
      var token = localStorage.getItem("accessToken");
      const response = await fetch("api/WUsuario/GetUsuarioLogeado", {
        method: "GET",
        headers: {
          Authorization: "Bearer " + token,
        },
      });

      const data = await response.json();
      setUsuarioAutentificado(data);
      setIsAuthenticated(true);      
      setUserRole(usuarioAutentificado.tipoUsuario);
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
      const response = await fetch("api/WUsuario/", {
        method: "POST",
        headers: {
          "Content-Type": "application/json; charset=utf-8",
        },
        body: JSON.stringify(usuario),
      })

      if (response.ok) {
        const data = await response.json();
        setUsuarios([...usuarios, data]);
      } else {
        const error = await response.json();
        throw new Error(error.message);
      }
    } catch(error) {
      throw new Error(error.message);
    }
  }

  /**
   * Actualiza un usuario
   * @param {WUsuario} usuario
   */
  function updateUsuario(usuario) {
    fetch("api/WUsuario/" + usuario.id, {
      method: "PUT",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify(usuario),
    })
      .then((response) => response.json())
      .then((data) => {
        setUsuarios([...usuarios, data]);
      });
  }

  /**
   * Elimina un usuario
   * @param {Int16Array} id
   */
  function deleteUsuario(id) {
    fetch("api/WUsuario/" + id, {
      method: "DELETE",
    })
      //.then(response => response.json())
      .then(() => {
        setUsuarios(usuarios.filter((usuario) => usuario.id !== id));
      });
  }

  return (
    <WUsuarioContext.Provider
      value={{
        isAuthenticated,
        usuarioAutentificado,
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

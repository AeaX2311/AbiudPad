import { createContext, useState, useEffect } from "react";
import api from "./WAutenticacionContext";

export const WUsuarioContext = createContext();

export function WUsuarioContextProvider(props) {
  const [usuarios, setUsuarios] = useState([]); //Lista de usuarios, CRUD
  const [usuarioAutentificado, setUsuarioAutentificado] = useState([]); //Datos del usuario autentificado
  const [isAuthenticated, setIsAuthenticated] = useState(false); //Usuario autentificado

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
    console.log("useEffect");
    getUser();
  }, isAuthenticated);

  async function generarTokenInicioSesion(usuario) {
    const response = await fetch("api/WUsuario/Login", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify(usuario),
    });

    if (response.ok) {
      console.log("its ok");
      const data = await response.json();
      const tokenn = data.token;
      // setToken(tokenn);
      localStorage.setItem("accessToken", tokenn);

      setIsAuthenticated(true);
      //Setear usuario autentificado
      // await getUser(tokenn);
    } else {
      setIsAuthenticated(false);
    }
  }

  async function getUser() {
    var token = localStorage.getItem("accessToken");
    console.log("getUser: " + token);
    const response = await fetch("api/WUsuario/GetUsuarioLogeado", {
      method: "GET",
      headers: {
        Authorization: "Bearer " + token,
      },
    });

    const data = await response.json();
    console.log(data);
    setUsuarioAutentificado(data);
    console.log("ya le setee data");

    // .then((response) => response.json())
    // .then((user) => {
    //   setUsuarioAutentificado(user);
    // });
  }

  function addUsuario(usuario) {
    fetch("api/WUsuario/", {
      method: "POST",
      headers: {
        "Content-Type": "application/json; charset=utf-8",
      },
      body: JSON.stringify(usuario),
    })
      .then((response) => response.json())
      .then((data) => {
        setUsuarios([...usuarios, data]);
      });
  }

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
        // usuarios,
        // iniciarSesion,
        usuarioAutentificado,
        addUsuario,
        updateUsuario,
        deleteUsuario,
        generarTokenInicioSesion,
      }}
    >
      {props.children}
    </WUsuarioContext.Provider>
  );
}

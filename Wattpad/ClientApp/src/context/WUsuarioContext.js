import { createContext, useState, useEffect } from "react";

export const WUsuarioContext = createContext();

export function WUsuarioContextProvider(props) {
  const [usuarios, setUsuarios] = useState([]);
  const [usuarioAutentificado, setUsuarioAutentificado] = useState([]);

  useEffect(() => {
    fetch("api/WUsuario", {
      method: "GET",
    })
      .then((response) => response.json())
      .then((data) => {
        setUsuarios(data);
      });
  }, []);

  async function iniciarSesion(usuario) {
    fetch(
      `api/WUsuario/IniciarSesion?correoElectronico=${encodeURIComponent(
        usuario.correoElectronico
      )}&contrasenia=${encodeURIComponent(usuario.contrasenia)}`,
      { method: "GET" }
    )
      .then(async (response) => {
        console.log("RESPONSE")
        await response.json();
      })
      .then(async (data) => {
        console.log("DATA" + data);
        await setUsuarioAutentificado(data);
      })
      .catch((error) => {
        console.log("Error");
        console.log(error);
      });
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
        usuarios,
        iniciarSesion,
        usuarioAutentificado,
        addUsuario,
        updateUsuario,
        deleteUsuario,
      }}
    >
      {props.children}
    </WUsuarioContext.Provider>
  );
}

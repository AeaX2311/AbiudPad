import { createContext, useState, useEffect } from "react";

export const WUsuarioContext = createContext();

export function WUsuarioContextProvider(props) {
    const [ usuarios, setUsuarios ] = useState( [] );
    const [ usuarioAutentificado, setUsuarioAutentificado ] = useState( [] );

    useEffect(() => {
        fetch( 'api/WUsuario', {
            method: 'GET',
        })
            .then(response => response.json())
            .then(data => {
                setUsuarios(data);
            });
    }, []);

    //function getUsuarios() {
    //    fetch('api/WUsuario')
    //        .then(response => response.json())
    //        .then(data => {
    //            setUsuario(data);
    //        });
    //}

    function addUsuario(usuario) {
        fetch('api/WUsuario/', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(usuario)
        } ) 
            .then(response => response.json())
            .then(data => {
                setUsuarios([...usuarios, data]);
            });
    }

    function getUsuarioAutentificado( usuario ) {
        fetch( 'api/WUsuario/' + usuario, {
            method: 'GET'
        } )
            .then( response => response.json() )
            .then( data => {
                setUsuarioAutentificado( data );
                return usuarioAutentificado;
            })
    }

    function updateUsuario(usuario) {
        fetch('api/WUsuario/' + usuario.id, {
            method: 'PUT',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(usuario)
        })
            .then(response => response.json())
            .then(data => {
                setUsuarios([...usuarios, data]);
            });
    }

    function deleteUsuario(id) {
        fetch('api/WUsuario/' + id, {
            method: 'DELETE'
        })
            //.then(response => response.json())
            .then(() => {
                setUsuarios(usuarios.filter(usuario => usuario.id !== id));
            });
    }

    return (
        <WUsuarioContext.Provider value={{
            usuarios, getUsuarioAutentificado, addUsuario, updateUsuario, deleteUsuario
        }}>
            {props.children}
        </WUsuarioContext.Provider>
    );
}
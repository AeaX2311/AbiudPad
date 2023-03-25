import { createContext, useState, useEffect } from "react";

export const WCategoriaContext = createContext();

export function WCategoriaContextProvider(props) {
    const [categorias, setCategorias] = useState([]);

    useEffect(() => {
        fetch("api/WCategoria/GetAll")
            .then( response => {
                return response.json()
            })
            .then( responseJson => {
                console.log(responseJson);
                setCategorias(responseJson)
            })
    }, []);

    return (
        <WCategoriaContext.Provider value={{ categorias }}>
            {props.children}
        </WCategoriaContext.Provider>
    );        
}
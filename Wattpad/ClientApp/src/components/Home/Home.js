import './Home.css';
import { useContext } from 'react';
import { WUsuarioContext } from '../../context/WUsuarioContext';

function Home() {
    const { usuarioAutentificado } = useContext(WUsuarioContext);


    return <div id="app">
        <h1>Inicio</h1>
        <h2>{usuarioAutentificado.nombre}</h2>
    </div>
}

export default Home;
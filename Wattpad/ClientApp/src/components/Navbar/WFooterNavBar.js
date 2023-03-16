import Link from '@mui/material/Link';
import Button from '@mui/material/Button';
import Container from '@mui/material/Container';
import AppBar from '@mui/material/AppBar';
import Toolbar from '@mui/material/Toolbar';

import './NavBar.css'

function WFooterNavBar() {
    const fakeLinks1 = [
        [ "Historias pagadas", "/" ],
        [ "Prueba premium", "/" ],
        [ "Obtener la app", "/" ],
        [ "Idioma", "/" ],
        [ "Escritores", "/" ],
        [ "Negocio", "/" ],
        [ "Acerca de", "/" ]
    ];
    const fakeLinks2 = [
        ["Terminos", "/"],
        ["Privacidad", "/"],
        ["Accesibilidad", "/"],
        ["Ayuda", "/"],
    ];

    return (

        <AppBar position="sticky">
            <Container maxWidth="false" >
                <div className="footer">
                    <ul className="ulFooter">
                        { fakeLinks1.map( ( link, it ) => (
                            <li>
                                <Link to={ link[ 1 ] } key={ it } sx={ { my: 2, color: 'black', fontSize: '13px', fontWeight: '700' } } underline="hover">{ link[ 0 ] }</Link>
                            </li>                                
                        ) ) }     
                    </ul>
                    <ul className="ulFooter">
                        { fakeLinks2.map( ( link, it ) => (
                            <li>
                                <Link to={ link[ 1 ] } key={ it } sx={ { my: 2, color: 'black', fontSize: '13px', fontWeight: '700' } } underline="hover">{ link[ 0 ] }</Link>
                            </li>
                        ) ) }
                        <li>© 2023 Wattpad</li>
                    </ul>
                </div>
            </Container>

        </AppBar>        

    );
}

export default WFooterNavBar;
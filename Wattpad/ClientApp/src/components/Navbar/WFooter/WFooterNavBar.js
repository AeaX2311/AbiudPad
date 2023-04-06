import "../NavBar.css"

import Link from '@mui/material/Link';
import Container from '@mui/material/Container';
import AppBar from '@mui/material/AppBar';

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
                    <ul className="ulFooter" key="1">
                        { fakeLinks1.map( ( link, it ) => (
                            <li key={ it }>
                                <Link to={ link[ 1 ] } sx={ { my: 2, color: 'black', fontSize: '13px', fontWeight: '700' } } underline="hover">{ link[ 0 ] }</Link>
                            </li>                                
                        ) ) }     
                    </ul>
                    <ul className="ulFooter" key="2">
                        { fakeLinks2.map( ( link, it ) => (
                            <li key={ it + 7 }>
                                <Link to={ link[ 1 ] } sx={ { my: 2, color: 'black', fontSize: '13px', fontWeight: '700' } } underline="hover">{ link[ 0 ] }</Link>
                            </li>
                        ) ) }
                        <li key="20">© 2023 Wattpad</li>
                    </ul>
                </div>
            </Container>

        </AppBar>        

    );
}

export default WFooterNavBar;
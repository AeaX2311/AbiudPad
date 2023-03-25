import './NavBar.css'

import { useContext, useState, } from 'react';
import AppBar from '@mui/material/AppBar';
import Box from '@mui/material/Box';
import Toolbar from '@mui/material/Toolbar';
import IconButton from '@mui/material/IconButton';
import Typography from '@mui/material/Typography';
import Menu from '@mui/material/Menu';
import MenuIcon from '@mui/icons-material/Menu';
import Container from '@mui/material/Container';
import Avatar from '@mui/material/Avatar';
import Button from '@mui/material/Button';
import MenuItem from '@mui/material/MenuItem';
import { Link as LinkR } from 'react-router-dom';
import Link from '@mui/material/Link';
import CrearUsuarioDialog from '../Usuario/CrearDialogo';
import IniciarSesionDialog from '../Usuario/IniciarSesionDialog';
import { WCategoriaContext } from '../../context/WCategoriaContext';

const pages = [ 'Leer', 'Comunidad' ];//TODO: Borrar,. esto es para el "responsive" pero no se usara
const settings = ['Mi perfil', 'Mensajes', 'Notificaciones', 'Libreria', 'Ayuda', 'Configuraciones', 'Cerrar sesion'];

function WEncabezadoNavbar() {
    const { categorias } = useContext( WCategoriaContext );

    const [ anchorElNav, setAnchorElNav ] = useState( null );
    const [ anchorElUser, setAnchorElUser ] = useState( null );
    const [ anchoCategorias, setAnchoCategorias ] = useState( null );

    const handleOpenNavMenu = ( event ) => { setAnchorElNav( event.currentTarget ); };
    const handleOpenUserMenu = ( event ) => { setAnchorElUser( event.currentTarget ); };
    const handleOpenCategoriasMenu = ( event ) => { setAnchoCategorias( event.currentTarget ); };

    const handleCloseNavMenu = () => { setAnchorElNav( null ); };
    const handleCloseUserMenu = () => { setAnchorElUser( null ); };
    const handleCloseCategoriasMenu = () => { setAnchoCategorias( null ); };

    //TODO - Cambiar el avatar por el avatar del usuario
    // - Usar un drawwer en pantalla chica

    return (
        <AppBar position="sticky">

            <Container maxWidth="false">
                <Toolbar disableGutters>

                    {/*Logo en pantalla grande*/}
                    <Box sx={ { display: { xs: 'none', md: 'flex' } } }>
                        <LinkR to='/'>
                            <Button variant="text" size="small" style={ { display: "flex", flexDirection: "column" } }>
                                <img src="/resources/FullLogo.png" width="150" alt="folder" />
                            </Button>
                        </LinkR>
                    </Box>

                    {/*Menu desplazable en pantalla chica*/}
                    <Box sx={{ display: { xs: 'flex', md: 'none' } }}>
                        <IconButton
                            size="large"
                            aria-label="account of current user"
                            aria-controls="menu-appbar"
                            aria-haspopup="true"
                            onClick={handleOpenNavMenu}
                            color="inherit"
                        >
                            <MenuIcon />
                        </IconButton>

                        <Menu
                            id="menu-appbar"
                            anchorEl={anchorElNav}
                            anchorOrigin={{
                                vertical: 'bottom',
                                horizontal: 'left',
                            }}
                            keepMounted
                            transformOrigin={{
                                vertical: 'top',
                                horizontal: 'left',
                            }}
                            open={Boolean(anchorElNav)}
                            onClose={handleCloseNavMenu}
                            sx={{
                                display: { xs: 'block', md: 'none' },
                            }}
                        >
                            {pages.map((page) => (
                                <MenuItem key={page} onClick={handleCloseNavMenu}>
                                    <Typography textAlign="center">{page}</Typography>
                                </MenuItem>
                            ))}
                        </Menu>
                    </Box>

                    {/*Logo en pantalla chica*/ }
                    <Box sx={ { flexGrow: 1, display: { xs: 'flex', md: 'none' } } }>
                        <LinkR to='/'>
                            <Button variant="text" size="small" style={ { display: "flex", flexDirection: "column" } }>
                                <img src="/resources/FullLogo.png" width="150" alt="folder" />
                            </Button>
                        </LinkR>
                    </Box>

                    {/*Botones en pantalla grande*/}
                    <Box sx={ { flexGrow: 1, display: { xs: 'none', md: 'flex' } } }>
                        <LinkR to='/AgregarLibro' key='btnAgregarLibro'><Button className="btnLinkEncabezado">Crear libro</Button></LinkR>
                        <Button key='btnLeer' sx={ { my: 2, color: 'black', display: 'block' } } onClick={ handleOpenCategoriasMenu }>Leer</Button>
                        <LinkR to='/Comunidad' key='btnComunidad'><Link underline="none" className="btnLinkEncabezado">Comunidad</Link></LinkR>

                        <Menu id="menu-categorias" sx={ { mt: '45px' } } anchorEl={ anchoCategorias } keepMounted open={ Boolean( anchoCategorias ) } onClose={ handleCloseCategoriasMenu }
                            anchorOrigin={ {
                                vertical: 'top',
                                horizontal: 'right',
                            } }
                            transformOrigin={ {
                                vertical: 'top',
                                horizontal: 'right',
                            } }
                        >
                            { categorias.map( ( categoria ) => (
                                <MenuItem key={ categoria.idCategoria } onClick={ handleCloseCategoriasMenu }>
                                    <LinkR to='/Libros'>
                                        <Typography textAlign="center">{ categoria.nombre }</Typography>
                                    </LinkR>
                                </MenuItem>
                            ) ) }
                        </Menu>
                    </Box>

                    {/*Boton de usuario y menu*/}
                    <Box sx={ { flexGrow: 0 } }>

                        <CrearUsuarioDialog />
                        <IniciarSesionDialog />
                        
                        <IconButton onClick={handleOpenUserMenu} sx={{ p: 0 }}>
                            <Avatar alt="Remy Sharp" src="/static/images/avatar/2.jpg" />
                        </IconButton>
                        <Menu id="menu-appbar" sx={{ mt: '45px' }} anchorEl={anchorElUser} keepMounted open={Boolean(anchorElUser)} onClose={handleCloseUserMenu}
                            anchorOrigin={{
                                vertical: 'top',
                                horizontal: 'right',
                            }}
                            transformOrigin={{
                                vertical: 'top',
                                horizontal: 'right',
                            }}
                        >
                            {settings.map((setting) => (
                                <MenuItem key={ setting } onClick={ handleCloseUserMenu }>
                                    <LinkR to='/Perfil'>
                                        <Typography textAlign="center">{setting}</Typography>
                                    </LinkR>
                                </MenuItem>
                            ))}
                        </Menu>
                    </Box>


                </Toolbar>
            </Container>
        </AppBar>
    );
}
export default WEncabezadoNavbar;
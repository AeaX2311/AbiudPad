import './Index.css'
import React from 'react';
import { createRoot } from 'react-dom/client';
import { BrowserRouter, Routes, Route } from 'react-router-dom';
import { WLibroContextProvider } from './context/WLibroContext';
import Container from '@mui/material/Container';
import Comunidad from './components/Comunidad/Comunidad';
import Home from './components/Home/Home';
import Perfil from './components/Configuracion/Perfil';
import ListadoLibros from './components/Libro/ListadoLibros';
import WEncabezadoNavbar from './components/Navbar/WEncabezadoNavbar';
import NotFound from './components/Pages/NotFound';
import WFooterNavBar from './components/Navbar/WFooterNavBar';
import { WUsuarioContextProvider } from './context/WUsuarioContext';
import AgregarLibro from './components/Libro/AgregarLibro';
import { WCategoriaContextProvider } from './context/WCategoriaContext';

const baseUrl = document.getElementsByTagName('base')[0].getAttribute('href');
const rootElement = document.getElementById('root');
const root = createRoot(rootElement);

root.render(
    <BrowserRouter basename={baseUrl}>
        <WLibroContextProvider>
            <WUsuarioContextProvider>
                <WCategoriaContextProvider>
                    <WEncabezadoNavbar />
                    <Container maxWidth="lg" className="appContainer">
                        <Routes>
                            <Route path="/" element={ <Home /> } />
                            <Route path="/Libros" element={ <ListadoLibros /> } />
                            <Route path="/AgregarLibro" element={ <AgregarLibro /> } />
                            <Route path="/Comunidad" element={ <Comunidad /> } />
                            <Route path="/Perfil" element={ <Perfil /> } />
                            <Route path="*" element={ <NotFound /> } />
                        </Routes>
                    </Container>
                </WCategoriaContextProvider>
            </WUsuarioContextProvider>
            <WFooterNavBar />
        </WLibroContextProvider>
    </BrowserRouter>
);

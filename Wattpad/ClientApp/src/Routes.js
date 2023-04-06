import { Routes, Route } from "react-router-dom";
import Home from "./components/Home/Home";
import ListadoLibros from "./components/Libro/ListadoLibros";
import AgregarLibro from "./components/Libro/AgregarLibro";
import Comunidad from "./components/Comunidad/Comunidad";
import Perfil from "./components/Configuracion/Perfil";
import Mensajes from "./components/Configuracion/Mensajes";
import Notificaciones from "./components/Configuracion/Notificaciones";
import Libreria from "./components/Configuracion/Libreria";
import Ayuda from "./components/Configuracion/Ayuda";
import Configuraciones from "./components/Configuracion/Configuraciones";
import NotFound from "./components/Pages/NotFound";

export default function AppRoutes() {
  return (
    <Routes>
      <Route path="/" element={<Home />} />
      <Route path="/Libros" element={<ListadoLibros />} />
      <Route path="/AgregarLibro" element={<AgregarLibro />} />
      <Route path="/Comunidad" element={<Comunidad />} />
      <Route path="/Perfil" element={<Perfil />} />
      <Route path="/Mensajes" element={<Mensajes />} />
      <Route path="/Notificaciones" element={<Notificaciones />} />
      <Route path="/Libreria" element={<Libreria />} />
      <Route path="/Ayuda" element={<Ayuda />} />
      <Route path="/Configuraciones" element={<Configuraciones />} />
      <Route path="*" element={<NotFound />} />
    </Routes>
  );
}

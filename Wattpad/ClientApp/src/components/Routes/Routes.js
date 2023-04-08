import { Routes, Route } from "react-router-dom";
import { useContext } from "react";
import { WUsuarioContext } from "../../context/WUsuarioContext";
import ProtectedRoute from "./ProtectedRoute";
import Home from "../Home/Home";
import ListadoLibros from "../Libro/ListadoLibros";
import AgregarLibro from "../Libro/AgregarLibro";
import Comunidad from "../Comunidad/Comunidad";
import Perfil from "../Usuario/Perfil"
import Mensajes from "../Configuracion/Mensajes";
import Notificaciones from "../Configuracion/Notificaciones";
import Libreria from "../Configuracion/Libreria";
import Ayuda from "../Configuracion/Ayuda";
import Configuraciones from "../Configuracion/Configuraciones";
import NotFound from "../Pages/NotFound";
import DetalleLibro from "../Libro/DetalleLibro";

export default function AppRoutes() {
  const { userRole, isAuthenticated } = useContext(WUsuarioContext);
  const isAutor = userRole != null && userRole === "A";
  return (
    <Routes>
      <Route path="/" element={<Home />} />
      <Route path="*" element={<NotFound />} />
      <Route
        path="/AgregarLibro"
        element={
          <ProtectedRoute rendered={isAutor}>
            <AgregarLibro />
          </ProtectedRoute>
        }
      />
      <Route
        path="/Libros"
        element={
          <ProtectedRoute rendered={isAuthenticated}>
            <ListadoLibros />
          </ProtectedRoute>
        }
      />
      <Route
        path="/Comunidad"
        element={
          <ProtectedRoute rendered={isAuthenticated}>
            <Comunidad />
          </ProtectedRoute>
        }
      />
      <Route
        path="/Perfil"
        element={
          <ProtectedRoute rendered={isAuthenticated}>
            <Perfil />
          </ProtectedRoute>
        }
      ></Route>
      <Route
        path="/Mensajes"
        element={
          <ProtectedRoute rendered={isAuthenticated}>
            <Mensajes />
          </ProtectedRoute>
        }
      ></Route>
      <Route
        path="/Notificaciones"
        element={
          <ProtectedRoute rendered={isAuthenticated}>
            <Notificaciones />
          </ProtectedRoute>
        }
      ></Route>
      <Route
        path="/Libreria"
        element={
          <ProtectedRoute rendered={isAuthenticated}>
            <Libreria />
          </ProtectedRoute>
        }
      ></Route>
      <Route
        path="/Ayuda"
        element={
          <ProtectedRoute rendered={isAuthenticated}>
            <Ayuda />
          </ProtectedRoute>
        }
      ></Route>
      <Route
        path="/Configuraciones"
        element={
          <ProtectedRoute rendered={isAuthenticated}>
            <Configuraciones />
          </ProtectedRoute>
        }
      ></Route>    
      <Route
        path="/DetalleLibro/:idLibro"
        element={
          <ProtectedRoute rendered={isAuthenticated}>
            <DetalleLibro />
          </ProtectedRoute>
        }
      ></Route>    


    </Routes>
  );
}

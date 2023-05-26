import AgregarLibro from "../../Libro/Agregar/AgregarLibro";
import ListadoLibros from "../../Libro/Listado/ListadoLibros";
import DetalleLibro from "../../Libro/Detalle/DetalleLibro";
import Perfil from "../../Usuario/Perfil/Perfil";
import Mensajes from "../../Configuracion/Mensajes";
import Notificaciones from "../../Configuracion/Notificaciones";
import Libreria from "../../Configuracion/Libreria/Libreria";
import Ayuda from "../../Configuracion/Ayuda/Ayuda";
import Configuraciones from "../../Configuracion/Configuraciones";
import LeerCapitulo from "../../Libro/Leer/LeerCapitulo";
import EditarLibro from "../../Libro/Editar/EditarLibro";
import VerMisHistorias from "../../Libro/Editar/VerMisHistorias";
import AgregarCapitulo from "../../Libro/Agregar/AgregarCapitulo";
import EditarCapitulo from "../../Libro/Editar/EditarCapitulo";
import Premium from "../../Usuario/Premium/Premium";

export const rutasProtegidas = [
  {
    path: "/AgregarLibro",
    component: <AgregarLibro />,
    withAutorRol: true,
    container: true,
  },
  {
    path: "/Libros/:idCategoria",
    component: <ListadoLibros />,
    withAutorRol: false,
    container: true,
  },
  {
    path: "/Perfil",
    component: <Perfil />,
    withAutorRol: false,
    container: false,
  },
  {
    path: "/Mensajes",
    component: <Mensajes />,
    withAutorRol: false,
    container: true,
  },
  {
    path: "/Notificaciones",
    component: <Notificaciones />,
    withAutorRol: false,
    container: true,
  },
  {
    path: "/Libreria",
    component: <Libreria />,
    withAutorRol: false,
    container: true,
  },
  {
    path: "/Ayuda",
    component: <Ayuda />,
    withAutorRol: false,
    container: false,
  },
  {
    path: "/Configuraciones",
    component: <Configuraciones />,
    withAutorRol: false,
    container: true,
  },
  {
    path: "/DetalleLibro/:idLibro",
    component: <DetalleLibro />,
    withAutorRol: false,
    container: false,
  },
  {
    path: "/LeerCapitulo/:idLibro/:idCapitulo",
    component: <LeerCapitulo />,
    withAutorRol: false,
    container: false,
  },
  {
    path: "/EditarLibro/:idLibro",
    component: <EditarLibro />,
    withAutorRol: true,
    container: true,
  },
  {
    path: "/VerMisHistorias",
    component: <VerMisHistorias />,
    withAutorRol: true,
    container: true,
  },
  {
    path: "/AgregarCapitulo/:idLibro",
    component: <AgregarCapitulo />,
    withAutorRol: true,
    container: false,
  },
  {
    path: "/EditarCapitulo/:idLibro/:idCapitulo",
    component: <EditarCapitulo />,
    withAutorRol: false,
    container: false,
  },
  {
    path: "/Premium",
    component: <Premium />,
    withAutorRol: false,
    container: false,
  }
];

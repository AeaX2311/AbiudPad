import { useState, useContext } from "react";
import { IconButton } from "@mui/material";
import { Link as LinkR } from "react-router-dom";
import { WUsuarioContext } from "../../../context/WUsuarioContext";
import Avatar from "@mui/material/Avatar";
import Menu from "@mui/material/Menu";
import MenuItem from "@mui/material/MenuItem";
import Typography from "@mui/material/Typography";
import CrearUsuarioDialog from "../../Usuario/CrearUsuarioDialog";
import IniciarSesionDialog from "../../Usuario/IniciarSesionDialog";
import CerrarSesionBoton from "../../Usuario/CerrarSesionBoton";
import ArrowDropDownIcon from '@mui/icons-material/ArrowDropDown';

const settings = [
  ["Mi perfil", "/Perfil"],
  ["Mensajes", "/Mensajes"],
  ["Notificaciones", "/Notificaciones"],
  ["Libreria", "/Libreria"],
  ["Ayuda", "/Ayuda"],
  ["Configuraciones", "/Configuraciones"],
];

export default function UserR() {
  const { isAuthenticated, usuarioAutentificado, userRole } = useContext(WUsuarioContext);

  const [anchorElUser, setAnchorElUser] = useState(null);
  const handleOpenUserMenu = (event) => {
    setAnchorElUser(event.currentTarget);
  };
  const handleCloseUserMenu = () => {
    setAnchorElUser(null);
  };

  return (
    <div className="divBotones">
      <CrearUsuarioDialog />

      <IniciarSesionDialog />

      {userRole != null && userRole === "A" && (
            <LinkR
              to="/AgregarLibro"
              underline="none"
              className="btnLinkEncabezado"
            >
              Escribir
            </LinkR>
          )}

      {isAuthenticated && (
        <>
          <IconButton onClick={handleOpenUserMenu} sx={{ p: 0 }}>
            <Avatar>{usuarioAutentificado.nombre[0]}</Avatar>
            <Typography variant="subtitle1" sx={{color:'black', paddingLeft: '7px', fontWeight: 'bold'}}>{usuarioAutentificado.nombre}</Typography>
            <ArrowDropDownIcon/>

          </IconButton>        
        </>
      )}

      <Menu
        id="menu-appbar"
        sx={{ mt: "45px" }}
        anchorEl={anchorElUser}
        keepMounted
        open={Boolean(anchorElUser)}
        onClose={handleCloseUserMenu}
        anchorOrigin={{
          vertical: "top",
          horizontal: "right",
        }}
        transformOrigin={{
          vertical: "top",
          horizontal: "right",
        }}
      >
        {settings.map((setting) => (
          <MenuItem key={setting[0]} onClick={handleCloseUserMenu}>
            <LinkR to={setting[1]}>
              <Typography textAlign="center">{setting[0]}</Typography>
            </LinkR>
          </MenuItem>
        ))}

        <MenuItem onClick={handleCloseUserMenu}>
          <CerrarSesionBoton />
        </MenuItem>
      </Menu>
    </div>
  );
}

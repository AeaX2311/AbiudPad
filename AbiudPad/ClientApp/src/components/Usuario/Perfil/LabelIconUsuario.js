import { useState } from "react";
import { IconButton } from "@mui/material";
import { Link as LinkR } from "react-router-dom";
import Menu from "@mui/material/Menu";
import MenuItem from "@mui/material/MenuItem";
import Avatar from "@mui/material/Avatar";
import Typography from "@mui/material/Typography";
import ArrowDropDownIcon from "@mui/icons-material/ArrowDropDown";
import CerrarSesionBoton from "../Sesion/CerrarSesionBoton";
import Skeleton from "@mui/material/Skeleton";
import Box from "@mui/material/Box";

const settings = [
  ["Mi perfil", "/Perfil"],
  ["Mensajes", "/Mensajes"],
  ["Notificaciones", "/Notificaciones"],
  ["Libreria", "/Libreria"],
  ["Ayuda", "/Ayuda"],
  ["Configuraciones", "/Configuraciones"],
];

export default function LabelIconUsuario({ usuario, esEncabezado }) {
  const [anchorElUser, setAnchorElUser] = useState(null);

  const handleOpenUserMenu = (event) => {
    setAnchorElUser(event.currentTarget);
  };
  const handleCloseUserMenu = () => {
    setAnchorElUser(null);
  };

  return (
    <>
      {usuario ? (
        <IconButton
          onClick={esEncabezado ? handleOpenUserMenu : () => {}}
          sx={{ p: 0 }}
        >
          <Avatar>{usuario.nombre[0]}</Avatar>

          {esEncabezado ? (
            <Box sx={{ display: { xs: "none", md: "flex" } }}>
              <UserNameTitle usuario={usuario} />
              <ArrowDropDownIcon />
            </Box>
          ) : (
            <>
              <UserNameTitle usuario={usuario} />
            </>
          )}
        </IconButton>
      ) : (
        <Skeleton variant="rectangular" width={127} />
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
            <LinkR to={setting[1]} className="containerSelectionMenu">
              <Typography className="itemSelectionMenu">
                {setting[0]}
              </Typography>
            </LinkR>
          </MenuItem>
        ))}

        <MenuItem onClick={handleCloseUserMenu}>
          <CerrarSesionBoton />
        </MenuItem>
      </Menu>
    </>
  );
}

function UserNameTitle({ usuario }) {
  return (
    <Typography
      variant="subtitle1"
      sx={{ color: "black", paddingLeft: "7px", fontWeight: "bold" }}
    >
      {usuario.nombre}
    </Typography>
  );
}

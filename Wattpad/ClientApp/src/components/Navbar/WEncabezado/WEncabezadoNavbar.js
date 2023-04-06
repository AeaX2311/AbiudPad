import "../NavBar.css";

import { useContext, useState } from "react";
import AppBar from "@mui/material/AppBar";
import Box from "@mui/material/Box";
import Toolbar from "@mui/material/Toolbar";
import IconButton from "@mui/material/IconButton";
import Typography from "@mui/material/Typography";
import Menu from "@mui/material/Menu";
import MenuIcon from "@mui/icons-material/Menu";
import Container from "@mui/material/Container";
import Avatar from "@mui/material/Avatar";
import Button from "@mui/material/Button";
import MenuItem from "@mui/material/MenuItem";
import { Link as LinkR } from "react-router-dom";
import CrearUsuarioDialog from "../../Usuario/CrearDialogo";
import IniciarSesionDialog from "../../Usuario/IniciarSesionDialog";
import { WCategoriaContext } from "../../../context/WCategoriaContext";
import CerrarSesionBoton from "../../Usuario/CerrarSesionBoton";
import LogoFS from "./FullScreen/LogoFS";
import MenuM from "./MobileScreen/MenuM";
import LogoM from "./MobileScreen/LogoM";
import MenuFS from "./FullScreen/MenuFS";
import UserR from "./UserR";

export default function WEncabezadoNavbar() {
  //TODO - Cambiar el avatar por el avatar del usuario
  // - Usar un drawwer en pantalla chica

  return (
    <AppBar position="sticky">
      <Container maxWidth="false">
        <Toolbar disableGutters>
          {/*Logo en pantalla grande*/}
          <LogoFS />

          {/*Menu desplazable en pantalla chica*/}
          <MenuM />

          {/*Logo en pantalla chica*/}
          <LogoM />

          {/*Botones en pantalla grande*/}
          <MenuFS />

          {/*Boton de usuario y menu*/}
          <UserR />
        </Toolbar>
      </Container>
    </AppBar>
  );
}

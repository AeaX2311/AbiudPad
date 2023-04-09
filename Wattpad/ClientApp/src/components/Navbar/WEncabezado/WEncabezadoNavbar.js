import "../NavBar.css";

import AppBar from "@mui/material/AppBar";
import Toolbar from "@mui/material/Toolbar";
import Container from "@mui/material/Container";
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
      <Container maxWidth="false" className="myNavbar">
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

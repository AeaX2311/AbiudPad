import { useContext, useState } from "react";
import { Link as LinkR } from "react-router-dom";
import { WUsuarioContext, ROLES } from "../../../../context/WUsuarioContext";
import Menu from "@mui/material/Menu";
import { MenuItem, Typography } from "@mui/material";
import CrearUsuarioDialog from "../../../Usuario/Agregar/CrearUsuarioDialog";
import IniciarSesionDialog from "../../../Usuario/Sesion/IniciarSesionDialog";
import LabelIconUsuario from "../../../Usuario/Perfil/LabelIconUsuario";
import ArrowDropDownIcon from "@mui/icons-material/ArrowDropDown";
import PremiumBoton from "../../../Usuario/Premium/PremiumBoton";

export default function UserFS() {
  const { isAuthenticated, usuarioAutentificado, userRole } =
    useContext(WUsuarioContext);

  const [anchoEscribir, setAnchoEscribir] = useState(null);
  const handleOpenEscribirMenu = (event) => {
    setAnchoEscribir(event.currentTarget);
  };
  const handleCloseEscribirMenu = () => {
    setAnchoEscribir(null);
  };

  return (
    <div className="divBotones">
      {isAuthenticated && <PremiumBoton />}

      <CrearUsuarioDialog />

      <IniciarSesionDialog />

      {userRole != null && userRole === ROLES.writer && (
        <LinkR
          to="#"
          underline="none"
          onClick={handleOpenEscribirMenu}
          className="btnLinkEncabezado"
        >
          <div style={{ display: "flex", alignItems: "center" }}>
            Escribir
            <ArrowDropDownIcon />
          </div>
        </LinkR>
      )}

      {isAuthenticated && (
        <LabelIconUsuario usuario={usuarioAutentificado} esEncabezado={true} />
      )}

      <Menu
        id="menu-escribir"
        sx={{ mt: "45px" }}
        anchorEl={anchoEscribir}
        keepMounted
        open={Boolean(anchoEscribir)}
        onClose={handleCloseEscribirMenu}
        anchorOrigin={{
          vertical: "top",
          horizontal: "right",
        }}
        transformOrigin={{
          vertical: "top",
          horizontal: "right",
        }}
      >
        <MenuItem onClick={handleCloseEscribirMenu}>
          <LinkR
            to="/AgregarLibro"
            underline="none"
            className="btnLinkEncabezado containerSelectionMenu"
          >
            <Typography className="itemSelectionMenu">
              Crear nueva historia
            </Typography>
          </LinkR>
        </MenuItem>
        <MenuItem onClick={handleCloseEscribirMenu}>
          <LinkR
            to="/VerMisHistorias"
            underline="none"
            className="btnLinkEncabezado containerSelectionMenu"
          >
            <Typography className="itemSelectionMenu">
              Ver mis historias
            </Typography>
          </LinkR>
        </MenuItem>
      </Menu>
    </div>
  );
}

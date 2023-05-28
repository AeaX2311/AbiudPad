import React, { useState, useContext } from "react";
import { Link as LinkR } from "react-router-dom";
import { WUsuarioContext } from "../../../../context/WUsuarioContext";
import Menu from "@mui/material/Menu";
import { MenuItem } from "@mui/material";
import DriveFileRenameOutlineOutlinedIcon from "@mui/icons-material/DriveFileRenameOutlineOutlined";

export default function EscribirM() {
  const { userRole } = useContext(WUsuarioContext);
  const handleOpenEscribirMenu = (event) => {
    setAnchoEscribir(event.currentTarget);
  };
  const [anchoEscribir, setAnchoEscribir] = useState(null);
  const handleCloseEscribirMenu = () => {
    setAnchoEscribir(null);
  };

  return (
    <>
      {userRole != null && userRole === "A" && (
        <LinkR
          to="#"
          underline="none"
          onClick={handleOpenEscribirMenu}
          className="btnLinkEncabezado"
        >
          <DriveFileRenameOutlineOutlinedIcon />
        </LinkR>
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
            className="btnLinkEncabezado"
          >
            Crear nueva historia
          </LinkR>
        </MenuItem>
        <MenuItem onClick={handleCloseEscribirMenu}>
          <LinkR
            to="/VerMisHistorias"
            underline="none"
            className="btnLinkEncabezado"
          >
            Ver mis historias
          </LinkR>
        </MenuItem>
      </Menu>
    </>
  );
}

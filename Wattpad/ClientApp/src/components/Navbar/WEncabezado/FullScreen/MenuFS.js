import React, { useState } from "react";
import { WCategoriaContext } from "../../../../context/WCategoriaContext";
import { WUsuarioContext } from "../../../../context/WUsuarioContext";
import { Link as LinkR } from "react-router-dom";
import { useContext } from "react";
import Box from "@mui/material/Box";
import Menu from "@mui/material/Menu";
import MenuItem from "@mui/material/MenuItem";
import Typography from "@mui/material/Typography";

export default function MenuFS() {
  const { categorias } = useContext(WCategoriaContext);
  const { isAuthenticated, userRole } = useContext(WUsuarioContext);

  const [anchoCategorias, setAnchoCategorias] = useState(null);
  const handleOpenCategoriasMenu = (event) => {
    setAnchoCategorias(event.currentTarget);
  };
  const handleCloseCategoriasMenu = () => {
    setAnchoCategorias(null);
  };

  return (
    <Box sx={{ flexGrow: 1, display: { xs: "none", md: "flex" } }}>
      {isAuthenticated && (
        <>
          {userRole != null && userRole.equals("A") && (
            <LinkR
              to="/AgregarLibro"
              underline="none"
              className="btnLinkEncabezado"
            >
              Crear libro
            </LinkR>
          )}

          <LinkR
            to="#"
            key="btnLeer"
            underline="none"
            onClick={handleOpenCategoriasMenu}
            className="btnLinkEncabezado"
          >
            Leer
          </LinkR>

          <LinkR
            to="/Comunidad"
            key="btnComunidad"
            underline="none"
            className="btnLinkEncabezado"
          >
            Comunidad
          </LinkR>
        </>
      )}

      <Menu
        id="menu-categorias"
        sx={{ mt: "45px" }}
        anchorEl={anchoCategorias}
        keepMounted
        open={Boolean(anchoCategorias)}
        onClose={handleCloseCategoriasMenu}
        anchorOrigin={{
          vertical: "top",
          horizontal: "right",
        }}
        transformOrigin={{
          vertical: "top",
          horizontal: "right",
        }}
      >
        {categorias.map((categoria) => (
          <MenuItem
            key={categoria.idCategoria}
            onClick={handleCloseCategoriasMenu}
          >
            <LinkR to="/Libros">
              <Typography textAlign="center">{categoria.nombre}</Typography>
            </LinkR>
          </MenuItem>
        ))}
      </Menu>
    </Box>
  );
}

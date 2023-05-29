import React, { useState } from "react";
import { WCategoriaContext } from "../../../../context/WCategoriaContext";
import { WUsuarioContext } from "../../../../context/WUsuarioContext";
import { Link as LinkR } from "react-router-dom";
import { useContext } from "react";
import Menu from "@mui/material/Menu";
import MenuItem from "@mui/material/MenuItem";
import Typography from "@mui/material/Typography";

export default function MenuFS() {
  const { categorias } = useContext(WCategoriaContext);
  const { isAuthenticated } = useContext(WUsuarioContext);

  const [anchoCategorias, setAnchoCategorias] = useState(null);
  const handleOpenCategoriasMenu = (event) => {
    setAnchoCategorias(event.currentTarget);
  };
  const handleCloseCategoriasMenu = () => {
    setAnchoCategorias(null);
  };

  return (
    <>
      {isAuthenticated && (
        <>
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
            to="/DetalleLibro/16"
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
            <LinkR
              to={`/Libros/${categoria.idCategoria}`}
              className="containerSelectionMenu"
            >
              <Typography className="itemSelectionMenu">
                {categoria.nombre}
              </Typography>
            </LinkR>
          </MenuItem>
        ))}
      </Menu>
    </>
  );
}

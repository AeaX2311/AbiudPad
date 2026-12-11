import { useState } from "react";
import { useContext } from "react";
import { Link as LinkR } from "react-router-dom";
import { WCategoriaContext } from "../../../../context/WCategoriaContext";
import { WUsuarioContext } from "../../../../context/WUsuarioContext";
import IconButton from "@mui/material/IconButton";
import Menu from "@mui/material/Menu";
import MenuItem from "@mui/material/MenuItem";
import AutoStoriesOutlinedIcon from "@mui/icons-material/AutoStoriesOutlined";
import Typography from "@mui/material/Typography";

export default function MenuM() {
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
          <IconButton
            size="large"
            aria-label="account of current user"
            aria-controls="menu-appbar"
            aria-haspopup="true"
            onClick={handleOpenCategoriasMenu}
            color="inherit"
          >
            <AutoStoriesOutlinedIcon />
          </IconButton>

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
      )}
    </>
  );
}

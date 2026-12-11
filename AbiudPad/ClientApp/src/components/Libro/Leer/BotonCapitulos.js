import { useState } from "react";
import { useNavigate } from "react-router-dom";
import { Button, Divider } from "@mui/material";
import ExpandMoreIcon from "@mui/icons-material/ExpandMore";
import CardMedia from "@mui/material/CardMedia";
import Menu from "@mui/material/Menu";
import MenuItem from "@mui/material/MenuItem";

export default function BotonCapitulos({ libro, selectedIdCapitulo }) {
  const capitulos = libro.capitulos;
  const navigate = useNavigate();

  const [anchorEl, setAnchorEl] = useState(null);
  const open = Boolean(anchorEl);
  const handleClick = (event) => {
    setAnchorEl(event.currentTarget);
  };
  const handleClose = (idCapitulo) => {
    setAnchorEl(null);
    if (!isNaN(parseInt(idCapitulo)))
      navigate(`/LeerCapitulo/${libro.idLibro}/${idCapitulo}`);
  };

  return (
    <>
      <Button
        className="btnCapitulos"
        endIcon={<ExpandMoreIcon />}
        onClick={handleClick}
      >
        <CardMedia
          component="img"
          image={"/resources/portadas/" + libro.portadaNombreImagen}
          alt={libro.nombre}
          sx={{ width: 28, height: 43 }}
        />
        <div style={{ paddingLeft: "10px", textAlign: "left" }}>
          <h2 className="titleButtonCapitulos">{libro.nombre}</h2>
          <h3 className="subtitleButtonCapitulos">
            by {libro.usuarioAutor.nombre}
          </h3>
        </div>
      </Button>

      <Menu
        id="capitulosMenu"
        MenuListProps={{
          "aria-labelledby": "long-button",
        }}
        anchorEl={anchorEl}
        open={open}
        onClose={handleClose}
        PaperProps={{
          style: {
            maxHeight: "480px",
            minWidth: "300px",
          },
        }}
      >
        <center style={{ padding: "10px 60px" }}>
          <h2 className="titleButtonCapitulos">{libro.nombre}</h2>
          <h3 className="subtitleButtonCapitulos">Tabla de contenidos</h3>
        </center>
        <Divider />
        {capitulos.map((capitulo) => (
          <MenuItem
            key={capitulo.idCapitulo}
            selected={selectedIdCapitulo === capitulo.idCapitulo}
            onClick={() => handleClose(capitulo.idCapitulo)}
          >
            {capitulo.titulo}
          </MenuItem>
        ))}
      </Menu>
    </>
  );
}

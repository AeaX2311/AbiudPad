import { Button, Typography } from "@mui/material";
import ExpandMoreIcon from "@mui/icons-material/ExpandMore";
import CardMedia from "@mui/material/CardMedia";

export default function BotonCapitulos({ libro }) {
  return (
    <Button className="btnCapitulos" endIcon={<ExpandMoreIcon />}>
        <CardMedia
        component="img"
        image={"/resources/portadas/" + libro.portadaNombreImagen}
        alt={libro.nombre}
        sx={{ width: 28, height: 43 }}
      />
      <div style={{ paddingLeft: "10px", textAlign: "left" }}>
        <h2 className="titleButtonCapitulos">
            {libro.nombre}
        </h2>
        <h3 className="subtitleButtonCapitulos">
            by {libro.usuarioAutor.nombre}
        </h3>
      </div>
    </Button>
  );
}

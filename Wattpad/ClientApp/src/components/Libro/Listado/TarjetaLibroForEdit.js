import Box from "@mui/material/Box";
import Card from "@mui/material/Card";
import CardContent from "@mui/material/CardContent";
import CardMedia from "@mui/material/CardMedia";
import { Link as LinkR } from "react-router-dom";
import PropiedadesLibroStack from "./PropiedadesLibroStack";
import DescripcionLibro from "./DescripcionLibro";
import LinkAutor from "../../Autor/LinkAutor";
import DetalleLibroDialog from "../Detalle/DetalleLibroDialog";
import CategoriaVisorReducido from "../../Categoria/CategoriaVisorReducido";

export default function TarjetaLibroForEdit({ libro }) {
  return (
    <Card sx={{ display: "flex", height: 222 }}>
      <CardMedia
        component="img"
        sx={{ width: 151 }}
        image={"/resources/portadas/" + libro.portadaNombreImagen}
        alt={libro.nombre}
      />

      <Box
        sx={{
          display: "flex",
          flexDirection: "column",
          height: 200,
        }}
      >
        <CardContent sx={{ flex: "1 0 auto" }}>
            <DetalleLibroDialog libro={libro} />

          <PropiedadesLibroStack libro={libro} />



        </CardContent>
      </Box>
    </Card>
  );
}

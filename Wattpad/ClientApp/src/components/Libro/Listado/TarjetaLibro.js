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

export default function TarjetaLibro({ libro, multiplicador }) {
  return (
    <Card sx={{ display: "flex", height: 222 * multiplicador }}>
      <CardMedia
        component="img"
        sx={{ width: 151 * multiplicador }}
        image={"/resources/portadas/" + libro.portadaNombreImagen}
        alt={libro.nombre}
      />

      <Box
        sx={{
          display: "flex",
          flexDirection: "column",
          height: 200 * multiplicador,
        }}
      >
        <CardContent sx={{ flex: "1 0 auto" }}>
          {multiplicador === 1 ? (
            <DetalleLibroDialog libro={libro} />
          ) : (
            <LinkR
              to={"/DetalleLibro/" + libro.idLibro}
              underline="none"
              className="btnLinkEncabezado"
              onClick={()=>{console.log("click")}}
            >
              {libro.nombre}
            </LinkR>
          )}

          <LinkAutor libro={libro} />

          <PropiedadesLibroStack libro={libro} />

          <DescripcionLibro
            maxHeight={multiplicador === 1 ? 85 : 220}
            libro={libro}
          />

          <CategoriaVisorReducido categorias={libro.categorias} />
        </CardContent>
      </Box>
    </Card>
  );
}

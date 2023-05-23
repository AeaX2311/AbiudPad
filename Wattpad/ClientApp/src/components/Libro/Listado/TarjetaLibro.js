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
import { Skeleton } from "@mui/material";

export default function TarjetaLibro({ libro, multiplicador }) {
  return (
    <>
      {libro ? (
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
                  to={`/DetalleLibro/${libro.idLibro}`}
                  className="btnLinkEncabezado"
                >
                  {libro.nombre}
                </LinkR>
              )}

              <LinkAutor autor={libro.usuarioAutor} onClick={() => {}} />

              <PropiedadesLibroStack libro={libro} />

              <DescripcionLibro
                maxHeight={multiplicador === 1 ? 85 : 220}
                libro={libro}
              />

              <CategoriaVisorReducido categorias={libro.categorias} />
            </CardContent>
          </Box>
        </Card>
      ) : (
        <Skeleton height={222 * multiplicador} width={151 * multiplicador} />
      )}
    </>
  );
}

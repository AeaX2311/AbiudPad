import Box from "@mui/material/Box";
import Card from "@mui/material/Card";
import CardContent from "@mui/material/CardContent";
import CardMedia from "@mui/material/CardMedia";
import PropiedadesLibroStack from "./PropiedadesLibroStack";
import Button from "@mui/material/Button";

export default function TarjetaLibroForEdit({ libro }) {
  return (
    <Card className="tarjetaLibroEdit">
      <CardMedia
        component="img"
        sx={{ width: 80 }}
        image={"/resources/portadas/" + libro.portadaNombreImagen}
        alt={libro.nombre}
      />

      <div className="editTarjetaLibro">
        <Box>
          <CardContent sx={{ flex: "1 0 auto" }}>
            <h3>{libro.nombre}</h3>
            <PropiedadesLibroStack libro={libro} />
          </CardContent>
        </Box>
        <Button className="btnBanner" sx={{ height: 40 }}>
          Continuar escribiendo
        </Button>
      </div>
    </Card>
  );
}

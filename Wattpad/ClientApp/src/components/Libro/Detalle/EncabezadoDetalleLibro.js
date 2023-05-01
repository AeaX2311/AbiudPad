import Box from "@mui/material/Box";
import Card from "@mui/material/Card";
import CardContent from "@mui/material/CardContent";
import CardMedia from "@mui/material/CardMedia";
import PropiedadesLibroStack from "../Listado/PropiedadesLibroStack";
import BotonLeer from "../Leer/BotonLeer";

export default function EncabezadoDetalleLibro({ libro }) {
  return (
    <div
      style={{
        width: "98%",
        marginBottom: "40px",
        boxShadow: "0 8px 12px rgba(18,18,18,.16)",
        padding: "20px",
      }}
    >
      <center>
        <Card
          sx={{
            display: "flex",
            height: 287,
            width: 500,
            boxShadow: "none !important",
          }}
        >
          <CardMedia
            component="img"
            sx={{ width: 183 }}
            image={"/resources/portadas/" + libro.portadaNombreImagen}
            alt={libro.nombre}
          />

          <Box
            sx={{
              display: "flex",
              flexDirection: "column",
              width: "300px",
            }}
          >
            <CardContent sx={{ flex: "1 0 auto" }}>
              <h1 style={{ textAlign: "initial" }}>{libro.nombre}</h1>

              <PropiedadesLibroStack libro={libro} />
              <BotonLeer />
            </CardContent>
          </Box>
        </Card>
      </center>
    </div>
  );
}

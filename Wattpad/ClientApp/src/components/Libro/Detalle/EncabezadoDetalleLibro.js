import Box from "@mui/material/Box";
import Card from "@mui/material/Card";
import CardContent from "@mui/material/CardContent";
import CardMedia from "@mui/material/CardMedia";
import PropiedadesLibroStack from "../Listado/PropiedadesLibroStack";
import BotonLeer from "../Leer/BotonLeer";
import PaidOutlinedIcon from "@mui/icons-material/PaidOutlined";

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
            alignItems: "center",
            minHeight: 287,
            width: 500,
            boxShadow: "none !important",
          }}
        >
          <CardMedia
            component="img"
            sx={{ width: 183, height: 287 }}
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
              <div style={{ display: "flex", alignItems: "center" }}>
                {libro.esHistoriaPagada && (
                  <PaidOutlinedIcon
                    sx={{ fontSize: "2.7em", color: "#977516" }}
                  />
                )}
                <h1 style={{ textAlign: "initial" }}>{libro.nombre}</h1>
              </div>

              <PropiedadesLibroStack libro={libro} />
              <BotonLeer toCapitulo={`/LeerCapitulo/${libro.idLibro}/1`} />
            </CardContent>
          </Box>
        </Card>
      </center>
    </div>
  );
}

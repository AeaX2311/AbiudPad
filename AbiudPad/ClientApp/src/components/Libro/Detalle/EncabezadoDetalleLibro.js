import Box from "@mui/material/Box";
import Card from "@mui/material/Card";
import CardContent from "@mui/material/CardContent";
import CardMedia from "@mui/material/CardMedia";
import PropiedadesLibroStack from "../Listado/PropiedadesLibroStack";
import BotonLeer from "../Leer/BotonLeer";
import PaidOutlinedIcon from "@mui/icons-material/PaidOutlined";

export default function EncabezadoDetalleLibro({ libro }) {
  return (
    <div className="detalleLibroHeader"
    >
      <center>
        <Card
          className="detalleLibroHeaderContainer"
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
              <div className="detalleLibroTitleContainer">
                {libro.esHistoriaPagada && (
                  <PaidOutlinedIcon
                    sx={{ fontSize: "2.7em", color: "#977516" }}
                  />
                )}
                <h1 style={{ textAlign: "initial" }}>{libro.nombre}</h1>
              </div>

              <Box sx={{ display: { xs: "none", md: "flex" }, flexDirection: 'column', alignItems: 'center' }}>
                <PropiedadesLibroStack libro={libro} />
                <BotonLeer toCapitulo={`/LeerCapitulo/${libro.idLibro}/1`} />
              </Box>
            </CardContent>
          </Box>
        </Card>
      </center>
    </div>
  );
}

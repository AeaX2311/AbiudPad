import "../Libro.css";
import ListItemButton from "@mui/material/ListItemButton";
import Container from "@mui/material/Container";
import Typography from "@mui/material/Typography";
import { Link as LinkR } from "react-router-dom";

export default function ListadoCapitulos({ libro }) {
  const toRead = () => document.getElementById("toRead").click();
  return (
    <Container className="appContainer">
      <br />
      <div className="divInfo">
        <h2>Tabla de contenidos</h2>
        <h4 className="lblFecha">Actualizado</h4>
        <h4 className="lblFecha" style={{ fontWeight: "700", paddingLeft: 3 }}>
          Abril 2023
        </h4>
      </div>
      {libro.capitulos.map((capitulo, it) => (
        <ListItemButton
          key={it}
          sx={{ py: 0, minHeight: 32, color: "rgba(255,255,255,.8)" }}
        >
          <LinkR
            to={`/LeerCapitulo/${libro.idLibro}/${capitulo.idCapitulo}`}
            style={{ width: "100%", textDecoration: "none" }}
            id="toRead"
          >
            <Typography align="left" width="100%">
              {capitulo.titulo}
            </Typography>
          </LinkR>
        </ListItemButton>
      ))}
    </Container>
  );
}

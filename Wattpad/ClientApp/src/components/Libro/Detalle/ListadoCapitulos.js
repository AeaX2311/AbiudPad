import "../Libro.css";
import ListItemButton from "@mui/material/ListItemButton";
import Container from "@mui/material/Container";
import Link from "@mui/material/Link";

export default function ListadoCapitulos({ capitulos }) {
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
      {capitulos.map((item, it) => (
        <ListItemButton
          key={it}
          sx={{ py: 0, minHeight: 32, color: "rgba(255,255,255,.8)" }}
        >
          <Link underline="none" variant="body1" className="linkCapitulo">
            {item}
          </Link>
        </ListItemButton>
      ))}
    </Container>
  );
}

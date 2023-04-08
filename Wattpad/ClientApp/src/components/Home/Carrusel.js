import Carousel from "react-material-ui-carousel";
import { Paper } from "@mui/material";
import "./Home.css";

const items = [
  {
    titulo: "El deseo y el peligro se unen 🔥",
    subTitulo: "Aunque enamorarse de un criminal no estaba en sus planes.",
    imagenUrl: "/resources/Banner-SinLimites.jpg",
  },
  {
    titulo: "Retorcido, indecente y perverso...",
    subTitulo: "",
    imagenUrl: "/resources/Banner-Perverso.png",
  },
  {
    titulo: "El amor y el pasado se juntan.",
    subTitulo: "Becca elegirá entre ser una reina o escuchar a su corazón.",
    imagenUrl: "/resources/Banner-Principe.png",
  },
  {
    titulo: "Jack Ross no cree en el amor",
    subTitulo: "Aunque desde que Jenna ha entrado en su vida, no es el mismo.",
    imagenUrl: "/resources/Banner-TresMeses.jpg",
  },
];

export default function Carrusel() {
  return (
    <Carousel>
      {items.map((item, index) => (
        <Item key={index} item={item} />
      ))}
    </Carousel>
  );
}

function Item(props) {
  return (
    <Paper className="containerCarrusel">
      <center>
        <div className="containerDescripcion">
          <h2 className="txtHeaderC">{props.item.titulo}</h2>
          <p className="txtDescripcion">{props.item.subTitulo}</p>
        </div>
        <img
          src={props.item.imagenUrl}
          alt={props.item.titulo}
          className="imagenCarrusel"
          loading="lazy"
        />
      </center>
    </Paper>
  );
}

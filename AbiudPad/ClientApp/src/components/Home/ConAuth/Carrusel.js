import Carousel from "react-material-ui-carousel";
import { Paper } from "@mui/material";

const items = [
  {
    titulo: "Un mapa que cambia cada noche 🗺️",
    subTitulo: "Tomás tiene siete días para llegar a la isla que nadie ha pisado.",
    imagenUrl: "/resources/Banner-Cartografo.svg",
  },
  {
    titulo: "Misterio, faros y una llave oxidada...",
    subTitulo: "",
    imagenUrl: "/resources/Banner-Faro.svg",
  },
  {
    titulo: "Las estrellas también se mudan.",
    subTitulo: "Ari guarda una constelación en el bolsillo y alguien quiere recuperarla.",
    imagenUrl: "/resources/Banner-Constelacion.svg",
  },
  {
    titulo: "Dos espías y un solo café",
    subTitulo: "Lo difícil no es la misión, sino fingir que no se soportan.",
    imagenUrl: "/resources/Banner-Cafe.svg",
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

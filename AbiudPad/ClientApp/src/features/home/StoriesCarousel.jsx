import Carousel from "react-material-ui-carousel";
import { Paper } from "@mui/material";

const items = [
  {
    title: "Un mapa que cambia cada noche 🗺️",
    subtitle:
      "Tomás tiene siete días para llegar a la isla que nadie ha pisado.",
    imageUrl: "/resources/Banner-Cartografo.svg",
  },
  {
    title: "Misterio, faros y una llave oxidada...",
    subtitle: "",
    imageUrl: "/resources/Banner-Faro.svg",
  },
  {
    title: "Las estrellas también se mudan.",
    subtitle:
      "Ari guarda una constelación en el bolsillo y alguien quiere recuperarla.",
    imageUrl: "/resources/Banner-Constelacion.svg",
  },
  {
    title: "Dos espías y un solo café",
    subtitle: "Lo difícil no es la misión, sino fingir que no se soportan.",
    imageUrl: "/resources/Banner-Cafe.svg",
  },
];

export default function StoriesCarousel() {
  return (
    <Carousel>
      {items.map((item) => (
        <Paper key={item.imageUrl} className="carouselItem">
          <div className="centered">
            <div className="carouselCaption">
              <h2 className="carouselTitle">{item.title}</h2>
              <p className="carouselSubtitle">{item.subtitle}</p>
            </div>
            <img
              src={item.imageUrl}
              alt={item.title}
              className="carouselImage"
              loading="lazy"
            />
          </div>
        </Paper>
      ))}
    </Carousel>
  );
}

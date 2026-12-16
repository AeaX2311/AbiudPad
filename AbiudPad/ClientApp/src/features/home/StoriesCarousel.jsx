import { useRef, useState } from "react";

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

// CSS scroll-snap carousel: swipe or scroll the track, or pick a slide with the dots. No autoplay (it would need a pause control).
export default function StoriesCarousel() {
  const trackRef = useRef(null);
  const [active, setActive] = useState(0);

  function show(index) {
    const track = trackRef.current;
    track.scrollTo({ left: index * track.clientWidth, behavior: "smooth" });
  }

  return (
    <section aria-roledescription="carrusel" aria-label="Historias destacadas">
      <div
        className="carouselTrack"
        ref={trackRef}
        onScroll={(e) =>
          setActive(
            Math.round(
              e.currentTarget.scrollLeft / e.currentTarget.clientWidth,
            ),
          )
        }
      >
        {items.map((item, i) => (
          <div
            key={item.imageUrl}
            className="carouselItem"
            role="group"
            aria-roledescription="diapositiva"
            aria-label={`${i + 1} de ${items.length}`}
          >
            <div className="centered">
              <div className="carouselCaption">
                <h2 className="carouselTitle">{item.title}</h2>
                <p className="carouselSubtitle">{item.subtitle}</p>
              </div>
              <img
                src={item.imageUrl}
                alt={item.title}
                className="carouselImage"
                width="3000"
                height="857"
                loading="lazy"
                decoding="async"
              />
            </div>
          </div>
        ))}
      </div>
      <div className="carouselDots">
        {items.map((item, i) => (
          <button
            key={item.imageUrl}
            type="button"
            className="carouselDot"
            aria-label={`Ver diapositiva ${i + 1}`}
            aria-current={i === active}
            onClick={() => show(i)}
          />
        ))}
      </div>
    </section>
  );
}

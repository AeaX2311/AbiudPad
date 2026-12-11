import React, { useState, useEffect } from "react";
import Progressbar from "./Progressbar";
import BotonCapitulos from "../../Libro/Leer/BotonCapitulos";
import VotarLibro from "../../Libro/Agregar/VotarLibro";
import AgregarALista from "../../Libro/Agregar/AgregarALista";

export default function Funbar({ libro, selectedIdCapitulo }) {
  const [progress, setProgress] = useState(0.5);

  useEffect(() => {
    const onScroll = () => {
      const winScroll =
        document.body.scrollTop || document.documentElement.scrollTop;
      const height =
        document.documentElement.scrollHeight -
        document.documentElement.clientHeight;
      let scrolled = Math.round(((winScroll / height) * 100) / 10) * 10;
      if (scrolled < 10) scrolled = 0.5;
      setProgress(scrolled);
    };

    window.addEventListener("scroll", onScroll);

    return () => window.removeEventListener("scroll", onScroll);
  }, []);

  return (
    <div className="funbar">
      <div className="funbarButtons">
        <BotonCapitulos libro={libro} selectedIdCapitulo={selectedIdCapitulo} />
        <div>
          <AgregarALista />
          <VotarLibro />
        </div>
      </div>
      <div className="progressBarContainer">
        <Progressbar progress={progress} />
      </div>
    </div>
  );
}

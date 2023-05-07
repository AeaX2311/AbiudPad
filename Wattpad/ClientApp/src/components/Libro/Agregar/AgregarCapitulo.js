import { useParams } from "react-router-dom";
import Capitulobar from "../../Navbar/Funcional/Capitulobar";

export default function AgregarCapitulo() {
  const { idLibro } = useParams();

  return (
    <>
      <Capitulobar idLibro={idLibro} />
      <h1>Escribir parte, </h1>
    </>
  );
}

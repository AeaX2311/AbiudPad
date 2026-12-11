import { IconButton } from "@mui/material";
import ChatBubbleIcon from "@mui/icons-material/ChatBubble";

export default function ContenidoPorLineas({ contenido }) {
  const parrafos = contenido.split("\n");

  return (
    <>
      {parrafos.map((parrafo, index) => (
        <div key={index} className="renglonContenido">
          <p className="renglonContenidoP">{parrafo}</p>
          <IconButton className="renglonContenidoB">
            <ChatBubbleIcon />
          </IconButton>
        </div>
      ))}
    </>
  );
}

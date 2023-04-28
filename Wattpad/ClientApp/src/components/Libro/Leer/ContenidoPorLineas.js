import { IconButton } from "@mui/material";
import ChatBubbleIcon from "@mui/icons-material/ChatBubble";

export default function ContenidoPorLineas({ contenido }) {
  const parrafos = contenido.split("\n");

  return (
    <>
      {parrafos.map((parrafo, index) => (
        <div className="renglonContenido">
          <p key={index} className="renglonContenidoP">
            {parrafo}
          </p>
          <IconButton className="renglonContenidoB">
            <ChatBubbleIcon />
          </IconButton>
        </div>
      ))}
    </>
  );
}

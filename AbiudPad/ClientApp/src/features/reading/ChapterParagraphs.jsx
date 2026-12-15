import { IconButton } from "@mui/material";
import ChatBubbleIcon from "@mui/icons-material/ChatBubble";
import { useNotAvailable } from "../../components/DemoNotice/DemoNotice";

/** One row per paragraph, each with its comment button (not part of the demo). */
export default function ChapterParagraphs({ content }) {
  const notAvailable = useNotAvailable();
  return content.split("\n").map((paragraph, index) => (
    <div key={index} className="paragraphRow">
      <p className="paragraphText">{paragraph}</p>
      <IconButton
        className="paragraphCommentButton"
        aria-label={`Comentar el párrafo ${index + 1}`}
        onClick={notAvailable}
      >
        <ChatBubbleIcon />
      </IconButton>
    </div>
  ));
}

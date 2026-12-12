import { IconButton } from "@mui/material";
import ChatBubbleIcon from "@mui/icons-material/ChatBubble";

/** One row per paragraph, each with its (not yet functional) comment button. */
export default function ChapterParagraphs({ content }) {
  return content.split("\n").map((paragraph, index) => (
    <div key={index} className="paragraphRow">
      <p className="paragraphText">{paragraph}</p>
      <IconButton className="paragraphCommentButton" aria-label="Comentar">
        <ChatBubbleIcon />
      </IconButton>
    </div>
  ));
}

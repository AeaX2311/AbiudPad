import { Link } from "react-router-dom";
import Button from "@mui/material/Button";
import ButtonGroup from "@mui/material/ButtonGroup";
import AddIcon from "@mui/icons-material/Add";
import AutoStoriesIcon from "@mui/icons-material/AutoStories";
import { IconButton } from "@mui/material";

/** "Comenzar a leer": opens the first chapter (disabled while the book has none). */
export default function ReadButton({ book }) {
  const firstChapter = book.chapters[0];

  return (
    <ButtonGroup variant="contained" sx={{ boxShadow: "none" }}>
      <Button
        startIcon={<AutoStoriesIcon />}
        className="readButton"
        {...(firstChapter
          ? { component: Link, to: `/read/${book.id}/${firstChapter.id}` }
          : { disabled: true })}
      >
        Comenzar a leer
      </Button>

      <IconButton
        aria-label="Agregar a una lista de lectura"
        className="readButtonAdd"
      >
        <AddIcon />
      </IconButton>
    </ButtonGroup>
  );
}

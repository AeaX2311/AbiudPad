import { useState } from "react";
import { Link } from "react-router-dom";
import { Button, Divider } from "@mui/material";
import AddIcon from "@mui/icons-material/Add";
import DeleteIcon from "@mui/icons-material/Delete";
import IconButton from "@mui/material/IconButton";
import { bookService } from "../../services";
import Alert from "../../components/Alert";
import { EmptyState } from "../../components/PageState";

/** The book's chapters, with links to edit them and delete buttons; `onChange` reloads the book. */
export default function ChaptersTab({ book, onChange }) {
  const [deletingId, setDeletingId] = useState(null);
  const [error, setError] = useState(null);

  async function deleteChapter(chapter) {
    setDeletingId(chapter.id);
    setError(null);
    try {
      await bookService.removeChapter(book.id, chapter.id);
      onChange();
    } catch {
      setError("No se pudo eliminar el capítulo. Inténtalo de nuevo.");
    }
    setDeletingId(null);
  }

  return (
    <div>
      <Button
        startIcon={<AddIcon />}
        className="accentButton"
        component={Link}
        to={`/write/${book.id}/chapters/new`}
      >
        Nuevo capitulo
      </Button>
      <Divider sx={{ pt: 1, pb: 1 }} />
      {book.chapters.length > 0 ? (
        book.chapters.map((chapter) => (
          <div key={chapter.id}>
            <div
              style={{
                display: "flex",
                justifyContent: "space-between",
                alignItems: "center",
              }}
            >
              <Link to={`/write/${book.id}/chapters/${chapter.id}`}>
                {chapter.title}
              </Link>
              <IconButton
                aria-label={`Eliminar ${chapter.title}`}
                disabled={deletingId !== null}
                onClick={() => deleteChapter(chapter)}
              >
                <DeleteIcon />
              </IconButton>
            </div>
            <Divider sx={{ pt: 1, pb: 1 }} />
          </div>
        ))
      ) : (
        <EmptyState>No hay capitulos por el momento.</EmptyState>
      )}
      <Alert message={error} />
    </div>
  );
}

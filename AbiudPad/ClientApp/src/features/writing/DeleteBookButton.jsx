import { useState } from "react";
import { useNavigate } from "react-router-dom";
import Button from "@mui/material/Button";
import DeleteIcon from "@mui/icons-material/Delete";
import { bookService } from "../../services";
import Alert from "../../components/Alert";
import ConfirmDialog from "../../components/ConfirmDialog";

/** Deletes the book (with its chapters and cover) after a confirmation. */
export default function DeleteBookButton({ book }) {
  const navigate = useNavigate();
  const [open, setOpen] = useState(false);
  const [pending, setPending] = useState(false);
  const [error, setError] = useState(null);

  async function handleConfirm() {
    setPending(true);
    setError(null);
    try {
      await bookService.remove(book.id);
      navigate("/my-stories");
    } catch {
      setError("No se pudo eliminar la historia. Inténtalo de nuevo.");
      setPending(false);
      setOpen(false);
    }
  }

  return (
    <>
      <Button
        color="error"
        startIcon={<DeleteIcon />}
        onClick={() => setOpen(true)}
      >
        Eliminar historia
      </Button>
      <ConfirmDialog
        open={open}
        title="Eliminar historia"
        message={`¿Seguro que quieres eliminar "${book.title}"? También se eliminarán sus capítulos y su portada. Esta acción no se puede deshacer.`}
        confirmLabel="Eliminar"
        pending={pending}
        onConfirm={handleConfirm}
        onClose={() => setOpen(false)}
      />
      <Alert message={error} />
    </>
  );
}

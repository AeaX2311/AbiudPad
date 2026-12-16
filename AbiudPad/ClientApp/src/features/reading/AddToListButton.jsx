import { useState } from "react";
import AddIcon from "@mui/icons-material/Add";
import CheckIcon from "@mui/icons-material/Check";
import { IconButton } from "@mui/material";
import { errorMessage, libraryService } from "../../services";
import { useAsync } from "../../hooks/useAsync";
import Alert from "../../components/Alert";

/** "+" that adds the book to the reading list (a check removes it); next to "Comenzar a leer" and on the reading bar. */
export default function AddToListButton({
  bookId,
  className = "addToListButton",
}) {
  const library = useAsync(libraryService.get);
  const [toggled, setToggled] = useState(null);
  const [notice, setNotice] = useState(null);
  const inList =
    toggled ??
    library.data?.readingList.some((book) => book.id === Number(bookId)) ??
    false;

  const toggle = async () => {
    try {
      await (inList
        ? libraryService.removeFromReadingList(bookId)
        : libraryService.addToReadingList(bookId));
      setToggled(!inList);
      setNotice({
        id: Date.now(),
        severity: "success",
        text: inList
          ? "Se quitó de tu lista de lectura."
          : "Se agregó a tu lista de lectura.",
      });
    } catch (error) {
      setNotice({
        id: Date.now(),
        severity: "error",
        text: errorMessage(error, "No se pudo actualizar tu lista de lectura."),
      });
    }
  };

  return (
    <>
      <IconButton
        className={className}
        aria-label={
          inList
            ? "Quitar de tu lista de lectura"
            : "Agregar a tu lista de lectura"
        }
        onClick={toggle}
      >
        {inList ? <CheckIcon /> : <AddIcon />}
      </IconButton>
      {/* key: the same message twice still opens the snackbar again. */}
      {notice && (
        <Alert
          key={notice.id}
          message={notice.text}
          severity={notice.severity}
        />
      )}
    </>
  );
}

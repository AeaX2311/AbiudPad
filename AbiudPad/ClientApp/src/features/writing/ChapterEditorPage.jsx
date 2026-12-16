import { useCallback, useState } from "react";
import { useLocation, useNavigate, useParams } from "react-router-dom";
import { Button, Container, Divider } from "@mui/material";
import TextField from "@mui/material/TextField";
import TextareaAutosize from "@mui/material/TextareaAutosize";
import SaveIcon from "@mui/icons-material/Save";
import { bookService, errorMessage } from "../../services";
import { useAsync } from "../../hooks/useAsync";
import { useBook } from "../../hooks/useBooks";
import { useAuth } from "../auth/AuthContext";
import Alert from "../../components/Alert";
import { ErrorState, PageSkeleton } from "../../components/PageState";

const newChapter = { title: "", content: "" };

/** Writes a new chapter (/write/:bookId/chapters/new) or edits one (/write/:bookId/chapters/:chapterId). */
export default function ChapterEditorPage() {
  const { bookId, chapterId } = useParams();
  const isNew = chapterId === "new";
  const { user } = useAuth();
  const book = useBook(bookId);
  const loadChapter = useCallback(
    () =>
      isNew
        ? Promise.resolve(newChapter)
        : bookService.getChapter(bookId, chapterId),
    [isNew, bookId, chapterId],
  );
  const chapter = useAsync(loadChapter);
  // An error from the page that sent us here (creating a book whose cover failed).
  const { state } = useLocation();

  const error = book.error ?? chapter.error;
  let content;
  if (error) content = <ErrorState message="No se pudo cargar el capítulo." />;
  else if (!book.data || !chapter.data) content = <PageSkeleton />;
  // UX only: the API rejects changes to someone else's book.
  else if (book.data.author.id !== user.id)
    content = (
      <ErrorState message="No tienes permisos para editar este libro." />
    );
  else
    content = (
      <ChapterForm
        key={chapterId}
        bookId={book.data.id}
        chapterId={isNew ? null : chapter.data.id}
        initial={chapter.data}
      />
    );

  return (
    <>
      <div style={{ background: "#CCCCCC", paddingTop: "108px" }} />
      <Container maxWidth="sm">{content}</Container>
      <Alert message={state?.error} />
    </>
  );
}

function ChapterForm({ bookId, chapterId, initial }) {
  const navigate = useNavigate();
  const [values, setValues] = useState({
    title: initial.title,
    content: initial.content,
  });
  const [titleError, setTitleError] = useState(null);
  const [error, setError] = useState(null);
  const [pending, setPending] = useState(false);

  const handleChange = (e) =>
    setValues({ ...values, [e.target.name]: e.target.value });

  async function handleSubmit(e) {
    e.preventDefault();
    const input = { title: values.title.trim(), content: values.content };
    const found = input.title
      ? null
      : "El titulo del capitulo no puede estar vacio";
    setTitleError(found);
    if (found) return;

    setPending(true);
    setError(null);
    try {
      if (chapterId === null) await bookService.createChapter(bookId, input);
      else await bookService.updateChapter(bookId, chapterId, input);
      navigate(`/write/${bookId}`);
    } catch (err) {
      setError(
        errorMessage(
          err,
          "No se pudo guardar el capítulo. Inténtalo de nuevo.",
        ),
      );
      setPending(false);
    }
  }

  return (
    <form onSubmit={handleSubmit} noValidate>
      <TextField
        fullWidth
        name="title"
        className="titleInput"
        placeholder="Titulo.."
        inputProps={{ maxLength: 50, "aria-label": "Título del capítulo" }}
        value={values.title}
        onChange={handleChange}
        error={Boolean(titleError)}
        helperText={titleError}
      />
      <Divider />
      <TextareaAutosize
        name="content"
        aria-label="Contenido del capítulo"
        placeholder="Contenido.."
        minRows={2}
        value={values.content}
        onChange={handleChange}
        className="chapterTextarea"
      />
      <Button
        type="submit"
        disabled={pending}
        className="accentButton"
        startIcon={<SaveIcon />}
        sx={{ mt: 5, mb: 5, width: "100%" }}
      >
        Guardar cambios
      </Button>
      <Alert message={error} />
    </form>
  );
}

import { useState } from "react";
import { useNavigate } from "react-router-dom";
import Grid from "@mui/material/Grid";
import { bookService, errorMessage } from "../../services";
import { useBooks } from "../../hooks/useBooks";
import Alert from "../../components/Alert";
import BookForm, { emptyBook, validateBook } from "./BookForm";
import CoverUpload from "./CoverUpload";

const COVER_TYPES = ["image/jpeg", "image/png", "image/webp"];
const COVER_MAX_BYTES = 2 * 1024 * 1024;

export default function CreateBookPage() {
  const navigate = useNavigate();
  const { data: books } = useBooks();
  const [values, setValues] = useState(emptyBook);
  const [cover, setCover] = useState(null);
  const [errors, setErrors] = useState({});
  const [error, setError] = useState(null);
  const [pending, setPending] = useState(false);

  function validate() {
    const found = validateBook(values);
    // shortcut: titles are unique only by this client-side check; the API accepts duplicates.
    if (
      !found.title &&
      books?.some((book) => book.title === values.title.trim())
    )
      found.title = "Ya existe un libro con el mismo titulo.";
    if (!cover) found.cover = "El libro debe contener una portada.";
    else if (
      typeof cover !== "string" && // a preset URL needs no check
      (!COVER_TYPES.includes(cover.type) || cover.size > COVER_MAX_BYTES)
    )
      found.cover = "La portada debe ser JPG, PNG o WebP de hasta 2 MB.";
    return found;
  }

  async function handleSubmit(e) {
    e.preventDefault();
    const found = validate();
    setErrors(found);
    if (Object.keys(found).length > 0) return;

    setPending(true);
    setError(null);
    let book;
    try {
      book = await bookService.create({
        ...values,
        title: values.title.trim(),
      });
    } catch (err) {
      setError(
        errorMessage(err, "No se pudo crear el libro. Inténtalo de nuevo."),
      );
      setPending(false);
      return;
    }
    // The book exists already: continue to it even if the cover fails, and say so there.
    const coverError = await bookService.uploadCover(book.id, cover).then(
      () => null,
      (err) =>
        errorMessage(
          err,
          "El libro se creó, pero no se pudo guardar la portada.",
        ),
    );
    navigate(`/write/${book.id}/chapters/new`, {
      state: { error: coverError },
    });
  }

  return (
    <div>
      <Grid container spacing={1} columns={{ xs: 1, sm: 3, md: 3 }}>
        <Grid item xs={1} sm={1} md={1}>
          <div className="centered">
            <CoverUpload
              onChange={setCover}
              error={errors.cover}
              presets={bookService.coverPresets}
            />
          </div>
        </Grid>
        <Grid item xs={1} sm={2} md={2}>
          <BookForm
            heading="Crear nuevo libro"
            submitLabel="Crear libro"
            values={values}
            errors={errors}
            pending={pending}
            onChange={(field, value) =>
              setValues({ ...values, [field]: value })
            }
            onSubmit={handleSubmit}
          />
        </Grid>
      </Grid>

      <Alert message={error} />
    </div>
  );
}

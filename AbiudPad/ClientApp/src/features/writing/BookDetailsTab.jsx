import { useState } from "react";
import { useNavigate } from "react-router-dom";
import { bookService, errorMessage } from "../../services";
import { useCategories } from "../books/CategoriesContext";
import Alert from "../../components/Alert";
import BookForm, { validateBook } from "./BookForm";
import DeleteBookButton from "./DeleteBookButton";

export default function BookDetailsTab({ book }) {
  const navigate = useNavigate();
  const { categories } = useCategories();
  const [values, setValues] = useState(() => ({
    title: book.title,
    description: book.description,
    isPaid: book.isPaid,
    // Only the categories a writer can pick; the API keeps the internal ones.
    categoryIds: book.categories
      .map((category) => category.id)
      .filter((id) => categories.some((category) => category.id === id)),
  }));
  const [errors, setErrors] = useState({});
  const [error, setError] = useState(null);
  const [pending, setPending] = useState(false);

  async function handleSubmit(e) {
    e.preventDefault();
    const found = validateBook(values);
    setErrors(found);
    if (Object.keys(found).length > 0) return;

    setPending(true);
    setError(null);
    try {
      await bookService.update(book.id, {
        ...values,
        title: values.title.trim(),
      });
      navigate("/");
    } catch (err) {
      setError(
        errorMessage(
          err,
          "No se pudo actualizar el libro. Inténtalo de nuevo.",
        ),
      );
      setPending(false);
    }
  }

  return (
    <>
      <BookForm
        heading="Editar libro"
        submitLabel="Guardar cambios"
        values={values}
        errors={errors}
        pending={pending}
        onChange={(field, value) => setValues({ ...values, [field]: value })}
        onSubmit={handleSubmit}
      >
        <DeleteBookButton book={book} />
      </BookForm>
      <Alert message={error} />
    </>
  );
}

import Button from "@mui/material/Button";
import TextField from "@mui/material/TextField";
import Typography from "@mui/material/Typography";
import TextareaAutosize from "@mui/material/TextareaAutosize";
import FormGroup from "@mui/material/FormGroup";
import FormControlLabel from "@mui/material/FormControlLabel";
import Checkbox from "@mui/material/Checkbox";
import CategorySelect from "../books/CategorySelect";

export const emptyBook = {
  title: "",
  description: "",
  isPaid: false,
  categoryIds: [],
};

/** Field errors of a book form (lengths are capped by maxLength on the inputs). */
export function validateBook(values) {
  const errors = {};
  if (!values.title.trim())
    errors.title = "El nombre del libro no puede estar vacio";
  if (!values.description.trim())
    errors.description = "La descripcion del libro no puede estar vacia";
  if (values.categoryIds.length < 3)
    errors.categoryIds = "El libro debe tener al menos 3 categorias";
  return errors;
}

/** Title, description, categories and the paid flag of a book; the page owns the state. */
export default function BookForm({
  heading,
  submitLabel,
  values,
  errors,
  pending,
  onChange,
  onSubmit,
  children,
}) {
  return (
    <form onSubmit={onSubmit} noValidate>
      <Typography variant="h2" component="h2">
        {heading}
      </Typography>

      <label className="formLabel" htmlFor="book-title">
        Nombre libro
      </label>
      <TextField
        id="book-title"
        name="title"
        fullWidth
        value={values.title}
        onChange={(e) => onChange("title", e.target.value)}
        placeholder="Sin titulo"
        size="small"
        inputProps={{ maxLength: 100 }}
        error={Boolean(errors.title)}
        helperText={errors.title}
      />

      <label className="formLabel" htmlFor="book-description">
        Descripción
      </label>
      <TextareaAutosize
        id="book-description"
        name="description"
        minRows={5}
        maxLength={500}
        style={{ width: "100%" }}
        placeholder="Sin descripcion"
        value={values.description}
        onChange={(e) => onChange("description", e.target.value)}
      />
      {errors.description && <p className="fieldError">{errors.description}</p>}

      <label
        className="formLabel"
        id="book-categories-label"
        htmlFor="book-categories"
      >
        Categorías
      </label>
      <CategorySelect
        id="book-categories"
        labelId="book-categories-label"
        value={values.categoryIds}
        onChange={(ids) => onChange("categoryIds", ids)}
        error={Boolean(errors.categoryIds)}
      />
      {errors.categoryIds && <p className="fieldError">{errors.categoryIds}</p>}

      <FormGroup>
        <FormControlLabel
          control={
            <Checkbox
              name="isPaid"
              checked={values.isPaid}
              onChange={(e) => onChange("isPaid", e.target.checked)}
            />
          }
          label={
            <Typography sx={{ fontSize: 12 }} color="textSecondary">
              Es una historia de paga
            </Typography>
          }
        />
      </FormGroup>

      <Button type="submit" disabled={pending}>
        {submitLabel}
      </Button>
      {children}
    </form>
  );
}

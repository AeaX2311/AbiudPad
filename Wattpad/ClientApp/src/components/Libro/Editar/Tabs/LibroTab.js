import { useState, useContext, useEffect } from "react";
import Button from "@mui/material/Button";
import TextField from "@mui/material/TextField";
import Typography from "@mui/material/Typography";
import TextareaAutosize from "@mui/base/TextareaAutosize";
import Item from "@mui/material/Grid";
import CategoriasMultipleSelect from "../../../Categoria/MultipleSelect";
import { WLibroContext } from "../../../../context/WLibroContext";
import ErrorAlert from "../../../Alertas/ErrorAlert";
import { Skeleton } from "@mui/material";

export default function LibroTab({ libroOriginal }) {
  const { updateLibro } = useContext(WLibroContext);

  const [libroForSave, setLibroForSave] = useState(null);
  const [libro, setLibro] = useState(libroOriginal);
  const [error, setError] = useState(null);

  function handleChangeLibro(e) {
    setLibro({
      ...libro,
      [e.target.name]: e.target.value,
    });
  }

  function onChangeCategorias(newCategorias) {
    if (newCategorias.length < 1) return;

    setLibro({
      ...libro,
      categorias: newCategorias,
    });
  }

  async function validarDatosLibro() {
    if (libro.nombre === "")
      throw new Error("El nombre del libro no puede estar vacio");
    if (libro.descripcion === "")
      throw new Error("La descripcion del libro no puede estar vacia");
    if (libro.categorias.length < 3)
      throw new Error("El libro debe tener al menos 3 categorias");
  }

  async function guardarLibro() {
    try {
      await updateLibro(libroForSave);
    } catch (error) {
      throw new Error("No se pudo actualizar el libro: " + error.message);
    }
  }

  ////Guardara el libro
  useEffect(() => {
    if (libroForSave === null) return;

    const guardarTodo = async () => {
      try {
        await guardarLibro();
      } catch (error) {
        setError(error.message);
      }
    };

    guardarTodo();
  }, [libroForSave]);

  async function handleSubmitForm(e) {
    e.preventDefault();

    try {
      await validarDatosLibro();

      //De aqui te mueves al useEffect
      setLibroForSave({
        ...libro,
      });
    } catch (error) {
      setError(error.message);
    }
  }

  return (
    <>
      {libro ? (
        <Item>
          <Typography variant="h2" component="h2">
            Editar libro
          </Typography>

          <h3 className="h3Form">Nombre libro</h3>
          <TextField
            name="nombre"
            type="text"
            fullWidth
            value={libro.nombre}
            onChange={(e) => handleChangeLibro(e)}
            placeholder="Sin titulo"
            size="small"
          />

          <h3 className="h3Form">Descripción</h3>
          <TextareaAutosize
            name="descripcion"
            minRows={5}
            type="text"
            style={{ width: "100%" }}
            placeholder="Sin descripcion"
            value={libro.descripcion}
            onChange={(e) => handleChangeLibro(e)}
            size="small"
          />

          <h3 className="h3Form">Categorías</h3>
          <CategoriasMultipleSelect
            categoriasSelecteds={libro.categorias}
            onChangeCategorias={onChangeCategorias}
          />

          <Button onClick={handleSubmitForm} type="button">
            Guardar cambios
          </Button>
          <ErrorAlert message={error} />
        </Item>
      ) : (
        <Skeleton width={100} />
      )}
    </>
  );
}

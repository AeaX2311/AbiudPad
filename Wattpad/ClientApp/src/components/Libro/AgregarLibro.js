import { useState, useRef } from "react";
import Button from "@mui/material/Button";
import TextField from "@mui/material/TextField";
import Typography from "@mui/material/Typography";
import TextareaAutosize from "@mui/base/TextareaAutosize";
import Grid from "@mui/material/Grid";
import Item from "@mui/material/Grid";
import "./Libro.css";
import "../Usuario/Usuario.css";
import ImageUpload from "../Image/ImageUpload";
import CategoriasMultipleSelect from "../Categoria/MultipleSelect";

const modeloLibro = {
  nombre: "",
  descripcion: "",
  contenido: "",
  horasLecturaEstimadas: "",
  vistas: 0,
  estrellas: 0,
};

function AgregarLibro() {
  const [libro, setLibro] = useState(modeloLibro);
  const refImagenPortada = useRef();

  function handleChangeLibro(e) {
    setLibro({
      ...libro,
      [e.target.name]: e.target.value,
    });
  }

  async function guardarArchivo() {
    const formData = new FormData();
    const file = refImagenPortada.current.value;

    console.log(refImagenPortada)
    console.log(refImagenPortada.current)
    console.log(refImagenPortada.current.files[0])
    console.log(file)
    console.log(libro.nombre)

    formData.append("image", file);
    formData.append("title", libro.nombre);

    try {
      const response = await fetch("api/WLibro/SubirImagen", {
        method: "POST",
        body: formData,
      });

      await response.json();
    } catch (error) {
      console.log(error);
    }
  }

  async function handleSubmitForm() {
    ///........
    //TODO
    // - setear como autor el usuario que crea
    // - realizar validaciones
    // - comprobar que el titulo no exista
    //........

    //Guardar imagen
    await guardarArchivo();
    //Guardar libro
    //Redireccionar a la pagina del libro
  }

  return (
    <div id="formAgregarLibro">
      <Grid container spacing={1} columns={{ xs: 1, sm: 3, md: 3 }}>
        <Grid item xs={1} sm={1} md={1}>
          <Item>
            <ImageUpload refImagenPortada={refImagenPortada} />
          </Item>
        </Grid>
        <Grid item xs={1} sm={2} md={2}>
          <Item>
            <Typography variant="h2" component="h2">
              Crear nuevo libro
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
            <CategoriasMultipleSelect />

            <h3 className="h3Form">Contenido</h3>
            <TextareaAutosize
              placeholder="Preludio o introduccion al libro.."
              minRows={40}
              style={{ width: "100%" }}
              value={libro.contenido}
              onChange={(e) => handleChangeLibro(e)}
              name="contenido"
            />

            <Button onClick={handleSubmitForm}>Crear libro</Button>
          </Item>
        </Grid>
      </Grid>
    </div>
  );
}

export default AgregarLibro;

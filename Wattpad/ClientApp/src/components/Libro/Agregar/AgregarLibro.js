import "../Libro.css";
import "../../Usuario/Usuario.css";
import { useState } from "react";
import Button from "@mui/material/Button";
import TextField from "@mui/material/TextField";
import Typography from "@mui/material/Typography";
import TextareaAutosize from "@mui/base/TextareaAutosize";
import Grid from "@mui/material/Grid";
import Item from "@mui/material/Grid";
import ImageUpload from "../../Image/ImageUpload";
import CategoriasMultipleSelect from "../../Categoria/MultipleSelect";

const modeloLibro = {
  nombre: "",
  descripcion: "",
  contenido: "",
  horasLecturaEstimadas: "",
  vistas: 0,
  estrellas: 0,
  portadaNombreImagen: "",
};

export default function AgregarLibro() {
  const [libro, setLibro] = useState(modeloLibro);
  const [file, setFile] = useState(null);

  function handleChangeLibro(e) {
    setLibro({
      ...libro,
      [e.target.name]: e.target.value,
    });
  }

  const onChangeFile = (newFile) => {
    setFile(newFile);
  };

  function validarDatosLibro() {
    if(libro.nombre === "")
        throw new Error("El nombre del libro no puede estar vacio");
    if(libro.descripcion === "")
        throw new Error("La descripcion del libro no puede estar vacia");
    if(libro.contenido === "")
        throw new Error("El contenido del libro no puede estar vacio");
    
  }

  function setearDatosPorDefecto() {
    setLibro({
      ...libro,
      horasLecturaEstimadas: 1,
      vistas: 0,
      estrellas: 0,
    });
  }

  async function guardarArchivo() {
    const formData = new FormData();
    formData.append("image", file);
    formData.append("title", libro.nombre);
    const nombreImagen = libro.nombre + "." + file.name.split(".").pop();

    setLibro({
      ...libro,
      portadaNombreImagen: nombreImagen,
    });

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

    //Guardar libro

    //Guardar imagen
    await guardarArchivo();
    //Redireccionar a la pagina del libro
  }

  return (
    <div id="formAgregarLibro">
      <Grid container spacing={1} columns={{ xs: 1, sm: 3, md: 3 }}>
        <Grid item xs={1} sm={1} md={1}>
          <Item>
            <ImageUpload onChangeFile={onChangeFile} />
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
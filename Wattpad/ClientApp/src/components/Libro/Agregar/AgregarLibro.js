import "../Libro.css";
import "../../Usuario/Usuario.css";
import { useState, useContext, useEffect } from "react";
import { useNavigate } from "react-router-dom";
import { WUsuarioContext } from "../../../context/WUsuarioContext";
import Button from "@mui/material/Button";
import TextField from "@mui/material/TextField";
import Typography from "@mui/material/Typography";
import TextareaAutosize from "@mui/base/TextareaAutosize";
import Grid from "@mui/material/Grid";
import Item from "@mui/material/Grid";
import ImageUpload from "../../Image/ImageUpload";
import CategoriasMultipleSelect from "../../Categoria/MultipleSelect";
import Alert from "../../Alertas/Alert";
import { WLibroContext } from "../../../context/WLibroContext";

const modeloLibro = {
  nombre: "",
  portadaNombreImagen: "",
  descripcion: "",
  contenido: "",
  vistas: 0,
  estrellas: 0,
  horasLecturaEstimadas: 0,
  categorias: [],
  idUsuarioAutor: 0,
};

export default function AgregarLibro() {
  const navigate = useNavigate();
  const { usuarioAutentificado } = useContext(WUsuarioContext);
  const { addLibro, addPortada, exists } = useContext(WLibroContext);
  const [libro, setLibro] = useState(modeloLibro);
  const [libroForSave, setLibroForSave] = useState(null);
  const [file, setFile] = useState(null);
  const [error, setError] = useState(null);

  function handleChangeLibro(e) {
    setLibro({
      ...libro,
      [e.target.name]: e.target.value,
    });
  }

  const onChangeFile = (newFile) => {
    setFile(newFile);
  };

  const onChangeCategorias = (newCategorias) => {
    setLibro({
      ...libro,
      categorias: newCategorias,
    });
  };

  async function validarDatosLibro() {
    if (libro.nombre === "")
      throw new Error("El nombre del libro no puede estar vacio");
    if (libro.descripcion === "")
      throw new Error("La descripcion del libro no puede estar vacia");
    if (libro.categorias.length < 3)
      throw new Error("El libro debe tener al menos 3 categorias");
    if (libro.contenido === "")
      throw new Error("El contenido del libro no puede estar vacio");
    if (file === null) throw new Error("El libro debe contener una portada.");

    const existeTitulo = await exists(libro.nombre);
    if (existeTitulo)
      throw new Error("Ya existe un libro con el mismo titulo.");
  }

  async function guardarLibro() {
    try {
      addLibro(libroForSave);
    } catch (error) {
      throw new Error("No se pudo crear el libro: " + error.message);
    }
  }

  async function guardarImagenPortada() {
    try {
      addPortada(file, libroForSave.nombre);
    } catch (error) {
      throw new Error("No se pudo guardar la imagen: " + error.message);
    }
  }

  ////Guardara el libro y la imagen de portada
  useEffect(() => {
    if (libroForSave === null) return;

    const guardarTodo = async () => {
      try {
        await guardarLibro();
        await guardarImagenPortada();
        //Redireccionar al perfil del usuario
        navigate("/Perfil");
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

      //Setear datos por defecto
      const idAutor = usuarioAutentificado.idUsuario;
      const nombreImagen = libro.nombre + "." + file.name.split(".").pop();

      //De aqui te mueves al useEffect
      setLibroForSave({
        ...libro,
        idUsuarioAutor: idAutor,
        horasLecturaEstimadas: 1,
        vistas: 0,
        estrellas: 0,
        portadaNombreImagen: nombreImagen,
      });
    } catch (error) {
      setError(error.message);
    }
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
            <CategoriasMultipleSelect onChangeCategorias={onChangeCategorias} />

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

      <Alert message={error} severity="error" />
    </div>
  );
}

import "../Libro.css";
import "../../Usuario/Usuario.css";
import { useState, useContext, useEffect } from "react";
import { useNavigate, useParams } from "react-router-dom";
import { WUsuarioContext } from "../../../context/WUsuarioContext";
import Button from "@mui/material/Button";
import TextField from "@mui/material/TextField";
import Typography from "@mui/material/Typography";
import TextareaAutosize from "@mui/base/TextareaAutosize";
import Grid from "@mui/material/Grid";
import Item from "@mui/material/Grid";
import ImageUpload from "../../Image/ImageUpload";
import CategoriasMultipleSelect from "../../Categoria/MultipleSelect";
import { WLibroContext } from "../../../context/WLibroContext";
import ErrorAlert from "../../Alertas/ErrorAlert";

const modeloLibro = {
  nombre: "",
  portadaNombreImagen: "",
  descripcion: "",
  vistas: 0,
  estrellas: 0,
  horasLecturaEstimadas: 0,
  categorias: [],
  idUsuarioAutor: 0,
};

export default function EditarLibro() {
  const { idLibro } = useParams();

  const navigate = useNavigate();
  const { usuarioAutentificado } = useContext(WUsuarioContext);
  const { updateLibro, addPortada, exists, findById } =
    useContext(WLibroContext);
  const [libro, setLibro] = useState(modeloLibro);
  const [libroForSave, setLibroForSave] = useState(null);
  const [file, setFile] = useState(null);
  const [error, setError] = useState(null);

  useEffect(() => {
    const getLibro = async () => {
      try {
        const libro = await findById(idLibro);

        if (!libro) throw new Error("No se encontro el libro.");
        if (libro.idUsuarioAutor !== usuarioAutentificado.idUsuario)
          throw new Error("No tienes permisos para editar este libro.");

        //Setear portada
        // const portada = await getPortada(libro.portadaNombreImagen);
        const ml = {
          nombre: libro.nombre,
          portadaNombreImagen: libro.portadaNombreImagen,
          descripcion: libro.descripcion,
          vistas: libro.vistas,
          estrellas: libro.estrellas,
          horasLecturaEstimadas: libro.horasLecturaEstimadas,
          categorias: libro.categorias.map((c) => c.nombre),
          idUsuarioAutor: libro.idUsuarioAutor,
        };

        setLibro(ml);
      } catch {}
    };
    getLibro();
  }, [idLibro]);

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
    if (file === null) throw new Error("El libro debe contener una portada.");
    if (exists(libro.nombre))
      throw new Error("Ya existe un libro con el mismo titulo.");
  }

  async function guardarLibro() {
    try {
      updateLibro(libroForSave);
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
    <>
      {libro ? (
        <div id="formEditarLibro">
          <Grid container spacing={1} columns={{ xs: 1, sm: 3, md: 3 }}>
            <Grid item xs={1} sm={1} md={1}>
              <Item>
                <ImageUpload currentFile={libro.portadaNombreImagen} onChangeFile={onChangeFile} />
              </Item>
            </Grid>
            <Grid item xs={1} sm={2} md={2}>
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
              </Item>
            </Grid>
          </Grid>

          <ErrorAlert message={error} />
        </div>
      ) : (
        <>CVdsfj</>
      )}
    </>
  );
}

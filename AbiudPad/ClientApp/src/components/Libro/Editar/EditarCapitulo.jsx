import { useContext, useState, useEffect } from "react";
import { WLibroContext } from "../../../context/WLibroContext";
import { useNavigate } from "react-router-dom";
import { Button, Container, Divider, Skeleton } from "@mui/material";
import { useParams } from "react-router-dom";
import TextField from "@mui/material/TextField";
import SaveIcon from "@mui/icons-material/Save";

export default function EditarCapitulo() {
  const navigate = useNavigate();
  const { idLibro, idCapitulo } = useParams();
  const { getCap, updateCap } = useContext(WLibroContext);
  const [capitulo, setCapitulo] = useState({});

  useEffect(() => {
    getCap(idLibro, idCapitulo)
      .then((cap) => {
        setCapitulo(cap);
        setTimeout(() => {
          adjustTextareaHeight(document.getElementById("txtContenido"));
        }, 0);
      })
      .catch(() => setCapitulo(null));
  }, [idLibro, idCapitulo]);

  const handleChange = (event) => {
    const { name, value } = event.target;
    setCapitulo((prevState) => ({
      ...prevState,
      [name]: value,
    }));
  };

  const handleKeyDown = (event) => {
    if (event.key === "Enter") {
      const scrollPosition = window.pageYOffset;
      adjustTextareaHeight(event.target);
      window.scrollTo(0, scrollPosition);
    }
  };

  async function guardarCapitulo() {
    try {
      await updateCap(capitulo);
      navigate("/EditarLibro/" + capitulo.idLibro);
    } catch (error) {
      console.log(error);
    }
  }

  return (
    <>
      <div style={{ background: "#CCCCCC", paddingTop: "108px" }} />
      <Container maxWidth="sm">
        {capitulo ? (
          <>
            <TextField
              fullWidth
              id="title"
              name="titulo"
              className="titleInput"
              value={capitulo.titulo}
              onChange={handleChange}
            />
            <Divider />
            <textarea
              id="txtContenido"
              name="contenido"
              value={capitulo.contenido}
              onChange={handleChange}
              onKeyDown={handleKeyDown}
              className="txtContenidoWithSpaces"
            />
            <Button
              className="btnBanner"
              startIcon={<SaveIcon />}
              sx={{ mt: 5, mb: 5, width: "100%" }}
              onClick={guardarCapitulo}
            >
              Guardar cambios
            </Button>
          </>
        ) : (
          <Skeleton />
        )}
      </Container>
    </>
  );
}

const adjustTextareaHeight = (element) => {
  element.style.height = "auto";
  element.style.height = element.scrollHeight + "px";
};

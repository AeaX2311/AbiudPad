import "../../Usuario/Usuario.css";
import { useState, useContext, useEffect } from "react";
import { useNavigate, useParams } from "react-router-dom";
import { WUsuarioContext } from "../../../context/WUsuarioContext";
import Button from "@mui/material/Button";
import TextField from "@mui/material/TextField";
import TextareaAutosize from "@mui/base/TextareaAutosize";
import Grid from "@mui/material/Grid";
import Item from "@mui/material/Grid";
import ImageUpload from "../../Image/ImageUpload";
import CategoriasMultipleSelect from "../../Categoria/MultipleSelect";
import { WLibroContext } from "../../../context/WLibroContext";
import ErrorAlert from "../../Alertas/ErrorAlert";
import PropTypes from "prop-types";
import Tabs from "@mui/material/Tabs";
import Tab from "@mui/material/Tab";
import Typography from "@mui/material/Typography";
import Box from "@mui/material/Box";
import TabPanel from "./Tabs/TabPanel";
import TabController from "./Tabs/TabController";
import { Skeleton } from "@mui/material";

export default function EditarLibro() {
  const { idLibro } = useParams();
  const { findById } = useContext(WLibroContext);
  const { usuarioAutentificado } = useContext(WUsuarioContext);

  const [libro, setLibro] = useState(modeloLibro);

  useEffect(() => {
    const getLibro = async () => {
      try {
        const libro = await findById(idLibro);

        if (!libro) throw new Error("No se encontro el libro.");
        if (libro.idUsuarioAutor !== usuarioAutentificado.idUsuario)
          throw new Error("No tienes permisos para editar este libro.");

        const ml = {
          idLibro: libro.idLibro,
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

  return libro.idLibro ? (
    <Grid container spacing={1} columns={{ xs: 1, sm: 3, md: 3 }}>
      <Grid item xs={1} sm={1} md={1}>
        <Item>
          <ImageUpload
            currentFile={libro.portadaNombreImagen}
            onChangeFile={() => {}}
          />
        </Item>
      </Grid>
      <Grid item xs={1} sm={2} md={2}>
        <TabController libro={libro} />
      </Grid>
    </Grid>
  ) : (
    <>
      <h1>No encontrado:/</h1>
    </>
  );
}

const modeloLibro = {
  idLibro: 0,
  nombre: "",
  portadaNombreImagen: "",
  descripcion: "",
  vistas: 0,
  estrellas: 0,
  horasLecturaEstimadas: 0,
  categorias: [],
  idUsuarioAutor: 0,
};

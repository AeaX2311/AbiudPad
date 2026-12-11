import { useContext } from "react";
import Grid from "@mui/material/Grid";
import LabelIconUsuario from "../../Usuario/Perfil/LabelIconUsuario";
import { WUsuarioContext } from "../../../context/WUsuarioContext";
import CopyrightIcon from "@mui/icons-material/Copyright";
import CategoriaVisorCompleto from "../../Categoria/CategoriaVisorCompleto";
import ListadoCapitulos from "./ListadoCapitulos";
import OutlinedFlagIcon from "@mui/icons-material/OutlinedFlag";
import InsertLinkOutlinedIcon from "@mui/icons-material/InsertLinkOutlined";
import LabelIconButton from "../../common/LabelIconButton";
import Typography from "@mui/material/Typography";

export default function CuerpoDetalleLibro({ libro }) {
  return (
    <Grid container spacing={2}>
      <Grid item xs={12} sm={8}>
        <LeftContent libro={libro} />
      </Grid>
      <Grid item xs={12} sm={4}>
        <RightContent />
      </Grid>
    </Grid>
  );
}

function LeftContent({ libro }) {
  return (
    <>
      <LabelIconUsuario usuario={libro.usuarioAutor} esEncabezado={false} />
      <Typography variant="body1">{libro.descripcion}</Typography>
      <br />
      <div className="divInfo">
        <CopyrightIcon />
        <Typography variant="body1">Todos los derechos reservados.</Typography>
      </div>
      <br />
      <CategoriaVisorCompleto categorias={libro.categorias} />
      <br />
      <ListadoCapitulos libro={libro} />
    </>
  );
}

function RightContent() {
  const { getTipoMembresia } = useContext(WUsuarioContext);

  return (
    <center>
      {getTipoMembresia() === "Básica" && (
        <img src="/resources/Anuncio1.svg" alt="Anuncio" />
      )}
      <br />
      <br />
      <LabelIconButton text="Guia de contenido" icon={InsertLinkOutlinedIcon} />
      <LabelIconButton text="Reportar esta historia" icon={OutlinedFlagIcon} />
    </center>
  );
}

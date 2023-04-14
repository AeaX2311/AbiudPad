import Grid from "@mui/material/Grid";
import LabelIconUsuario from "../../Usuario/Perfil/LabelIconUsuario";
import { IconButton, Typography } from "@mui/material";
import CopyrightIcon from "@mui/icons-material/Copyright";
import CategoriaVisorCompleto from "../../Categoria/CategoriaVisorCompleto";
import ListadoCapitulos from "./ListadoCapitulos";
import NavigateNextOutlinedIcon from "@mui/icons-material/NavigateNextOutlined";
import OutlinedFlagIcon from "@mui/icons-material/OutlinedFlag";
import InsertLinkOutlinedIcon from "@mui/icons-material/InsertLinkOutlined";

const capitulosFake = [
  "Capitulo 1",
  "Capitulo 2",
  "Capitulo 3",
  "Capitulo 4",
  "Capitulo 5",
  "Capitulo 6",
  "Capitulo 7",
  "Capitulo 8",
  "Capitulo 9",
  "Capitulo 10",
  "Capitulo 11",
  "Capitulo 12",
];

export default function CuerpoDetalleLibro({ libro }) {
  return (
    <Grid container spacing={2}>
      <Grid item xs={8}>
        <LeftContent libro={libro} />
      </Grid>
      <Grid item xs={4}>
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
      <ListadoCapitulos capitulos={capitulosFake} />
    </>
  );
}

function RightContent() {
  return (
    <center>
      <img src="/resources/Anuncio1.png" alt="Anuncio" />
      <br />
      <br />
      <LabelIconButton text="Guia de contenido" icon={InsertLinkOutlinedIcon} />
      <LabelIconButton text="Reportar esta historia" icon={OutlinedFlagIcon} />
    </center>
  );
}

function LabelIconButton(props) {
  return (
    <IconButton className="btnExpanded">
      <props.icon />
      <Typography
        variant="subtitle1"
        sx={{ color: "black", paddingLeft: "7px", fontWeight: "bold" }}
      >
        {props.text}
      </Typography>
      <NavigateNextOutlinedIcon />
    </IconButton>
  );
}

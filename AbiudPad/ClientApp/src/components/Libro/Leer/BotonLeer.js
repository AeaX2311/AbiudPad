import "../Libro.css";
import Button from "@mui/material/Button";
import ButtonGroup from "@mui/material/ButtonGroup";
import AddIcon from "@mui/icons-material/Add";
import AutoStoriesIcon from "@mui/icons-material/AutoStories";
import { IconButton } from "@mui/material";
import { Link as LinkR } from "react-router-dom";

export default function BotonLeer({ toCapitulo }) {
  const goToCapitulo = () => document.getElementById("toCapitulo").click();
  
  return (
    <ButtonGroup variant="contained" sx={{ boxShadow: "none" }}>
      <LinkR id="toCapitulo" to={toCapitulo} style={{ display: "none" }} />
      <Button
        startIcon={<AutoStoriesIcon />}
        className="btnLeerLeft"
        onClick={goToCapitulo}
      >
        Comenzar a leer
      </Button>

      <IconButton aria-label="add" className="btnLeerRight">
        <AddIcon />
      </IconButton>
    </ButtonGroup>
  );
}

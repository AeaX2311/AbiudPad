import '../Libro.css'
import Button from "@mui/material/Button";
import ButtonGroup from "@mui/material/ButtonGroup";
import AddIcon from "@mui/icons-material/Add";
import AutoStoriesIcon from "@mui/icons-material/AutoStories";
import { IconButton } from "@mui/material";

export default function BotonLeer() {
  return (
    <ButtonGroup variant="contained" sx={{boxShadow: 'none'}}>
      <Button startIcon={<AutoStoriesIcon />} className="btnLeerLeft">Comenzar a leer</Button>
      
      <IconButton aria-label="add" className="btnLeerRight">
        <AddIcon  />
      </IconButton>
    </ButtonGroup>
  );
}

import AddIcon from "@mui/icons-material/Add";
import { IconButton } from "@mui/material";

export default function AddToListButton() {
  return (
    <IconButton
      className="addToListButton"
      aria-label="Agregar a una lista de lectura"
    >
      <AddIcon />
    </IconButton>
  );
}

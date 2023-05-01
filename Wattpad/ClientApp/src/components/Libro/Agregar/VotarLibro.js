import StarIcon from "@mui/icons-material/Star";
import { Button } from "@mui/material";

export default function VotarLibro() {
  return (
    <Button className="btnVotar" startIcon={<StarIcon />}>
      Votar
    </Button>
  );
}

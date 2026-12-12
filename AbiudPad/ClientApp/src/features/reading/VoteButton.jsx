import StarIcon from "@mui/icons-material/Star";
import { Button } from "@mui/material";

export default function VoteButton() {
  return (
    <Button className="voteButton" startIcon={<StarIcon />}>
      Votar
    </Button>
  );
}

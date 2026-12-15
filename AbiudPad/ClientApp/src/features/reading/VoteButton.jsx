import StarIcon from "@mui/icons-material/Star";
import { Button } from "@mui/material";
import { useNotAvailable } from "../../components/DemoNotice/DemoNotice";

export default function VoteButton() {
  const notAvailable = useNotAvailable();
  return (
    <Button
      className="voteButton"
      startIcon={<StarIcon />}
      onClick={notAvailable}
    >
      Votar
    </Button>
  );
}

import { Link as RouterLink } from "react-router-dom";
import Link from "@mui/material/Link";

export default function AuthorLink({ author }) {
  return (
    <Link
      component={RouterLink}
      to={`/authors/${author.id}`}
      variant="body2"
      color="text.secondary"
      underline="hover"
    >
      by {author.name}
    </Link>
  );
}

import Link from "@mui/material/Link";

// Author pages do not exist yet (see "Non-functional buttons and links" in PROGRESS.md).
export default function AuthorLink({ author }) {
  return (
    <Link href="#" variant="body2" color="text.secondary" underline="hover">
      by {author.name}
    </Link>
  );
}

import Link from "@mui/material/Link";

export default function LinkAutor({ autor }) {
  return (
    <Link href="#" variant="body2" color="text.secondary" underline="hover">
      by {autor.nombre}
    </Link>
  );
}

import Link from "@mui/material/Link";

export default function LinkAutor({ libro }) {
  return (
    <Link href="#" variant="body2" color="text.secondary" underline="hover">
      by {libro.usuarioAutor.nombre}
    </Link>
  );
}

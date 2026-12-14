import { Link } from "react-router-dom";
import Button from "@mui/material/Button";

export default function NotFoundPage() {
  return (
    <div className="notFound">
      <p className="notFoundCode" aria-hidden="true">
        404
      </p>
      <h1>Esta página no existe</h1>
      <p>
        Puede que el enlace esté roto o que la historia ya no esté disponible.
      </p>
      <Button component={Link} to="/" className="accentButton">
        Volver al inicio
      </Button>
    </div>
  );
}

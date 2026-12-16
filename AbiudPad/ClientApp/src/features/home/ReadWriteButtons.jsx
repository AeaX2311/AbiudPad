import { Link } from "react-router-dom";
import Button from "@mui/material/Button";
import { useAuth } from "../auth/AuthContext";
import { useAuthDialogs } from "../auth/AuthDialogs";

// The category the "start reading" button opens (seed data).
const FIRST_CATEGORY = "/categories/4";

/** "Empezar a leer / escribir": go to the books when signed in, otherwise open login / sign-up. */
export default function ReadWriteButtons() {
  const { user, isWriter } = useAuth();
  const { openDialog } = useAuthDialogs();

  return (
    <div style={{ marginBottom: "50px" }}>
      {user ? (
        <>
          <Button
            variant="contained"
            className="accentButton"
            component={Link}
            to={FIRST_CATEGORY}
          >
            Empezar a leer
          </Button>
          {isWriter && (
            <Button
              variant="contained"
              className="accentButton"
              component={Link}
              to="/write/new"
            >
              Empezar a escribir
            </Button>
          )}
        </>
      ) : (
        <>
          <Button
            variant="contained"
            className="accentButton"
            onClick={() => openDialog("login")}
          >
            Empezar a leer
          </Button>
          <Button
            variant="contained"
            className="accentButton"
            onClick={() => openDialog("register")}
          >
            Empezar a escribir
          </Button>
        </>
      )}
    </div>
  );
}

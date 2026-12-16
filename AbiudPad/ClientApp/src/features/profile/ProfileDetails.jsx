import { useState } from "react";
import { Link } from "react-router-dom";
import { Skeleton, Grid, Button, Divider } from "@mui/material";
import IconButton from "@mui/material/IconButton";
import { useAuth } from "../auth/AuthContext";
import { MEMBERSHIP, membershipName } from "../auth/constants";
import { useBooks } from "../../hooks/useBooks";
import Alert from "../../components/Alert";
import { ErrorState } from "../../components/PageState";
import BookCard from "../books/BookCard";
import ShareButtons from "./ShareButtons";
import { useNotAvailable } from "../../components/DemoNotice/DemoNotice";

export default function ProfileDetails() {
  const { user, isWriter, changeMembership } = useAuth();
  const [alert, setAlert] = useState(null);
  const notAvailable = useNotAvailable();

  async function cancelMembership() {
    try {
      await changeMembership(MEMBERSHIP.basic);
      setAlert({ message: "Membresia cancelada", severity: "success" });
    } catch {
      setAlert({
        message: "No se pudo cancelar la membresia.",
        severity: "error",
      });
    }
  }

  return (
    <Grid container spacing={2}>
      <Grid item xs={12}>
        <div className="centered">
          <h3>Tu membresia actual es: {membershipName(user.membershipTier)}</h3>
          <Button variant="outlined" color="error" onClick={cancelMembership}>
            Cancelar suscripción
          </Button>
        </div>
      </Grid>
      <Grid item xs={12} sm={4}>
        <div className="appContainer">
          <p>Descripcion...</p>
          <Divider />
          <p style={{ marginBottom: "0" }}>SIGUIENDO</p>
          <IconButton
            className="iconOnlyButton"
            aria-label="Siguiendo: AbiudPad"
            onClick={notAvailable}
            style={{
              backgroundImage: "url('/resources/Icon.svg')",
              marginBottom: "10px",
            }}
          />
          <Divider />
          <p style={{ marginBottom: "0" }}>COMPARTIR PERFIL</p>
          <ShareButtons horizontal />
        </div>
      </Grid>
      <Grid item xs={12} sm={8}>
        {isWriter && <AuthorBooks user={user} />}
        <ReadingListsPlaceholder />
      </Grid>

      <Alert message={alert?.message} severity={alert?.severity} />
    </Grid>
  );
}

function AuthorBooks({ user }) {
  const { data, error, loading, reload } = useBooks();
  const books = data?.filter((book) => book.author.id === user.id) ?? [];

  return (
    <div className="appContainer">
      <div className="centered">
        <h1>Historias por {user.name}</h1>
        <Link to="/write/new" className="accentButton">
          Escribir
        </Link>
      </div>
      {error && <ErrorState onRetry={reload} />}
      {loading ? <Skeleton /> : <p>{books.length} historias creadas.</p>}
      <Grid
        container
        spacing={{ xs: 1, md: 3 }}
        columns={{ xs: 1, sm: 1, md: 1 }}
      >
        {books.map((book) => (
          <Grid item xs={1} sm={1} md={6} key={book.id} sx={{ height: 250 }}>
            <BookCard book={book} variant="summary" />
          </Grid>
        ))}
      </Grid>
    </div>
  );
}

// Reading lists do not exist yet (PROGRESS.md, non-functional controls).
function ReadingListsPlaceholder() {
  const notAvailable = useNotAvailable();
  return (
    <div className="appContainer">
      <Skeleton
        variant="rectangular"
        animation={false}
        sx={{ width: "33%", height: "30px", marginBottom: "10px" }}
      />
      <Skeleton
        variant="rectangular"
        animation={false}
        sx={{ width: "23%", height: "18px", marginBottom: "15px" }}
      />
      <div style={{ position: "relative" }}>
        <div className="noReadingList">
          <Button
            variant="contained"
            className="accentButton"
            onClick={notAvailable}
          >
            Crear lista de lectura
          </Button>
        </div>
        <div style={{ display: "flex" }}>
          {Array.from({ length: 4 }).map((_, index) => (
            <Skeleton
              key={index}
              variant="rectangular"
              animation={false}
              sx={{ width: "22.5%", height: "220px", marginRight: "3.3%" }}
            />
          ))}
        </div>
      </div>
    </div>
  );
}

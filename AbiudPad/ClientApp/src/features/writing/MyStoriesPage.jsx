import { useNavigate } from "react-router-dom";
import { Grid } from "@mui/material";
import { useAuth } from "../auth/AuthContext";
import { useBooks } from "../../hooks/useBooks";
import BookCard from "../books/BookCard";
import {
  EmptyState,
  ErrorState,
  PageSkeleton,
} from "../../components/PageState";

export default function MyStoriesPage() {
  const navigate = useNavigate();
  const { user } = useAuth();
  const { data, error, loading, reload } = useBooks();

  if (error) return <ErrorState onRetry={reload} />;
  if (loading) return <PageSkeleton />;
  const books = data.filter((book) => book.author.id === user.id);

  return (
    <>
      <h1>Mis historias</h1>

      <Grid
        container
        spacing={{ xs: 1, md: 3 }}
        columns={{ xs: 1, sm: 1, md: 1 }}
      >
        {books.length > 0 ? (
          books.map((book) => (
            // The whole card opens the editor; its "Continuar escribiendo" link is the keyboard path.
            <Grid
              item
              xs={1}
              sm={1}
              md={6}
              key={book.id}
              onClick={() => navigate(`/write/${book.id}`)}
              sx={{ cursor: "pointer" }}
            >
              <BookCard book={book} variant="edit" />
            </Grid>
          ))
        ) : (
          <EmptyState>Aún no has escrito historias.</EmptyState>
        )}
      </Grid>
    </>
  );
}

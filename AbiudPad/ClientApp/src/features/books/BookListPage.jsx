import { useParams } from "react-router-dom";
import Grid from "@mui/material/Grid";
import { useAuth } from "../auth/AuthContext";
import { useBooks } from "../../hooks/useBooks";
import { useCategories } from "./CategoriesContext";
import BookGrid from "./BookGrid";
import { ErrorState, PageSkeleton } from "../../components/PageState";

/** The books of one category. */
export default function BookListPage() {
  const { categoryId } = useParams();
  const { categories } = useCategories();
  const { showAds } = useAuth();
  const { data: allBooks, error, loading, reload } = useBooks();

  if (error) return <ErrorState onRetry={reload} />;
  if (loading) return <PageSkeleton />;

  const books = allBooks.filter((book) =>
    book.categories.some((c) => String(c.id) === categoryId),
  );
  // Internal categories (community book chips) are not in the pickable list: take the name from a book.
  const name =
    categories.find((c) => String(c.id) === categoryId)?.name ??
    books[0]?.categories.find((c) => String(c.id) === categoryId).name;

  return (
    <>
      <h1>Historias de {name}</h1>
      <BookGrid
        books={books}
        empty={<h1>No hay libros con esta categoria aún.</h1>}
      >
        {showAds && (
          <Grid item xs={12}>
            <div className="centered">
              <img
                src="/resources/Anuncio3.svg"
                alt="Anuncio"
                width="728"
                height="90"
                loading="lazy"
                decoding="async"
                style={{
                  height: "auto",
                  marginTop: "70px",
                  marginBottom: "30px",
                  maxWidth: "100%",
                }}
              />
            </div>
          </Grid>
        )}
      </BookGrid>
    </>
  );
}

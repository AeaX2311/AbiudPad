import { useParams } from "react-router-dom";
import Grid from "@mui/material/Grid";
import { useMediaQuery } from "@mui/material";
import { useAuth } from "../auth/AuthContext";
import { useBooks } from "../../hooks/useBooks";
import { useCategories } from "./CategoriesContext";
import BookCard from "./BookCard";
import { ErrorState, PageSkeleton } from "../../components/PageState";

/** The books of one category. */
export default function BookListPage() {
  const { categoryId } = useParams();
  const { categories } = useCategories();
  const { showAds } = useAuth();
  const { data: allBooks, error, loading, reload } = useBooks();
  // On narrow screens the title links straight to the detail page instead of opening the dialog.
  const narrow = useMediaQuery("(max-width: 670px)");

  const category = categories.find((c) => String(c.id) === categoryId);
  if (error) return <ErrorState onRetry={reload} />;
  if (loading) return <PageSkeleton />;

  const books = allBooks.filter((book) =>
    book.categories.some((c) => String(c.id) === categoryId),
  );

  return (
    <>
      <h1>Historias de {category?.name}</h1>
      <Grid
        container
        spacing={{ xs: 1, md: 3 }}
        columns={{ xs: 1, sm: 1, md: 12 }}
      >
        {books.length > 0 ? (
          books.map((book) => (
            <Grid item xs={1} sm={1} md={6} key={book.id} sx={{ height: 250 }}>
              <BookCard book={book} linkToDetail={narrow} />
            </Grid>
          ))
        ) : (
          <h1>No hay libros con esta categoria aún.</h1>
        )}
        {showAds && (
          <Grid item xs={12}>
            <div className="centered">
              <img
                src="/resources/Anuncio3.svg"
                alt="Anuncio"
                style={{
                  marginTop: "70px",
                  marginBottom: "30px",
                  maxWidth: "100%",
                }}
              />
            </div>
          </Grid>
        )}
      </Grid>
    </>
  );
}

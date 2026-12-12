import { useParams } from "react-router-dom";
import { Container } from "@mui/material";
import Box from "@mui/material/Box";
import { useBook } from "../../hooks/useBooks";
import { ErrorState, PageSkeleton } from "../../components/PageState";
import BookDetailHeader from "./BookDetailHeader";
import BookDetailBody from "./BookDetailBody";
import BookStats from "./BookStats";
import ReadButton from "./ReadButton";

export default function BookDetailPage() {
  const { bookId } = useParams();
  const { data: book, error, reload } = useBook(bookId);

  if (error)
    return (
      <ErrorState
        message={
          error.status === 404
            ? "No encontramos esta historia."
            : "No se pudo cargar la historia."
        }
        onRetry={error.status === 404 ? undefined : reload}
      />
    );
  if (!book) return <PageSkeleton />;

  return (
    <>
      <BookDetailHeader book={book} />
      <Box
        sx={{ display: { xs: "flex", md: "none" } }}
        className="bookDetailMobileHeader"
      >
        <BookStats book={book} />
        <ReadButton book={book} />
        <br />
        <br />
      </Box>
      <Container maxWidth="lg">
        <BookDetailBody book={book} />
      </Container>
    </>
  );
}

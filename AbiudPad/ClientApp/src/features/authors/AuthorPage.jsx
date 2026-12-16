import { useParams } from "react-router-dom";
import { Container } from "@mui/material";
import { useBooks } from "../../hooks/useBooks";
import { ErrorState, PageSkeleton } from "../../components/PageState";
import ProfileHeader from "../profile/ProfileHeader";
import BookGrid from "../books/BookGrid";

/** An author's public profile: their books and totals, computed from the book list. */
export default function AuthorPage() {
  const { authorId } = useParams();
  const { data: allBooks, error, loading, reload } = useBooks();

  if (error) return <ErrorState onRetry={reload} />;
  if (loading) return <PageSkeleton />;

  const books = allBooks.filter((book) => String(book.author.id) === authorId);
  // Authors are only known through their books.
  if (books.length === 0)
    return <ErrorState message="No encontramos a este autor." />;

  const { name } = books[0].author;
  const sum = (count) => books.reduce((total, book) => total + count(book), 0);
  const stats = [
    [books.length, "Historias"],
    [sum((book) => book.chapters.length), "Partes"],
    [sum((book) => book.views), "Vistas"],
  ];

  return (
    <div>
      <div className="centered">
        <ProfileHeader name={name} stats={stats} />
      </div>
      <Container maxWidth="lg">
        <h1>Historias de {name}</h1>
        <BookGrid books={books} />
      </Container>
    </div>
  );
}

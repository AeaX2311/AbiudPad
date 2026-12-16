import { useSearchParams } from "react-router-dom";
import { useBooks } from "../../hooks/useBooks";
import { ErrorState, PageSkeleton } from "../../components/PageState";
import BookGrid from "../books/BookGrid";
import SearchField from "./SearchField";
import { searchBooks } from "./search";

/** Results of /search?q=…, filtered from the book list (works the same in both data sources). */
export default function SearchPage() {
  const [params] = useSearchParams();
  const query = (params.get("q") ?? "").trim();
  const { data: books, error, loading, reload } = useBooks();

  return (
    <>
      {/* key: a new search from the header resets the box. */}
      <SearchField
        key={query}
        defaultValue={query}
        className="searchPageField"
      />
      {error ? (
        <ErrorState onRetry={reload} />
      ) : loading ? (
        <PageSkeleton />
      ) : query ? (
        <>
          <h1>Resultados para “{query}”</h1>
          <BookGrid
            books={searchBooks(books, query)}
            empty={
              <p>
                No encontramos historias, autores ni categorías con “{query}”.
              </p>
            }
          />
        </>
      ) : (
        <>
          <h1>Buscar historias</h1>
          <p>Escribe un título, un autor o una categoría.</p>
        </>
      )}
    </>
  );
}

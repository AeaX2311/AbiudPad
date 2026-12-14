/** Lower case without accents, so "fantasia" finds "Fantasía". */
const normalize = (text) =>
  text
    .normalize("NFD")
    .replace(/\p{Diacritic}/gu, "")
    .toLowerCase();

/** The books whose title, author or one of whose categories contains `query`. */
export function searchBooks(books, query) {
  const term = normalize(query.trim());
  if (!term) return [];
  return books.filter((book) =>
    [book.title, book.author.name, ...book.categories.map((c) => c.name)].some(
      (text) => normalize(text).includes(term),
    ),
  );
}

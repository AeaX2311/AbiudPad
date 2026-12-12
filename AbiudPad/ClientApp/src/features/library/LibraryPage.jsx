import { Divider, Skeleton, useMediaQuery } from "@mui/material";
import { useBook } from "../../hooks/useBooks";
import TabbedPanels from "../../components/TabbedPanels";
import { ErrorState } from "../../components/PageState";
import BookCard from "../books/BookCard";

// Reading progress is not tracked yet: "current reads" shows the community book (seed id 16).
const CURRENT_READ_ID = "16";

export default function LibraryPage() {
  return (
    <>
      <h1>Libreria</h1>
      <Divider />
      <TabbedPanels
        label="Libreria"
        tabs={[
          { label: "Lecturas actuales", content: <CurrentReads /> },
          {
            label: "Archivo",
            content: (
              <Section title="Archivo" empty="No hay historias disponibles." />
            ),
          },
          {
            label: "Listas de lectura",
            content: (
              <Section
                title="Listas de lectura"
                empty="No hay listas de lectura disponibles."
              />
            ),
          },
        ]}
      />
    </>
  );
}

function CurrentReads() {
  const { data: book, error, reload } = useBook(CURRENT_READ_ID);
  const scale = useMediaQuery("(max-width: 767px)") ? 1 : 2;

  return (
    <>
      <h1>Lecturas actuales</h1>
      <Divider />
      {error ? (
        <ErrorState onRetry={reload} />
      ) : book ? (
        <BookCard book={book} scale={scale} linkToDetail />
      ) : (
        <Skeleton height={222 * scale} width={151 * scale} />
      )}
    </>
  );
}

function Section({ title, empty }) {
  return (
    <>
      <h1>{title}</h1>
      <Divider />
      <p>{empty}</p>
    </>
  );
}

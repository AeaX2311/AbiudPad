import { Link } from "react-router-dom";
import { Button, Divider } from "@mui/material";
import { errorMessage, libraryService } from "../../services";
import { useAsync } from "../../hooks/useAsync";
import TabbedPanels from "../../components/TabbedPanels";
import { ErrorState, PageSkeleton } from "../../components/PageState";
import BookGrid from "../books/BookGrid";
import { NotAvailableNote } from "../../components/DemoNotice/DemoNotice";

export default function LibraryPage() {
  const { data: library, error, reload } = useAsync(libraryService.get);

  // Both tabs show the same load state; 501 (api source) has nothing to retry.
  const panel = (render) =>
    error ? (
      <ErrorState
        message={errorMessage(error, "No se pudo cargar tu librería.")}
        onRetry={error.status === 501 ? undefined : reload}
      />
    ) : library ? (
      render(library)
    ) : (
      <PageSkeleton />
    );

  return (
    <>
      <h1>Libreria</h1>
      <Divider />
      <TabbedPanels
        label="Libreria"
        tabs={[
          {
            label: "Lecturas actuales",
            content: (
              <Section title="Lecturas actuales">
                {panel(({ currentReads }) => (
                  <BookGrid
                    books={currentReads.map((read) => read.book)}
                    empty={<p>Aún no has abierto ninguna historia.</p>}
                    action={(book) => {
                      const { chapterId } = currentReads.find(
                        (read) => read.book === book,
                      );
                      return (
                        chapterId !== undefined && (
                          <Button
                            component={Link}
                            to={`/read/${book.id}/${chapterId}`}
                            className="accentButton"
                            sx={{ mt: 1 }}
                          >
                            Continuar leyendo
                          </Button>
                        )
                      );
                    }}
                  />
                ))}
              </Section>
            ),
          },
          {
            label: "Archivo",
            content: (
              <Section title="Archivo">
                <NotAvailableNote>
                  El archivo de historias no está disponible en esta demo.
                </NotAvailableNote>
              </Section>
            ),
          },
          {
            label: "Listas de lectura",
            content: (
              <Section title="Listas de lectura">
                {panel(({ readingList }) => (
                  <BookGrid
                    books={readingList}
                    empty={
                      <p>
                        Tu lista de lectura está vacía. Usa el botón + de una
                        historia para agregarla.
                      </p>
                    }
                  />
                ))}
              </Section>
            ),
          },
        ]}
      />
    </>
  );
}

function Section({ title, children }) {
  return (
    <>
      <h1>{title}</h1>
      <Divider />
      {children}
    </>
  );
}

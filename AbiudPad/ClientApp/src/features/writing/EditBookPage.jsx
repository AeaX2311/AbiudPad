import { useParams } from "react-router-dom";
import Grid from "@mui/material/Grid";
import { useAuth } from "../auth/AuthContext";
import { useBook } from "../../hooks/useBooks";
import { ErrorState, PageSkeleton } from "../../components/PageState";
import TabbedPanels from "../../components/TabbedPanels";
import CoverUpload from "./CoverUpload";
import BookDetailsTab from "./BookDetailsTab";
import ChaptersTab from "./ChaptersTab";
import NotesTab from "./NotesTab";

export default function EditBookPage() {
  const { bookId } = useParams();
  const { data: book, error, reload } = useBook(bookId);
  const { user } = useAuth();

  if (error?.status === 404) return <h1>No encontrado:/</h1>;
  if (error) return <ErrorState onRetry={reload} />;
  if (!book) return <PageSkeleton />;
  // UX only: the API rejects changes to someone else's book.
  if (book.author.id !== user.id)
    return <ErrorState message="No tienes permisos para editar este libro." />;

  return (
    <Grid container spacing={1} columns={{ xs: 1, sm: 3, md: 3 }}>
      <Grid item xs={1} sm={1} md={1}>
        <div className="centered">
          <CoverUpload currentUrl={book.coverUrl} />
        </div>
      </Grid>
      <Grid item xs={1} sm={2} md={2}>
        <TabbedPanels
          label="Editar libro"
          tabs={[
            {
              label: "Detalles de la historia",
              content: <BookDetailsTab book={book} />,
            },
            {
              label: "Tabla de contenidos",
              content: <ChaptersTab book={book} onChange={reload} />,
            },
            { label: "Notas de la historia", content: <NotesTab /> },
          ]}
        />
      </Grid>
    </Grid>
  );
}

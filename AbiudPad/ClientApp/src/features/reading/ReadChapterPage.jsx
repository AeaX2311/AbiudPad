import { useEffect } from "react";
import { useParams } from "react-router-dom";
import { libraryService } from "../../services";
import { useAuth } from "../auth/AuthContext";
import { MEMBERSHIP } from "../auth/constants";
import { useBook, useChapter } from "../../hooks/useBooks";
import { ErrorState, PageSkeleton } from "../../components/PageState";
import ChapterContent from "./ChapterContent";
import ReadingBar from "./ReadingBar";

export default function ReadChapterPage() {
  const { bookId, chapterId } = useParams();
  const { user } = useAuth();
  const book = useBook(bookId);
  // The book list has no chapter bodies: the content comes from the chapter endpoint.
  const chapter = useChapter(bookId, chapterId);

  // "Lecturas actuales" in the library. Best effort: the api source has no endpoint (501), a bad id 404s.
  useEffect(() => {
    libraryService.markRead(bookId, chapterId).catch(() => {});
  }, [bookId, chapterId]);

  const error = book.error ?? chapter.error;
  if (error)
    return (
      <ErrorState
        message={
          error.status === 404
            ? "No encontramos este capítulo."
            : "No se pudo cargar el capítulo."
        }
        onRetry={
          error.status === 404
            ? undefined
            : () => {
                book.reload();
                chapter.reload();
              }
        }
      />
    );
  if (!book.data || !chapter.data) return <PageSkeleton />;

  // shortcut: paid chapters are hidden by the UI only; the API still serves them (PROGRESS.md, Stage 7).
  const canRead =
    !book.data.isPaid || user.membershipTier === MEMBERSHIP.premiumPlus;

  return (
    <>
      <ReadingBar book={book.data} chapterId={chapter.data.id} />
      <div className="centered">
        <div
          style={{ background: "#9f8c8c", width: "100%", height: "340px" }}
        />
        <ChapterContent
          book={book.data}
          chapter={chapter.data}
          canRead={canRead}
        />
      </div>
    </>
  );
}

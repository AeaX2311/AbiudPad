import { lazy, Suspense } from "react";
import { Routes, Route } from "react-router-dom";
import { RequireAuth, RequireRole, PageContainer } from "./guards";
import { ROLES } from "../features/auth/constants";
import { PageSkeleton } from "../components/PageState";
const NotFoundPage = lazy(() => import("./NotFoundPage"));
const HomePage = lazy(() => import("../features/home/HomePage"));
const BookListPage = lazy(() => import("../features/books/BookListPage"));
const BookDetailPage = lazy(() => import("../features/books/BookDetailPage"));
const AuthorPage = lazy(() => import("../features/authors/AuthorPage"));
const SearchPage = lazy(() => import("../features/search/SearchPage"));
const ReadChapterPage = lazy(
  () => import("../features/reading/ReadChapterPage"),
);
const ProfilePage = lazy(() => import("../features/profile/ProfilePage"));
const PremiumPage = lazy(() => import("../features/premium/PremiumPage"));
const LibraryPage = lazy(() => import("../features/library/LibraryPage"));
const HelpPage = lazy(() => import("../features/help/HelpPage"));
const MessagesPage = lazy(() => import("../features/settings/MessagesPage"));
const NotificationsPage = lazy(
  () => import("../features/settings/NotificationsPage"),
);
const SettingsPage = lazy(() => import("../features/settings/SettingsPage"));
const CreateBookPage = lazy(() => import("../features/writing/CreateBookPage"));
const EditBookPage = lazy(() => import("../features/writing/EditBookPage"));
const MyStoriesPage = lazy(() => import("../features/writing/MyStoriesPage"));
const ChapterEditorPage = lazy(
  () => import("../features/writing/ChapterEditorPage"),
);

// Every page is its own chunk; the shell (header, footer, providers) stays in the entry chunk.
export default function AppRoutes() {
  return (
    <Suspense fallback={<PageSkeleton />}>
      <Routes>
        <Route path="/" element={<HomePage />} />

        <Route element={<RequireAuth />}>
          <Route path="/books/:bookId" element={<BookDetailPage />} />
          <Route
            path="/read/:bookId/:chapterId"
            element={<ReadChapterPage />}
          />
          <Route path="/profile" element={<ProfilePage />} />
          <Route path="/authors/:authorId" element={<AuthorPage />} />
          <Route path="/premium" element={<PremiumPage />} />
          <Route path="/help" element={<HelpPage />} />
          <Route element={<PageContainer />}>
            <Route path="/categories/:categoryId" element={<BookListPage />} />
            <Route path="/search" element={<SearchPage />} />
            <Route path="/messages" element={<MessagesPage />} />
            <Route path="/notifications" element={<NotificationsPage />} />
            <Route path="/library" element={<LibraryPage />} />
            <Route path="/settings" element={<SettingsPage />} />
          </Route>

          <Route element={<RequireRole role={ROLES.writer} />}>
            <Route
              path="/write/:bookId/chapters/:chapterId"
              element={<ChapterEditorPage />}
            />
            <Route element={<PageContainer />}>
              <Route path="/write/new" element={<CreateBookPage />} />
              <Route path="/write/:bookId" element={<EditBookPage />} />
              <Route path="/my-stories" element={<MyStoriesPage />} />
            </Route>
          </Route>
        </Route>

        <Route path="*" element={<NotFoundPage />} />
      </Routes>
    </Suspense>
  );
}

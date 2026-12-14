import { Routes, Route } from "react-router-dom";
import { RequireAuth, RequireRole, PageContainer } from "./guards";
import { ROLES } from "../features/auth/constants";
import NotFoundPage from "./NotFoundPage";
import HomePage from "../features/home/HomePage";
import BookListPage from "../features/books/BookListPage";
import BookDetailPage from "../features/books/BookDetailPage";
import AuthorPage from "../features/authors/AuthorPage";
import SearchPage from "../features/search/SearchPage";
import ReadChapterPage from "../features/reading/ReadChapterPage";
import ProfilePage from "../features/profile/ProfilePage";
import PremiumPage from "../features/premium/PremiumPage";
import LibraryPage from "../features/library/LibraryPage";
import HelpPage from "../features/help/HelpPage";
import MessagesPage from "../features/settings/MessagesPage";
import NotificationsPage from "../features/settings/NotificationsPage";
import SettingsPage from "../features/settings/SettingsPage";
import CreateBookPage from "../features/writing/CreateBookPage";
import EditBookPage from "../features/writing/EditBookPage";
import MyStoriesPage from "../features/writing/MyStoriesPage";
import ChapterEditorPage from "../features/writing/ChapterEditorPage";

export default function AppRoutes() {
  return (
    <Routes>
      <Route path="/" element={<HomePage />} />

      <Route element={<RequireAuth />}>
        <Route path="/books/:bookId" element={<BookDetailPage />} />
        <Route path="/read/:bookId/:chapterId" element={<ReadChapterPage />} />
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
  );
}

import { useCallback } from "react";
import { bookService } from "../services";
import { useAsync } from "./useAsync";

/** Every book (summaries without chapter content). */
export function useBooks() {
  return useAsync(bookService.list);
}

export function useBook(bookId) {
  const load = useCallback(() => bookService.get(bookId), [bookId]);
  return useAsync(load);
}

/** A chapter with its content. */
export function useChapter(bookId, chapterId) {
  const load = useCallback(
    () => bookService.getChapter(bookId, chapterId),
    [bookId, chapterId],
  );
  return useAsync(load);
}

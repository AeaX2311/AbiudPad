// `api` data source: the ASP.NET Core API (contracts in ../contracts.js).
import { ServiceError } from "../errors";
import { request, setUnauthorizedHandler, tokenStore } from "./http";

// shortcut: reading lists and reads exist only in the static demo; add a table + endpoints if API mode needs them.
const notInApi = async () => {
  throw new ServiceError(
    501,
    "Reading lists are not supported in API mode.",
    "Las listas de lectura solo están disponibles en la demo estática.",
  );
};

/** @type {import("../contracts").LibraryService} */
export const libraryService = {
  get: notInApi,
  addToReadingList: notInApi,
  removeFromReadingList: notInApi,
  markRead: notInApi,
};

/** @type {import("../contracts").AuthService} */
export const authService = {
  hasSession: () => tokenStore.get() !== null,
  async login(email, password) {
    const { token } = await request("auth/login", {
      method: "POST",
      body: { email, password },
    });
    tokenStore.set(token);
  },
  async logout() {
    tokenStore.clear();
  },
  onSessionExpired: setUnauthorizedHandler,
};

/** @type {import("../contracts").UserService} */
export const userService = {
  getCurrent: () => request("users/me"),
  register: (input) => request("users", { method: "POST", body: input }),
  async changeMembership(tier) {
    // The membership is a token claim, so the API answers with a new token.
    const { token } = await request("users/me/membership", {
      method: "PUT",
      body: { membershipTier: tier },
    });
    tokenStore.set(token);
    return request("users/me");
  },
};

/** @type {import("../contracts").CategoryService} */
export const categoryService = {
  list: () => request("categories"),
};

/** @type {import("../contracts").BookService} */
export const bookService = {
  list: () => request("books"),
  get: (bookId) => request(`books/${bookId}`),
  create: (input) => request("books", { method: "POST", body: input }),
  update: (bookId, input) =>
    request(`books/${bookId}`, { method: "PUT", body: input }),
  remove: (bookId) => request(`books/${bookId}`, { method: "DELETE" }),
  async uploadCover(bookId, file) {
    const body = new FormData();
    body.append("file", file);
    const { coverUrl } = await request(`books/${bookId}/cover`, {
      method: "POST",
      body,
    });
    return coverUrl;
  },
  getChapter: (bookId, chapterId) =>
    request(`books/${bookId}/chapters/${chapterId}`),
  createChapter: (bookId, input) =>
    request(`books/${bookId}/chapters`, { method: "POST", body: input }),
  updateChapter: (bookId, chapterId, input) =>
    request(`books/${bookId}/chapters/${chapterId}`, {
      method: "PUT",
      body: input,
    }),
  removeChapter: (bookId, chapterId) =>
    request(`books/${bookId}/chapters/${chapterId}`, { method: "DELETE" }),
};

// `local` data source: the static demo. Same contracts as ../api (see ../contracts.js), backed by a
// bundled JSON seed copied into localStorage (./storage.js).
//
// SECURITY NOTE: authentication and authorization here are a client-side SIMULATION for the demo.
// Everything in the browser (code, storage, these checks) can be read and tampered with by the visitor.
// The checks exist so the demo behaves like the real app (a reader gets 403 from writer functions even
// when calling them from the console); real security lives in the API mode (ASP.NET Core).
import { ServiceError } from "../errors";
import { clearAll, load, save, session } from "./storage";
import { resizeCover } from "./cover";
import seedBooks from "../../data/seed/books.json";

/** Demo logins (the seed stores only salted SHA-256 hashes of these). Used by the login quick-fill. */
const credentials = {
  reader: { email: "lector@abiudpad.example", password: "lector123" },
  writer: { email: "escritora@abiudpad.example", password: "escritora123" },
};

const ROLES = ["Reader", "Writer"];
const TIERS = [1, 2, 3];
// The seed's covers, offered as presets when creating a book.
const coverPresets = [...new Set(seedBooks.map((book) => book.coverUrl))];

const fail = (status, message) => {
  throw new ServiceError(status, message);
};
const nextId = (items) => Math.max(0, ...items.map((item) => item.id)) + 1;
const sameEmail = (a, b) => a.toLowerCase() === b.toLowerCase();

async function sha256Hex(text) {
  const digest = await crypto.subtle.digest(
    "SHA-256",
    new TextEncoder().encode(text),
  );
  return [...new Uint8Array(digest)]
    .map((byte) => byte.toString(16).padStart(2, "0"))
    .join("");
}

/** The stored user without salt and hash. */
const toUser = ({ id, name, email, birthDate, role, membershipTier }) => ({
  id,
  name,
  email,
  birthDate,
  role,
  membershipTier,
});

let onSessionExpired = () => {};

/** The signed-in stored user; 401 without a session (or when the user no longer exists). */
function currentUser() {
  const id = session.get();
  const user = id && load("users").find((u) => u.id === id);
  if (user) return user;
  if (id) {
    session.clear();
    onSessionExpired();
  }
  return fail(401, "Not signed in.");
}

function currentWriter() {
  const user = currentUser();
  if (user.role !== "Writer") fail(403, "Only writers can do this.");
  return user;
}

/** The book, if the signed-in user is a writer and its author: 401, 403 or 404 otherwise. */
function ownedBook(books, bookId) {
  const user = currentWriter();
  const book = books.find((b) => b.id === Number(bookId));
  if (!book) fail(404, "Book not found.");
  if (book.authorId !== user.id) fail(403, "Only the author can do this.");
  return book;
}

function validateBook({ title, description, isPaid, categoryIds }) {
  if (typeof title !== "string" || !title.trim() || title.length > 100)
    fail(400, "Invalid title.");
  if (typeof description !== "string" || description.length > 500)
    fail(400, "Invalid description.");
  if (typeof isPaid !== "boolean") fail(400, "Invalid isPaid.");
  const pickable = load("categories").filter((c) => !c.isInternal);
  const ids = [...new Set(categoryIds ?? [])];
  if (!ids.every((id) => pickable.some((c) => c.id === id)))
    fail(400, "Unknown category.");
  return ids;
}

function validateChapter({ title, content }) {
  if (typeof title !== "string" || !title.trim() || title.length > 50)
    fail(400, "Invalid title.");
  if (typeof content !== "string") fail(400, "Invalid content.");
}

/** Stored book → contract Book (author, categories and chapter summaries joined in). */
function toBook(book, users, categories, chapters) {
  const { authorId, categoryIds, ...rest } = book;
  const author = users.find((u) => u.id === authorId);
  return {
    ...rest,
    author: { id: authorId, name: author?.name ?? "" },
    categories: categories
      .filter((c) => categoryIds.includes(c.id))
      .map(({ id, name }) => ({ id, name })),
    chapters: chapters
      .filter((c) => c.bookId === book.id)
      .sort((a, b) => a.id - b.id)
      .map(({ id, title }) => ({ id, title })),
  };
}

function listBooks() {
  currentUser();
  const [users, categories, chapters] = [
    load("users"),
    load("categories"),
    load("chapters"),
  ];
  return load("books")
    .sort((a, b) => a.id - b.id)
    .map((book) => toBook(book, users, categories, chapters));
}

function touch(books, book) {
  book.updatedAt = new Date().toISOString();
  save("books", books);
}

/** @type {import("../contracts").AuthService} */
export const authService = {
  hasSession: () => session.get() !== null,
  async login(email, password) {
    const user = load("users").find(
      (u) => u.passwordHash && sameEmail(u.email, String(email)),
    );
    // Hash even for an unknown e-mail, so both failures take the same path (as the API does).
    const hash = await sha256Hex((user?.salt ?? "") + password);
    // Same message for an unknown e-mail and a wrong password (the UI shows the API-mode wording).
    if (!user || hash !== user.passwordHash)
      fail(401, "Wrong e-mail or password.");
    session.set(user.id);
  },
  async logout() {
    session.clear();
  },
  onSessionExpired(handler) {
    onSessionExpired = handler;
  },
};

/** @type {import("../contracts").UserService} */
export const userService = {
  getCurrent: async () => toUser(currentUser()),
  async register({ name, email, birthDate, password, role }) {
    if (typeof name !== "string" || !name.trim() || name.length > 100)
      fail(400, "Invalid name.");
    if (
      typeof email !== "string" ||
      !/^[^@\s]+@[^@\s]+$/.test(email) ||
      email.length > 200
    )
      fail(400, "Invalid e-mail.");
    if (!/^\d{4}-\d{2}-\d{2}$/.test(birthDate ?? ""))
      fail(400, "Invalid birth date.");
    if (
      typeof password !== "string" ||
      password.length < 6 ||
      password.length > 100
    )
      fail(400, "Invalid password.");
    if (!ROLES.includes(role)) fail(400, "Invalid role.");

    const users = load("users");
    if (users.some((u) => sameEmail(u.email, email)))
      fail(409, "A user with that e-mail already exists.");
    const salt = [...crypto.getRandomValues(new Uint8Array(16))]
      .map((byte) => byte.toString(16).padStart(2, "0"))
      .join("");
    const user = {
      id: nextId(users),
      name: name.trim(),
      email,
      birthDate,
      role,
      membershipTier: 1,
      salt,
      passwordHash: await sha256Hex(salt + password),
    };
    save("users", [...users, user]);
    return toUser(user);
  },
  async changeMembership(tier) {
    const { id } = currentUser();
    if (!TIERS.includes(tier)) fail(400, "Invalid membership tier.");
    const users = load("users");
    const user = users.find((u) => u.id === id);
    user.membershipTier = tier;
    save("users", users);
    return toUser(user);
  },
};

/** @type {import("../contracts").CategoryService} */
export const categoryService = {
  list: async () =>
    load("categories")
      .filter((c) => !c.isInternal)
      .map(({ id, name }) => ({ id, name })),
};

/** @type {import("../contracts").BookService} */
export const bookService = {
  coverPresets,
  list: async () => listBooks(),
  async get(bookId) {
    return (
      listBooks().find((book) => book.id === Number(bookId)) ??
      fail(404, "Book not found.")
    );
  },
  async create(input) {
    const user = currentWriter();
    const categoryIds = validateBook(input);
    const books = load("books");
    const book = {
      id: nextId(books),
      authorId: user.id,
      title: input.title,
      coverUrl: null,
      description: input.description,
      views: 0,
      rating: 0,
      estimatedReadingHours: 1,
      isPaid: input.isPaid,
      updatedAt: new Date().toISOString(),
      categoryIds,
    };
    save("books", [...books, book]);
    return bookService.get(book.id);
  },
  async update(bookId, input) {
    const books = load("books");
    const book = ownedBook(books, bookId);
    const categoryIds = validateBook(input);
    // Internal categories are never offered to writers, so keep the ones the book has.
    const internal = load("categories")
      .filter((c) => c.isInternal && book.categoryIds.includes(c.id))
      .map((c) => c.id);
    Object.assign(book, {
      title: input.title,
      description: input.description,
      isPaid: input.isPaid,
      categoryIds: [...internal, ...categoryIds].sort((a, b) => a - b),
    });
    touch(books, book);
  },
  async remove(bookId) {
    const books = load("books");
    const book = ownedBook(books, bookId);
    save(
      "chapters",
      load("chapters").filter((c) => c.bookId !== book.id),
    );
    save(
      "books",
      books.filter((b) => b !== book),
    );
  },
  /** Takes an uploaded File (resized to a data URL) or one of `coverPresets`. */
  async uploadCover(bookId, file) {
    const books = load("books");
    const book = ownedBook(books, bookId);
    if (typeof file === "string") {
      if (!coverPresets.includes(file)) fail(400, "Unknown cover preset.");
      book.coverUrl = file;
    } else {
      if (!["image/jpeg", "image/png", "image/webp"].includes(file?.type))
        fail(400, "Only jpg, jpeg, png or webp covers are allowed.");
      book.coverUrl = await resizeCover(file);
    }
    touch(books, book);
    return book.coverUrl;
  },
  async getChapter(bookId, chapterId) {
    currentUser();
    const chapter = load("chapters").find(
      (c) => c.bookId === Number(bookId) && c.id === Number(chapterId),
    );
    return chapter ?? fail(404, "Chapter not found.");
  },
  async createChapter(bookId, input) {
    const books = load("books");
    const book = ownedBook(books, bookId);
    validateChapter(input);
    const chapters = load("chapters");
    const chapter = {
      bookId: book.id,
      id: nextId(chapters.filter((c) => c.bookId === book.id)),
      title: input.title,
      content: input.content,
    };
    save("chapters", [...chapters, chapter]);
    touch(books, book);
    return { ...chapter };
  },
  async updateChapter(bookId, chapterId, input) {
    const book = ownedBook(load("books"), bookId);
    validateChapter(input);
    const chapters = load("chapters");
    const chapter = chapters.find(
      (c) => c.bookId === book.id && c.id === Number(chapterId),
    );
    if (!chapter) fail(404, "Chapter not found.");
    Object.assign(chapter, { title: input.title, content: input.content });
    save("chapters", chapters);
  },
  async removeChapter(bookId, chapterId) {
    const book = ownedBook(load("books"), bookId);
    const chapters = load("chapters");
    const rest = chapters.filter(
      (c) => !(c.bookId === book.id && c.id === Number(chapterId)),
    );
    if (rest.length === chapters.length) fail(404, "Chapter not found.");
    save("chapters", rest);
  },
};

/** Loads every library, runs `change` on the signed-in user's one (created if missing) and saves. */
function updateLibrary(change) {
  const { id } = currentUser();
  const libraries = load("library");
  change((libraries[id] ??= { readingList: [], reads: [] }));
  save("library", libraries);
}

function existingBookId(bookId) {
  const id = Number(bookId);
  if (!load("books").some((b) => b.id === id)) fail(404, "Book not found.");
  return id;
}

/** @type {import("../contracts").LibraryService} */
export const libraryService = {
  async get() {
    const { id } = currentUser();
    const { readingList, reads } = load("library")[id] ?? {
      readingList: [],
      reads: [],
    };
    const books = listBooks();
    const byId = (bookId) => books.find((b) => b.id === bookId);
    return {
      // Books deleted since they were added or read are skipped.
      readingList: readingList.map(byId).filter(Boolean),
      currentReads: reads
        .filter((read) => byId(read.bookId))
        .map(({ bookId, chapterId }) => {
          const book = byId(bookId);
          const chapter =
            book.chapters.find((c) => c.id === chapterId) ?? book.chapters[0];
          return { book, chapterId: chapter?.id };
        }),
    };
  },
  async addToReadingList(bookId) {
    const id = existingBookId(bookId);
    updateLibrary((library) => {
      if (!library.readingList.includes(id)) library.readingList.push(id);
    });
  },
  async removeFromReadingList(bookId) {
    const id = Number(bookId);
    updateLibrary((library) => {
      library.readingList = library.readingList.filter((b) => b !== id);
    });
  },
  async markRead(bookId, chapterId) {
    const [book, chapter] = [Number(bookId), Number(chapterId)];
    if (!load("chapters").some((c) => c.bookId === book && c.id === chapter))
      fail(404, "Chapter not found.");
    updateLibrary((library) => {
      library.reads = [
        { bookId: book, chapterId: chapter },
        ...library.reads.filter((read) => read.bookId !== book),
      ];
    });
  },
};

/** Demo-only extras: quick-fill logins and the data reset (undefined in the api source). */
export const demo = {
  credentials,
  /** Clears every AbiudPad key; the next page load starts from the seed, signed out. */
  reset: clearAll,
};

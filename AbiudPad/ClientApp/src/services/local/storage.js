import { ServiceError } from "../errors";
import books from "../../data/seed/books.json";
import categories from "../../data/seed/categories.json";
import chapters from "../../data/seed/chapters.json";
import users from "../../data/seed/users.json";

// Bump the version when the seed or the stored shapes change: the new keys start from the seed.
const PREFIX = "abiudpad:";
const NAMESPACE = `${PREFIX}v1:`;
// library: per-user reading lists and reads, `{ [userId]: { readingList: bookId[], reads: { bookId, chapterId }[] } }`.
const seed = { books, categories, chapters, users, library: {} };

/** Every key the demo owns, in both storages (other sites' keys on the same origin are left alone). */
function ownKeys(storage) {
  return Object.keys(storage).filter((key) => key.startsWith(PREFIX));
}

let oldVersionsDropped = false;

/**
 * A stored collection, or a copy of its seed when it is missing or unreadable.
 * @param {"books" | "categories" | "chapters" | "users" | "library"} name
 */
export function load(name) {
  // Lazily, not at import: the api source bundles this module too and must not touch storage.
  if (!oldVersionsDropped) {
    oldVersionsDropped = true;
    for (const key of ownKeys(localStorage))
      if (!key.startsWith(NAMESPACE)) localStorage.removeItem(key);
  }
  const stored = localStorage.getItem(NAMESPACE + name);
  if (stored !== null) {
    try {
      return JSON.parse(stored);
    } catch {
      // Corrupted (edited by hand?): fall back to the seed below.
    }
  }
  return structuredClone(seed[name]);
}

/** Saves a collection. When the browser storage is full nothing is written and the old data stays. */
export function save(name, value) {
  try {
    localStorage.setItem(NAMESPACE + name, JSON.stringify(value));
  } catch (error) {
    if (error?.name !== "QuotaExceededError") throw error;
    throw new ServiceError(
      507,
      "Browser storage is full.",
      "El almacenamiento del navegador está lleno. Elimina alguna historia o portada, o restablece los datos de la demo.",
    );
  }
}

export const session = {
  get: () => Number(localStorage.getItem(`${NAMESPACE}session`)) || null,
  set: (userId) => localStorage.setItem(`${NAMESPACE}session`, userId),
  clear: () => localStorage.removeItem(`${NAMESPACE}session`),
};

/** Removes every AbiudPad key (local and session storage); the next load starts from the seed. */
export function clearAll() {
  for (const storage of [localStorage, sessionStorage])
    for (const key of ownKeys(storage)) storage.removeItem(key);
}

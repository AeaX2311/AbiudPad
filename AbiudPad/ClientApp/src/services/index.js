// Picks the data source at build time from VITE_DATA_SOURCE (default `api`; `local` is the static demo).
// To add one, create src/services/<source>/index.js exporting the services described in
// ./contracts.js and register it below.
import * as api from "./api";
import * as local from "./local";

const sources = { api, local };

const source = import.meta.env.VITE_DATA_SOURCE || "api";
// Compared to literals (not looked up in `sources`) so the build drops the unused source.
const implementation =
  source === "local" ? local : source === "api" ? api : undefined;
if (!implementation) {
  throw new Error(
    `Unknown VITE_DATA_SOURCE "${source}". Valid values: ${Object.keys(sources).join(", ")}.`,
  );
}

export const {
  authService,
  userService,
  categoryService,
  bookService,
  libraryService,
} = implementation;
/** @type {import("./contracts").Demo | undefined} Only the local source has it. */
export const demo = implementation.demo;
export { ServiceError, errorMessage } from "./errors";

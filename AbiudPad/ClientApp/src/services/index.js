// Picks the data source at build time from VITE_DATA_SOURCE (default `api`).
// To add one (Stage 6: `local`), create src/services/<source>/index.js exporting the four services
// described in ./contracts.js and register it below.
import * as api from "./api";

const sources = { api };

const source = import.meta.env.VITE_DATA_SOURCE || "api";
const implementation = sources[source];
if (!implementation) {
  throw new Error(
    `Unknown VITE_DATA_SOURCE "${source}". Valid values: ${Object.keys(sources).join(", ")}.`,
  );
}

export const { authService, userService, categoryService, bookService } =
  implementation;
export { ServiceError } from "./errors";

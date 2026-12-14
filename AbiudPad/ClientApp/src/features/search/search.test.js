import { describe, expect, it } from "vitest";
import { searchBooks } from "./search";

const books = [
  {
    id: 1,
    title: "El Faro",
    author: { name: "Valeria O." },
    categories: [{ name: "Fantasía" }],
  },
  {
    id: 2,
    title: "Mapas",
    author: { name: "Tomás R." },
    categories: [{ name: "Aventura" }],
  },
];
const ids = (query) => searchBooks(books, query).map((b) => b.id);

describe("searchBooks", () => {
  it("matches title, author and category, ignoring case and accents", () => {
    expect(ids("faro")).toEqual([1]);
    expect(ids("TOMAS")).toEqual([2]);
    expect(ids("fantasia")).toEqual([1]);
    expect(ids(" a ")).toEqual([1, 2]);
  });

  it("returns nothing for an empty query or no match", () => {
    expect(ids("  ")).toEqual([]);
    expect(ids("zzz")).toEqual([]);
  });
});

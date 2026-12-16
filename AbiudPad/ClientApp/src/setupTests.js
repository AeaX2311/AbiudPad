import "@testing-library/jest-dom/vitest";
import { afterEach } from "vitest";
import { cleanup } from "@testing-library/react";

// jsdom has no ResizeObserver; the demo bar only uses it to measure its height.
globalThis.ResizeObserver ??= class {
  observe() {}
  disconnect() {}
};

// Every test starts signed out on the seed (tests run with VITE_DATA_SOURCE=local, see vite.config.mjs).
afterEach(() => {
  cleanup();
  localStorage.clear();
  sessionStorage.clear();
});

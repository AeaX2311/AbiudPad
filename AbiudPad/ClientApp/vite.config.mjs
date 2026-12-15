import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";
import { visualizer } from "rollup-plugin-visualizer";
import { env } from "node:process";

// Backend URL when the dev server is launched by SpaProxy (`dotnet run`); falls back to the AbiudPad launch profile.
const target = env.ASPNETCORE_HTTPS_PORT
  ? `https://localhost:${env.ASPNETCORE_HTTPS_PORT}`
  : env.ASPNETCORE_URLS
    ? env.ASPNETCORE_URLS.split(";")[0]
    : "http://localhost:5001";

export default defineConfig({
  plugins: [
    react(),
    // `ANALYZE=1 npm run build` writes a treemap of the bundle (git-ignored folder).
    env.ANALYZE &&
      visualizer({
        filename: "lighthouse-reports/bundle.html",
        gzipSize: true,
      }),
  ],
  server: {
    port: 44420,
    strictPort: true,
    proxy: {
      "/api": { target, secure: false },
      // Uploaded covers are served by the backend (Uploads:CoversPath).
      "/uploads": { target, secure: false },
    },
  },
  test: {
    environment: "jsdom",
    setupFiles: "./src/setupTests.js",
    // UI tests run against the static demo's localStorage services, no backend needed.
    env: { VITE_DATA_SOURCE: "local" },
  },
});

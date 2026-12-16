# AbiudPad revamp — progress

Turn the 2023 Wattpad replica into **AbiudPad**, a zero-maintenance portfolio piece (static demo on Cloudflare Pages plus the original ASP.NET Core API mode). Branch: **`portfolio-revamp`** (created from `dev`).

The stage prompts (`STAGES.md`) were removed after Stage 11; this file is the record of the revamp.

---

## Final summary (2026-12-15)

**Achieved.** The 2023 Wattpad replica is now **AbiudPad**, an original-branded portfolio piece on `portfolio-revamp` that runs two ways: the ASP.NET Core 10 API + SQL Server (`VITE_DATA_SOURCE=api`) and a zero-backend static demo for Cloudflare Pages (`local`, localStorage + JSON seed). Secrets left tracked config, passwords are PBKDF2, every write checks role and ownership, uploads are validated; all third-party brand assets and real content were replaced; CRA → Vite and .NET 6 → .NET 10 with exact pins and zero known vulnerabilities; English code with services and DTOs on both sides; five Stage 7 features (search, author pages, linked chips, reading list and current reads, styled 404); a demo notice and one accessible "No disponible en esta demo" mechanism; entry bundle 314.5 → 147.8 kB gzip; 14 Vitest + 12 xUnit tests and a GitHub Actions workflow; an English README with architecture and ER diagrams.

**Final Lighthouse** (median of 3, mobile / desktop, Performance · Accessibility · Best Practices · SEO; details under Lighthouse results): Home 94·100·100·100 / 100·100·100·100; Book detail **89**·100·100·100 / 100·100·100·100; Reading 94·100·100·100 / 100·100·100·100; Writer's editor **87**·100·100·100 / 100·100·100·100.

**Open blockers:** 1 — mobile Performance on the book detail (89) and the editor (87), Total Blocking Time from the MUI/emotion first render; re-measure with PageSpeed Insights on the deployed URL.

**Still needs your attention** (details below): 5 rename the GitHub repository; 7 / 15 / 18 fill the placeholders (live demo URL, screenshots in `docs/screenshots/`, repository URL in `demoNotice.config.js`); 9 confirm Cloudflare accepts Node 26 on the first deploy; 10, 12, 14, 16 manual checks by hand in API mode and on a phone; 11 paid chapters are not enforced by the API; 13 first deploy (watch the console for CSP errors); 17 first CI run on GitHub; 19 API-mode seed password.

**Proposals:** approved and done: 5 (replace the carousel, Stage 9). Not scheduled, still open for your decision: 1 login rate limiting, 2 OpenAPI in Development, 3 single seed source, 4 Docker Compose for SQL Server, 6 MUI theme instead of `!important` overrides, 7 public browsing, 8 TypeScript service layer. None was dropped.

---

## Stage checklist

- [x] **Stage 0 — Planning** (this file and `STAGES.md`)
- [x] **Stage 1 — Security**
  - [x] Move JWT key and connection string out of `Wattpad/appsettings.json` (User Secrets / env vars), add placeholder example config, fix `.gitignore`
  - [x] Make `WattpadContext` take its connection string from DI configuration (it currently reads `appsettings.json` by itself, so secrets would be ignored)
  - [x] Fail fast at startup when the JWT key is missing or shorter than 32 bytes
  - [x] Record the "git history stays as is" decision in this file
  - [x] Hash passwords (PBKDF2 via `PasswordHasher<T>` from the shared framework), SQL update script that widens the column and rehashes the seed users, update `[INSERTS].sql`
  - [x] Lock down `WUsuarioController` (remove anonymous `GetAll`, remove or self-restrict `Delete`, self-only `Put` without role/membership escalation, DTO for register, never return passwords)
  - [x] Ownership checks on book and chapter write endpoints; author id from the token, not the body
  - [x] Harden `SubirImagen` (server-generated file name, extension/content/size checks, no path traversal)
  - [x] Input validation matching DB column lengths; no `e.Message` leaks; global exception handling
  - [x] Frontend review (token storage decision, XSS vectors, remove `console.log` of the password)
  - [x] `npm audit` and `dotnet list package --vulnerable`: fix in-major issues, remove unused vulnerable deps, log the rest
  - [x] Builds green, stage log entry
- [x] **Stage 2 — Branding and copyright cleanup**
  - [x] Rename product to AbiudPad in UI text, `<title>`, `manifest.json`, meta tags, favicon
  - [x] Rename `Wattpad/` → `AbiudPad/`, `Wattpad.sln`/`.csproj` → `AbiudPad.*`, namespace `Wattpad` → `AbiudPad`, `WattpadContext` → `AbiudPadContext`, DB name, `package.json` name; fix every path reference (`.vscode`, csproj, launchSettings, docs)
  - [x] Move `Wattpad/docs/` to repo-root `docs/` (unchanged content)
  - [x] Original SVG logo + favicon; replace `#ff6122` / `#e64809` / `#E81249` with an AbiudPad accent palette
  - [x] Replace every Wattpad / third-party brand image (see Findings) with original or license-free self-hosted assets
  - [x] Fictional books, chapters, authors, users, notifications and banners (frontend copy and SQL seed)
  - [x] Builds green, stage log entry
- [x] **Stage 3 — Tooling migration (CRA → Vite) and upgrades**
  - [x] Vite setup (`index.html` at root, `.js`→`.jsx` where JSX is used, `server.proxy` replacing `setupProxy.js`, port 44420)
  - [x] SpaProxy settings in `.csproj` and `launchSettings.json`; publish target uses `dist/`
  - [x] Vitest replaces react-scripts Jest; minimal ESLint flat config so `npm run lint` keeps working
  - [x] Remove unused deps; upgrade low-risk deps to current majors; exact pins; lockfile; `.nvmrc` + `engines`
  - [x] Backend to current .NET LTS (.NET 10) with exact package versions and `global.json`, or log it if the SDK is missing
  - [x] Security leftovers from Stage 1: `react-router-dom` 7 (open-redirect/ReDoS advisories are only fixed in 7.x), `AddProblemDetails()` instead of the hand-written exception handler in `Program.cs` (.NET 7+ API), remaining transitive NuGet advisories (see Findings → Dependency audit)
  - [x] Builds green, stage log entry
- [x] **Stage 4 — Backend refactor (C#)**
  - [x] English identifiers (entities, DTOs, controllers, routes, DB objects via SQL scripts), frontend calls updated in the same stage
  - [x] Thin controllers + services, DTOs, async end to end, validation, ProblemDetails, structured logging, Options pattern
  - [x] RESTful routes (ids in the route, not in custom headers), list endpoint without chapter bodies
  - [x] Cover uploads stored outside the source tree (also delete the old file when a cover is replaced)
  - [x] Leftovers from Stage 1: `Vistas`/`Estrellas` are still client-settable on book PUT; chapter id is `MAX+1` (race); login takes longer for a known e-mail than for an unknown one (timing enumeration; registration's 409 reveals e-mails anyway)
  - [x] Rename `00 - Analisis/` and `01 - Base de datos/` folders to English
  - [x] Builds green, app works end to end in API mode, stage log entry
- [x] **Stage 5 — Frontend refactor (React)**
  - [x] English file/component/hook/variable names, feature-based folders
  - [x] Service layer (`authService`, `bookService`, `categoryService`, `userService`) with `api` implementation, selected by `VITE_DATA_SOURCE`
  - [x] Auth bootstrap + role-based route guards (fixes redirect-on-refresh; also after the full reloads that login, register and book save do, a quick navigation lands on `/`), validated forms, consistent loading/error states. `EditarCapitulo` route is still `withAutorRol: false` (the server rejects non-owners since Stage 1; the UI should not show the page)
  - [x] Delete-book action for writers (backend endpoint already exists, UI does not)
  - [x] Remove hacks and dead code (hidden-link `.click()`, `window.location` reloads, state mutation, BOMs)
  - [x] Stage 4 left an adapter layer: `toLibro`/`toCapitulo`/`toUsuario`/`toCategoria` in the contexts translate the English API payloads to the Spanish shapes the components use. Rename the component fields and delete the adapters; `updateCap`/`addCap`/`deleteCap` still mutate the cached book in place (marked `shortcut:`)
  - [x] `EditarCapitulo` starts from `{}`, so React warns about an uncontrolled input becoming controlled. Editing the community book in the UI would drop its internal categories, because the form only knows the ones `GET api/categories` returns
  - [x] ESLint + Prettier configured, lint clean
  - [x] Builds green, stage log entry
- [x] **Stage 6 — Static demo mode for Cloudflare Pages**
  - [x] `local` service implementation, fictional JSON seed, namespaced versioned `localStorage`, quota handling, cover presets/resizing
  - [x] Demo reader + writer with SHA-256 hashed passwords; role checks inside the service layer
  - [x] Quick-fill buttons in the login dialog (fill, do not submit)
  - [x] "Reset demo data" with confirmation
  - [x] `public/_redirects`, `public/_headers`, `.env.production`
  - [x] `npm run build` + `npm run preview` with the backend off; Cloudflare settings recorded here
  - [x] Builds green, stage log entry
- [x] **Stage 7 — Functional improvements**
  - [x] Pick and implement 3–5 features from the inventory; record chosen/rejected with reasons
  - [x] Builds green, stage log entry
- [x] **Stage 8 — Demo notice and "not available in this demo"**
  - [x] `src/components/DemoNotice/` from the reference (CSS bug fixed, AbiudPad colors), mounted once
  - [x] Notice content in Spanish, repository link placeholder
  - [x] `DemoNoticeProvider` + `useDemoNotice()`
  - [x] One reusable, keyboard-accessible "No disponible en esta demo" mechanism wired to every remaining dead control
    - Stage 7 note: the inventory under Findings marks what Stage 7 implemented (✅). Still dead and untouched: "Votar", "Seguir", comment bubbles, share buttons, "+N more" chip, "Guía de contenido", "Reportar esta historia", library "Archivo", profile counters (still placeholders) and the rest of the table.
  - [x] Builds green, stage log entry
- [x] **Stage 9 — Performance and Lighthouse**
  - [x] Baseline Lighthouse scores recorded
  - [x] Route-level code splitting, image formats/sizes/lazy loading, self-hosted fonts with `font-display: swap`, bundle analysis
    - Stage 8 note: `/help` also scrolls sideways (~24 px at 1280 px): `.helpBanner` is `width: 98%` plus `padding: 20px`. Predates Stage 8.
    - Stage 7 note: on desktop the book detail page scrolls sideways by ~15 px: `.bookDetailHeader` is wider than the viewport (probably `100vw` including the scrollbar). Predates Stage 7.
    - Stage 6 notes: Open Sans is already self-hosted (`@fontsource-variable/open-sans`, `font-display: swap`; the build emits every unicode-range subset, browsers fetch only the ones they need). `src/services/index.js` imports both data sources statically, so every build bundles the api client and the local one with its JSON seed (~70 kB); a build-time choice (`import.meta.env` branch or dynamic import) would drop the unused one.
    - Accessibility (found in Stage 6): on narrow screens the header's login/register buttons show only an icon, and the `aria-label` sits on the (aria-hidden) SVG, so the buttons have no accessible name (`AuthDialogButton` in `features/auth/AuthDialogs.jsx`: move the label to the `Button`).
  - [x] After scores recorded; targets met or logged as blockers
  - [x] Builds green, stage log entry
- [x] **Stage 10 — Basic tests and CI**
  - [x] Vitest + RTL tests (login, quick-fill, writer CRUD in local mode, reader blocked, demo reset)
    - Stage 9 note: the login and register dialogs are now `React.lazy` (mounted on first open) and every page is lazy, so RTL tests need `await findBy…` after opening a dialog or navigating. `npm run lighthouse` needs `npm run preview` running and Edge (or `CHROME_PATH`); keep it out of CI.
  - [x] xUnit tests for backend services
  - [x] GitHub Actions workflow (lint, test, build for both; no deploy)
  - [x] Stage log entry
- [x] **Stage 11 — Documentation**
  - [x] English README (all sections listed in `STAGES.md`)
  - [x] Update other docs, final summary here
  - [x] Stage log entry

---

## Findings

Analysis done on `dev` @ `cd9a055` on 2026-12-09.

### Stack and versions

| Area | Current | Notes |
|---|---|---|
| Backend target | `net6.0` (`Wattpad/Wattpad.csproj`) | .NET 6 is out of support (Nov 2024). |
| .NET on this machine | SDK **8.0.204** only; runtimes 6.0.29, 7.0.18, 8.0.4/8.0.34, 9.0.23 | **No .NET 10 SDK.** .NET 8 left support on 2026-11-10; current LTS is .NET 10. Update 2026-12-10 (Stage 1): `dotnet` now resolves SDK **10.0.405**, so the .NET 10 SDK is installed. |
| Backend packages | `Microsoft.AspNetCore.Authentication.JwtBearer` 6.0.0, `Microsoft.AspNetCore.SpaProxy` 6.0.13, `Microsoft.EntityFrameworkCore.SqlServer` 7.0.3, `Microsoft.EntityFrameworkCore.Tools` 7.0.3 | EF Core 7 on a net6 app (version mismatch). |
| Database | SQL Server, hand-written scripts in `01 - Base de datos/` (no EF migrations) | Scripts are ANSI/Latin-1 encoded (accents show as mojibake in UTF-8 tools). |
| Frontend | CRA `react-scripts` 5.0.1, React 18.2.0, `react-router-dom` 6.10.0, `@mui/material` 5.11.12, `@mui/icons-material` 5.11.11, `@mui/base` 5.0.0-alpha.122 (only for `TextareaAutosize`), emotion 11.10.6, `react-material-ui-carousel` ^3.4.2 | All ranges are caret (`^`), not exact. `package-lock.json` (lockfile v2) is committed. |
| Node | No `.nvmrc` / `engines`. Machine: Node 26.14.0, npm 11.21.3 | |
| Tests | None (no `*.test.js`, no test project) | |
| Baseline builds | `dotnet build`: OK, 0 warnings. `npm run build`: OK, single JS chunk **287.9 kB gzip**, CSS 3.5 kB | ESLint: 18 `unicode-bom` (files saved with BOM), ~13 `react-hooks/exhaustive-deps`, `no-unused-vars`, `eqeqeq`. |

### Secrets and sensitive config in tracked files

Values are intentionally not copied here.

| File | What |
|---|---|
| `Wattpad/appsettings.json` | JWT signing key (`JWT:key`, weak: 19 bytes, below the 256-bit minimum for HS256), SQL Server connection string containing the local machine name (Trusted_Connection, no password). Issuer/audience are not secret. |
| `01 - Base de datos/[INSERTS].sql`, `Updates/2023-05-20/Agregar libro comunidad.sql` | Seed users with **plaintext passwords** and e-mail addresses; first names + initials of what look like real people (including the author). |
| Root `.gitignore` | Ends with an `appsettings.json` rule, but the file was committed before the rule, so it is still tracked (false sense of safety). |
| `Wattpad/ClientApp/.env`, `.env.development` | No secrets (`BROWSER=none` and `PORT=44420` only). |
| `Wattpad/Properties/launchSettings.json` | Ports only. |

Git history contains the same values. Per your instructions, history will not be rewritten (decision recorded in Stage 1).

**Stage 1 status (2026-12-10): fixed.** `appsettings.json` keeps only non-secret settings with empty `ConnectionStrings:DBconnection` and `JWT:key`; real values come from User Secrets (`UserSecretsId` in `Wattpad.csproj`) or environment variables (`ConnectionStrings__DBconnection`, `JWT__key`). `appsettings.Example.json` documents the shape with placeholders. `WattpadContext` is configured from DI, and `Program.cs` refuses to start when the key is missing or shorter than 32 bytes, or the connection string is missing. Seed SQL stores PBKDF2 hashes. The `.gitignore` rules for `appsettings.json` were replaced with rules for real secret files (`appsettings.*.local.json`, `secrets.json`, `*.env.local`, `.env.*.local`).

**Decision: git history is not rewritten.** The JWT key and connection string were only ever used on a local development machine (Trusted_Connection, no password; nothing deployed), and this is a demo project, so rewriting published history costs more than it protects. The old key is **retired and must never be reused** anywhere; the seed passwords are demo values for fictional accounts.

### Security issues (input for Stage 1)

**Stage 1 status (2026-12-10):** items 1–10 and 12 fixed and verified with requests against a copy of the local DB (see the Stage 1 log); 11, 13 and 14 are decisions recorded under "Security decisions" below.

1. Passwords stored and compared in plain text (`w_usuarios.contrasenia VARCHAR(50)`; `WUsuarioController.Login` compares strings in the query).
2. `GET api/WUsuario/GetAll` is anonymous and returns every user **including passwords**. Not used by the UI.
3. `POST api/WUsuario` binds the entity `WUsuario` directly (mass assignment of `IdUsuario`, `TipoUsuario`, `IdTipoMembresia`) and echoes it back with the password.
4. `PUT api/WUsuario`: any logged-in user can update any user (id from the `idUsuario` header), including role and membership (privilege escalation). It returns the entity with the password, and the frontend (`WUsuarioContext.updateUsuario`) relies on that password to log in again.
5. `DELETE api/WUsuario/{id}`: any logged-in user can delete any user (cascades to their books). Not used by the UI (`deleteUsuario` even calls it without the token).
6. Book `Put`/`Delete` and chapter `AddCapitulo`/`UpdateCapitulo`/`DeleteCapitulo`: role `A` only, **no ownership check**; `IdUsuarioAutor` comes from the request body (an author can create or edit books as someone else). The only owner check is client-side in `EditarLibro.js`. The `EditarCapitulo` route is not even role-protected (`withAutorRol: false` in `RutasProtegidas.js`).
7. `SubirImagen`: file name built from the user-supplied `title` → path traversal and overwrite; no extension, content-type or size checks; writes into `ClientApp/public/resources/portadas` (source tree) with Windows-only separators.
8. `WLibroController.Post` returns `e.Message` to the client; there is no global exception handler or ProblemDetails; `int.Parse` on headers throws 500s on bad input.
9. JWT: weak key in a tracked file, `RequireHttpsMetadata = false`, `DateTime.Now` expiry of 5 h (comment says 1 h), e-mail and date of birth in claims, membership sent as a second `Role` claim and read back by position.
10. No input validation; DB length limits (name 100, description 500, chapter title 50) surface as 500 errors.
11. Token stored in `localStorage` (readable by any XSS). No `dangerouslySetInnerHTML` anywhere; chapter text is rendered as React text, so no XSS vector was found.
12. `CrearUsuarioDialog.js` logs the whole user object, **including the password**, with `console.log`.
13. CORS: not configured (same-origin through the dev proxy), which is the correct default. No raw SQL anywhere (EF LINQ only), so no SQL injection found.
14. `npm audit`: 113 advisories (9 critical, 39 high, 56 moderate, 9 low). Almost all come from the `react-scripts` 5 toolchain (fixed by Stage 3). Direct ones: `react-router-dom` 6.10.0 (fixable in 6.x), `http-proxy-middleware` 2.0.6 (fixable in 2.x), `oidc-client` (unused, remove). `dotnet list package --vulnerable` not run yet (Stage 1).

### Security decisions (Stage 1)

- **No CORS.** The SPA calls the API same-origin (CRA dev proxy in development, files served by ASP.NET Core in production), so no cross-origin policy is needed; adding one would only widen access.
- **Token in `localStorage`, kept on purpose.** The Stage 6 static demo has no server and cannot use httpOnly cookies, and cookie auth would add CSRF handling to API mode. Mitigations: 1-hour token lifetime, no HTML injection sinks in the client (see below), and a Content-Security-Policy in Stage 6 (`public/_headers`).
- **XSS / secrets scan of the client:** `git grep` finds no `dangerouslySetInnerHTML`, `innerHTML`, `eval(` or `new Function` in `Wattpad/ClientApp/src`; `.env` and `.env.development` only hold `BROWSER=none` and `PORT=44420`; no keys or tokens in client code.
- **Token claims:** NameIdentifier, Name and two Role claims (user type, membership; Stage 4 redesigns them). E-mail and date of birth were removed: `GET api/WUsuario/GetUsuarioLogeado` now reads the user from the database (so the profile still shows the e-mail and the membership is always current) and nothing reads them from the token.
- **Book writes:** the author is always the logged-in user, and the cover file name can only be set by `SubirImagen` (body values for `idUsuarioAutor` and `portadaNombreImagen` are ignored).
- **ProblemDetails:** `AddProblemDetails()` does not exist in .NET 6, so `Program.cs` writes a bare 500 ProblemDetails (no exception message) from `UseExceptionHandler` outside Development. Model validation errors already come back as ValidationProblemDetails (`[ApiController]`). Stage 3 switches to `AddProblemDetails()`.

### Dependency audit (Stage 1, 2026-12-10)

| Check | Before | After | Notes |
|---|---|---|---|
| `npm audit` (ClientApp) | 117 (9 low, 60 moderate, 39 high, 9 critical) | 113 (9 low, 61 moderate, 35 high, 8 critical) | Re-measured before changes (113 on 2026-12-09; new advisories were published since). Removed unused `oidc-client`; `react-router-dom` 6.10.0 → 6.30.6 and `http-proxy-middleware` 2.0.6 → 2.0.12, both pinned exactly. `http-proxy-middleware` is clean; `react-router` 6.x still has advisories fixed only in 7.x (Stage 3). The rest comes from the `react-scripts` 5 toolchain (Stage 3). |
| `dotnet list package --vulnerable --include-transitive` | 8 transitive: Azure.Identity 1.6.0, Microsoft.Data.SqlClient 5.0.1, Microsoft.IdentityModel.JsonWebTokens 6.21.0, System.Drawing.Common 5.0.0, System.Formats.Asn1 5.0.0, System.IdentityModel.Tokens.Jwt 6.21.0, System.Text.Json 7.0.0 | 4 transitive: Azure.Identity 1.10.3 (moderate), Microsoft.Identity.Client 4.56.0 (low), System.Formats.Asn1 5.0.0 (high), System.Text.Json 7.0.0 (high) | Patch updates within major: JwtBearer and SpaProxy 6.0.0/6.0.13 → 6.0.36, EF Core SqlServer/Tools 7.0.3 → 7.0.20. The rest needs the .NET 10 upgrade (Stage 3). |

### Versions after Stage 3 (2026-12-10)

| Package | Before | After | Decision |
|---|---|---|---|
| Build tool | `react-scripts` 5.0.1 (CRA) | `vite` 8.4.2, `@vitejs/plugin-react` 6.3.1 | Current stable majors. |
| Tests | Jest via `react-scripts` (no tests) | `vitest` 5.1.2, `jsdom` 31.1.0, `@testing-library/jest-dom` 8.0.0, `@testing-library/react` 16.3.3, `@testing-library/dom` 10.4.2 | RTL added now because Stage 10 needs it and the smoke test renders a component. |
| Lint | `eslint` 8 + `eslint-config-react-app` | `eslint` 9.39.5, `@eslint/js` 9.39.5, `eslint-plugin-react` 7.37.5, `eslint-plugin-react-hooks` 7.1.1, `eslint-plugin-jsx-a11y` 6.10.2, `globals` 17.15.0 | **ESLint 10 rejected:** `eslint-plugin-react` and `eslint-plugin-jsx-a11y` only declare support up to ESLint 9. `globals` is needed for browser globals in a flat config. |
| `react`, `react-dom` | 18.2.0 (`^`) | 18.3.1 | **React 19 rejected:** `react-material-ui-carousel` 3.4.2 (last release May 2022) declares React `^17 \|\| ^18` and depends on MUI 5 and `framer-motion` 4. Proposal 5 (replace the carousel) unblocks React 19. |
| `@mui/material`, `@mui/icons-material` | 5.11.x (`^`) | 5.18.0 | **MUI 6–9 rejected** for the same reason (carousel peers `@mui/material ^5`; a newer MUI would install a second MUI 5 copy). |
| `@mui/base` | 5.0.0-alpha.122 | removed | `TextareaAutosize` now comes from `@mui/material`. |
| `@emotion/react`, `@emotion/styled` | 11.10.6 (`^`) | 11.14.0, 11.14.1 | Latest 11.x. |
| `react-router-dom` | 6.30.6 | 7.18.7 | Fixes the 6.x-only advisories; no v6 APIs removed in 7 are used (build, lint and the page checks pass). |
| `react-material-ui-carousel` | 3.4.2 (`^`) | 3.4.2 | Latest; unmaintained (Proposal 5). |
| `prop-types` | undeclared | not added | `TabPanel` propTypes dropped (React 19 ignores them anyway). |
| Removed | | | `http-proxy-middleware`, `jquery`, `merge`, `reactstrap`, `react-router-bootstrap`, `rimraf`, `web-vitals`, 11 `workbox-*`, `ajv`, `cross-env`, `eslint-plugin-flowtype`, `eslint-plugin-import`, `nan`, `typescript`, the CRA `overrides`/`resolutions`, `eslintConfig` and `browserslist` blocks. (`oidc-client` was already gone.) |
| Node | none | `.nvmrc` `26`, `engines.node >=26` | Node 26 is the Active LTS since October 2026 (nodejs.org index: v26.15.0 "Lithium"; `npx node@lts` does not resolve). Node 24 is in maintenance. |
| .NET | `net6.0`, JwtBearer/SpaProxy 6.0.36, EF Core 7.0.20 | `net10.0`, all four packages 10.0.16, `global.json` SDK 10.0.405 (`rollForward: latestFeature`) | EF Core aligned with the framework. `Microsoft.Bcl.Cryptography` pinned directly to 10.0.16: JwtBearer 10.0.16 still pulls 10.0.2 transitively (GHSA-jhxf-6qff-p2jg, high). |

**Audit after Stage 3:** `npm audit` **0** vulnerabilities (was 113: 9 low, 61 moderate, 35 high, 8 critical). `dotnet list package --vulnerable --include-transitive`: **none** (was 4 transitive). The machine's .NET runtime is 10.0.16, the patched release for the same advisory.

**Tooling notes**
- Vite proxies the whole `/api` prefix (`vite.config.mjs`), so new controllers no longer need a proxy entry (CLAUDE.md updated; README to follow in Stage 11).
- `package.json` has **no** `"type": "module"` on purpose: with it, Vite 8 uses Node's CommonJS interop and the CJS default exports of MUI 5 icons and the carousel arrive as objects (blank page). Config files are `.mjs` instead. Revisit when the carousel is gone and MUI is upgraded.
- The new `eslint-plugin-react-hooks` 7 adds React Compiler rules (`set-state-in-effect`, `immutability`); together with `no-unused-vars`, `no-empty` and `no-unexpected-multiline` they are set to `warn` until Stage 5. Lint: 0 errors, 53 warnings (42 before; the BOM rule is gone, the compiler rules are new).
- Bundle: one JS chunk of 296 kB gzip (288.8 kB with CRA); Vite warns about the >500 kB chunk. Code splitting is Stage 9.

### Wattpad brand assets and real content

All files under `Wattpad/ClientApp/public/` unless noted.

- **Logos and icons**: `wattpad.ico` (favicon, also in `manifest.json`), `resources/FullLogo.png` (header, `LogoFS.js`), `resources/Icon.png` (notifications), `resources/WIcon1.jpg` (profile "following"), `resources/wattpadStudiosLogo.svg`, `resources/PremiumLogo.svg`, `resources/PremiumPlusLogo.svg`.
- **Brand artwork**: `resources/BannerInfo.png`, `resources/wattpadWall.png`, `resources/wattpadStudiosPoster.png`, `resources/footer-devices.png`, `resources/HelpHeader.jpeg`, `resources/Invitar.png`, `resources/PremiumFooter.png`, `resources/topRightPortal.svg`, `resources/bottomLeftPortal.svg`.
- **Third-party trademarks**: `resources/sony.svg`, `resources/hulu.svg`, `resources/syfy.svg` (partners block in `WattpadStudiosInfo.js`).
- **Ads**: `resources/Anuncio1.png`, `Anuncio2.png`, `Anuncio3.png` (shown to "Básica" members).
- **Real story banners**: `resources/Banner-SinLimites.jpg`, `Banner-Perverso.png`, `Banner-Principe.png`, `Banner-TresMeses.jpg` with real titles/characters in `Home/ConAuth/Carrusel.js`.
- **Real covers**: 14 tracked files in `resources/portadas/` (several are fan fiction of copyrighted franchises: Steven Universe, God of War, Pokémon, Avatar). Four more exist locally but are ignored by `**/portadas/` in `Wattpad/.gitignore` (`Laxel.jpg`, `ComunnityHappenings.jpg`, plus two test uploads); `Laxel.jpg` and `ComunnityHappenings.jpg` are referenced by the seed and the UI, so a fresh clone shows broken images.
- **Real story content**: titles, descriptions and full chapter text copied from real Wattpad stories in `[INSERTS].sql`; Wattpad Corp sweepstakes rules and onboarding text (with Wattpad's postal address) in `Updates/2023-05-20/Agregar libro comunidad.sql`; author names in the seed.
- **Brand colors**: `#ff6122` (Wattpad orange; `Index.css`, `SinAuth.css`, `Libro.css`), `#e64809` (`Libro.css`, `PremiumBoton.js`), `#E81249` (Premium pink, `StyledPremiumCard.js`).
- **Brand text** (Spanish UI): `index.html` `<title>Wattpad`, `manifest.json`, `Banner.js` ("Hola, somos Wattpad", "90 millones"), `Footer.js` ("Lleva a Wattpad contigo"), `WattpadStudiosInfo.js`, `WFooterNavBar.js` ("© 2023 Wattpad"), `CrearUsuarioDialog.js` ("Unirse a Wattpad", tooltip, terms text), `IniciarSesionDialog.js` ("Iniciar sesión en Wattpad"), `InvitarUsuario.js`, `Ayuda.js` ("WATTPAD PREMIUM"), `Notificaciones.js` (real Wattpad news items, Maybelline campaign), `PerfilDetalle.js` (`aria-label="wattpad"`), real Premium prices in `CardPremium.js` / `CardPremiumPlus.js`.
- **Brand identifiers**: solution/project/namespace `Wattpad`, `WattpadContext`, DB name `Wattpad`, the `W` prefix on every entity/controller/context, `package.json` name `wattpad`, category "Wattpad" (id 16) and the "community" book (id 16) hard-coded in `MenuFS.js`, `ComunidadM.js`, `LecturasActuales.js` and filtered (ids 16–20) in `WCategoriaController`.

### Non-functional buttons and links

| Component (file) | Route | Control | What it would do |
|---|---|---|---|
| `Navbar/WFooter/WFooterNavBar.js` | all | 11 footer links (Historias pagadas, Prueba premium, Obtener la app, Idioma, Escritores, Negocio, Acerca de, Términos, Privacidad, Accesibilidad, Ayuda) | 🛈 **Stage 8:** shows not-available notice (now `<button>`s, keyboard operable) |
| `Navbar/WEncabezado/MobileScreen/ComunidadM.js` | all (mobile) | Community icon | ✅ **Stage 5:** enabled link to the community book |
| `Navbar/WEncabezado/FullScreen/MenuFS.js` | all | "Comunidad" | ✅ Works: book 16 is the community book in both seeds |
| `Home/SinAuth/SeeYourStory.js` | `/` | 3 items (películas, series, publicaciones) | 🛈 **Stage 8:** shows not-available notice (now buttons) |
| `Home/SinAuth/WattpadStudiosInfo.js` | `/` | Studios block / partner logos | Static content, not a control (Stage 2 made it fictional) |
| `Usuario/Sesion/IniciarSesionDialog.js` | dialog | "¿Olvidaste tu contraseña?" | 🛈 **Stage 8:** shows not-available notice (closes the login dialog first). The form submits with Enter since Stage 5 |
| `Autor/LinkAutor.js` | cards, detail | "by {author}" | ✅ **Stage 7:** `AuthorLink` opens `/authors/:id` (author page) |
| `Usuario/Perfil/LabelIconUsuario.js` (non-header use) | `/DetalleLibro/:id` | Author avatar/name | ✅ **Stage 7:** links to the author page |
| `Categoria/CategoriaVisorCompleto.js`, `CategoriaVisorReducido.js` | detail, lists | Category chips, "+N more" | ✅ **Stage 7:** chips open `/categories/:id` (internal categories too). "+N more": 🛈 **Stage 8:** shows not-available notice |
| `Libro/Detalle/CuerpoDetalleLibro.js` | `/DetalleLibro/:id` | "Guía de contenido", "Reportar esta historia" | 🛈 **Stage 8:** shows not-available notice |
| `Libro/Leer/BotonLeer.js` | `/DetalleLibro/:id` | "+" next to "Comenzar a leer" | ✅ **Stage 7:** adds to / removes from the reading list (local mode; api mode shows "solo en la demo estática") |
| `Libro/Agregar/AgregarALista.js` | `/LeerCapitulo/...` | "+" | ✅ **Stage 7:** same `AddToListButton` |
| `Libro/Agregar/VotarLibro.js` | `/LeerCapitulo/...` | "Votar" | 🛈 **Stage 8:** shows not-available notice |
| `Libro/Leer/ContenidoPorLineas.js` | `/LeerCapitulo/...` | Comment bubble on every paragraph | 🛈 **Stage 8:** shows not-available notice (aria-label "Comentar el párrafo N") |
| `Autor/FollowAutor.js` | `/LeerCapitulo/...` | "Seguir" | 🛈 **Stage 8:** shows not-available notice |
| `Usuario/Perfil/CompartirPerfil.js` | reading page, `/Perfil` | Facebook, Twitter, Pinterest, Tumblr, e-mail | 🛈 **Stage 8:** shows not-available notice (aria-labels "Compartir en …"). Third-party brand icons still there |
| `Usuario/Perfil/PerfilDetalle.js` | `/Perfil` | "Crear lista de lectura", "Siguiendo" avatar, "Descripción..." placeholder, counters fixed at 0 (`EncabezadoPerfil.js`) | Button and avatar: 🛈 **Stage 8:** shows not-available notice. Description and counters are static text, not controls |
| `Configuracion/Mensajes.js` | `/Mensajes` | "Nuevo mensaje" | 🛈 **Stage 8:** shows not-available notice (the dialog without a send action was removed) |
| `Configuracion/Notificaciones.js`, `Usuario/Perfil/InvitarUsuario.js` | `/Notificaciones` | Static notifications, "Invitar", Twitter / e-mail buttons | Buttons: 🛈 **Stage 8:** shows not-available notice. Notifications are static text |
| `Configuracion/Libreria/*` | `/Libreria` | "Lecturas actuales" (hard-coded book 16), "Archivo", "Listas de lectura" (empty) | ✅ **Stage 7:** "Lecturas actuales" = books the user opened, most recent first, with "Continuar leyendo" to the last chapter; "Listas de lectura" = the reading list. "Archivo": 🛈 **Stage 8:** says it is not part of the demo, with "Más información" |
| `Configuracion/Ayuda/EncabezadoAyuda.js`, `Ayuda.js` | `/Ayuda` | Search field + "Buscar", 9 topic tiles | 🛈 **Stage 8:** shows not-available notice (search is a form, Enter works; tiles are buttons) |
| `Configuracion/Configuraciones.js` | `/Configuraciones` | Static text | ✅ **Stage 6:** "Restablecer datos de la demo" (api mode: "No hay configuraciones por modificar.") |
| `Libro/Editar/Tabs/NotasTab.js` | `/EditarLibro/:id` | "Notas de la historia" tab | 🛈 **Stage 8:** says notes are not part of the demo, with "Más información" |
| `Libro/Editar/EditarLibro.js` | `/EditarLibro/:id` | Cover (`clickable={false}`) | No control is rendered (the cover is an image); changing it stays out of scope |
| `Libro/Listado/TarjetaLibroForEdit.js` | `/VerMisHistorias` | "Continuar escribiendo" | ✅ **Stage 5:** the button is a link to the editor |
| — | — | **Delete book** | ✅ **Stage 5:** delete with confirmation on the edit page |
| — | — | Search | ✅ **Stage 7:** header search box (icon on mobile) → `/search?q=` (title, author, category; case and accents ignored) |
| `Pages/NotFound.js` | `*` | Bare `<h1>` | ✅ **Stage 7:** styled 404 with "Volver al inicio" |

Working but simulated: Premium plan change (`CardPremium*.js`) and "Cancelar suscripción" (`PerfilDetalle.js`); currently broken by the re-login flow described in security issue 4.

### Bad practices and tech debt

**Backend**
- No service layer; controllers use `WattpadContext` directly with sync EF calls (`ToList`, `SaveChanges`).
- `WattpadContext.OnConfiguring` builds its own `ConfigurationBuilder` over `appsettings.json` (ignores environment, User Secrets and DI options).
- Entities used as request/response bodies; `*ForAPI` DTOs use `= null!` on nullable types; custom `Equals`/`GetHashCode` on entities; nullable `IdCapitulo` as part of a composite key.
- `GetAll` books returns every chapter's full text (payload grows with content) through nested sub-queries.
- Ids passed in custom headers (`idLibro`, `idUsuario`) instead of the route; inconsistent error bodies (`mensaje` vs `message`), `BadRequest` used for not-found.
- `AddCapitulo` computes `MAX(id)+1` (race); `Post` book calls `SaveChanges` twice.
- Membership tiers live in `w_tipos_memebresias` (typo) with `ON DELETE CASCADE` to users (deleting a tier deletes users); not mapped in EF; tier names hard-coded in the frontend.
- Unused Razor Pages (`Pages/Error.cshtml*`), `AddControllersWithViews` + conventional route although only attribute routing is used, empty `if (!IsDevelopment)` block, no HTTPS/HSTS or exception handler.
- `.vscode/launch.json` hard-codes `bin/Debug/net6.0/Wattpad.dll`. (Stage 3: now `net10.0/AbiudPad.dll`; it still has to change with every target bump.)
- `00 - Analisis/Entidades.md` is out of date; SQL scripts are ANSI encoded.

**Stage 4 status (2026-12-10): fixed.** Services + thin controllers, English entities/DTOs/routes/schema, async EF, one save per write, chapter ids under a book row lock, `categories.is_internal` instead of ids 16–20, membership FK without cascade, ProblemDetails, Options pattern, `AddControllers`/`MapControllers`, Razor Pages removed, covers outside the source tree. `Entidades.md` (now `docs/analysis/`) is still out of date (Stage 11); the SQL scripts are UTF-8 since Stage 2. Membership tiers are still not mapped in EF; their names stay hard-coded in the frontend (`getTipoMembresia`).

**Frontend**
- Unused dependencies: `jquery`, `oidc-client`, `reactstrap`, `react-router-bootstrap`, `merge`, `web-vitals`, 11 `workbox-*` packages, `ajv`, `nan`, `typescript`, `eslint-plugin-flowtype`. `prop-types` is used (`TabPanel.js`) but not declared.
- Auth race: `isAuthenticated` starts `false`, so a hard refresh on any protected route redirects to `/` (`ProtectedRoute.js`).
- Contexts mutate state in place (`updateCap`, `addCap`, `deleteCap` push/splice into book objects) and fire promises without `await`, so errors are lost and the UI does not re-render; `try/catch` around non-awaited promises in `useEffect`.
- Books are fetched once on mount; login works only because of full reloads via `window.location.href` (login, logout, register, book save).
- Hidden `<Link>` + `document.getElementById(...).click()` hacks (`BotonLeer.js`, `BotonLeerEscribir.js`).
- Precedence bug `libros?.length ?? 0 !== 0` (always truthy) in `ListadoLibros.js`, `VerMisHistorias.js`, `PerfilDetalle.js`.
- `PropiedadesLibroStack.js` shows stars as `4.5K`; "Actualizado Abril 2023" hard-coded in `ListadoCapitulos.js`.
- `AgregarLibro.js`: 3 s `setTimeout` before navigating, cover file named after the book title, duplicate-title check only on the client.
- `updateUsuario` sends the malformed content type `application/json charset=utf-8`.
- `window.matchMedia` read during render (not reactive) instead of `useMediaQuery`.
- Duplicated code: full-screen vs mobile header menus, two `TabController`s, `AgregarCapitulo`/`EditarCapitulo`, three book-card variants.
- Global CSS overrides with `!important` on every `a` and `.MuiButtonBase-root` (`Index.css`) instead of an MUI theme; can hide focus styles.
- Accessibility: forms are not `<form>` elements, `<h3>` used as field labels, icon buttons without labels (`aria-label="delete"` on the community icon), deprecated `<center>`.
- Google Fonts loaded from a CDN in `public/index.html` (runtime third-party dependency); `<base href="%PUBLIC_URL%/">` read in `index.js` for the router basename.
- 18 source files saved with a UTF-8 BOM.

**Stage 5 status (2026-12-11): fixed**, except the global `!important` overrides (Proposal 6) and the Google Fonts CDN (Stage 9). Paths in the non-functional table above are the pre-Stage 5 ones; the controls now live under `src/features/` (see the route map in the Stage 5 log).

---

## Blockers

Format: **Stage N — what failed** · attempts (up to 3) · suggested next step.

1. **Stage 9 — mobile Performance below 90 on the book detail (89) and the writer's book editor (87).** Accessibility, Best Practices and SEO are 100 and desktop Performance is 100 on all four pages; home and reading are 94 on mobile. Both misses come from Total Blocking Time (360 and 490 ms, metric scores 0.72 and 0.59): the first render of React + MUI/emotion (style serialization and insertion, layout) under Lighthouse's 4× CPU slowdown. LCP, CLS, FCP and Speed Index score 0.9–1. Attempts: (1) less JavaScript: carousel dependency removed, every page lazy, auth dialogs lazy, unused data source dropped (entry 314.5 → 147.8 kB gzip); gained +6 and +2 like-for-like. (2) The CPU profile's top function on the editor was MUI `TextareaAutosize` (forced layouts, ~210 ms self time); replaced it with a native `field-sizing: content` textarea and A/B-tested it with Lighthouse: no difference beyond noise (81/80 vs 89/80), so reverted. (3) Rendered the first screen inside `startTransition` so React time-slices it; an interleaved A/B of the long-task total showed no consistent gain, so reverted. Memoization was not tried: the profile shows first-mount cost, not re-renders. **Next step**: run PageSpeed Insights on the deployed Cloudflare URL (standardized hardware; these two pages are within the ±5 noise seen here), or, if they still miss there, the real fix is a smaller styling runtime (MUI v6/v7 or fewer `sx`/styled components on these pages), which is a larger refactor than this stage.

---

## Needs your attention

1. ~~Install the .NET 10 SDK before Stage 3.~~ Done: on 2026-12-10 `dotnet` resolves SDK 10.0.405.
2. **Local database and secrets after Stage 1.**
   - ~~Run the Stage 1 password update script.~~ No longer needed: the update scripts were folded into the base scripts (see item 8); recreating the DB gives hashed passwords.
   - **User Secrets** are already set on this machine (a new random JWT key and your local connection string). On another machine, from `AbiudPad/`:
     ```
     dotnet user-secrets set "JWT:key" "<random value of at least 32 bytes, e.g. output of: openssl rand -hex 32>"
     dotnet user-secrets set "ConnectionStrings:DBconnection" "Server=<your-sql-server>;Database=AbiudPad;TrustServerCertificate=True;Trusted_Connection=True;"
     ```
     Or set the environment variables `JWT__key` and `ConnectionStrings__DBconnection`. Without them the app stops at startup with a message saying what is missing.
   - Tokens issued before Stage 1 are invalid (new key): log out and in again if the browser still holds an old one.
3. ~~**Reference file location.**~~ Done; the reference file was deleted after Stage 8 was implemented.
4. ~~**`CLAUDE.md`** will be out of date after Stages 2–5.~~ Done: Stage 11 rewrote its commands and frontend architecture.
5. **GitHub repository name** (`ProyectoWattpad`) contains the trademark. Consider renaming it on GitHub (your action); the README and the demo notice will use a placeholder URL.
6. **Real people in seed data.** The seed has names that look like real people (including yours). Stage 2 replaces them; git history keeps them.
7. Placeholders you will fill in later: repository URL (Stage 8), live demo URL and screenshots (Stage 11).
8. ~~**Local database after Stage 2.**~~ Done (2026-12-15): the DB is `AbiudPad` and the leftover covers are gone. Original note: The `Updates/` scripts were folded into the two base scripts (a fresh install is now create + inserts) and deleted, together with your rename script. Recreate the DB (this drops all its data, including users you created by hand):
   ```
   sqlcmd -S AEAXPC -E -C -Q "DROP DATABASE AbiudPad"
   sqlcmd -S AEAXPC -E -C -b -f 65001 -i "database/create-schema.sql"
   sqlcmd -S AEAXPC -E -C -b -f 65001 -i "database/seed.sql"
   ```
   `-f 65001` matters: the scripts are UTF-8 without BOM, and without it accents are misread. Then point your User Secret at the new name (it still says `Database=Wattpad`), from `AbiudPad/`:
   `dotnet user-secrets set "ConnectionStrings:DBconnection" "Server=AEAXPC;Database=AbiudPad;TrustServerCertificate=True;Trusted_Connection=True;"`
   Seed logins are `valeria@abiudpad.example` … `comunidad@abiudpad.example` with the same demo password as before.
   - Local leftovers you can delete (ignored, never committed): `AbiudPad/ClientApp/public/resources/portadas/Laxel.jpg`, `ComunnityHappenings.jpg`, `Historia de prueba.jpg`, `Libro de prueba.jpg`.
9. **Node 26 on Cloudflare Pages.** `AbiudPad/ClientApp/.nvmrc` pins Node 26 (current Active LTS). Stage 6 must confirm the Pages build image accepts it (set the Pages root directory to `AbiudPad/ClientApp` so it reads that `.nvmrc`); if not, use `NODE_VERSION` or drop to 24.
10. ~~**Local database and covers after Stage 4.**~~ Done (2026-12-15): the local `AbiudPad` DB has the English schema and the migration script was deleted. Original note: The API now expects the English schema. Either migrate your `AbiudPad` DB in place (keeps your data; idempotent, safe to run twice):
    ```
    sqlcmd -S AEAXPC -E -C -b -f 65001 -i "database/updates/2026-12-10/rename-schema-to-english.sql"
    ```
    or recreate it with the commands in item 8 (paths are now `database/create-schema.sql` and `database/seed.sql`). Then:
    - **Log out and in again**: old tokens carry the role `A`, which no longer passes `[Authorize(Roles = "Writer")]`.
    - **Covers you uploaded before Stage 4** (jpg/png/webp in `AbiudPad/ClientApp/public/resources/portadas/`) must move to `AbiudPad/App_Data/covers/` (the new `Uploads:CoversPath`, ignored by git), or those books show a broken cover. From the repo root in Git Bash: `mkdir -p AbiudPad/App_Data/covers && find AbiudPad/ClientApp/public/resources/portadas -maxdepth 1 -type f ! -name '*.svg' -exec mv {} AbiudPad/App_Data/covers/ \;`
    - **Manual check in the browser** (`cd AbiudPad && dotnet run`): I clicked through everything below on a copy of the DB with headless Edge, but not on your DB and not on a phone-sized window. As a reader: sign up, log in, list (`/Libros/1`), book detail, read a free chapter, "Continuar siguiente parte", a paid chapter shows the Premium prompt, change plan on `/Premium` and the paid chapter opens, no "Escribir" in the header. As a writer: create a book with a cover, add two chapters, edit a chapter (its text loads), delete a chapter, edit the book, check "Mis historias" and the detail page cover. Book deletion has no UI yet (Stage 5); `curl -X DELETE http://localhost:<port>/api/books/<id> -H "Authorization: Bearer <token>"` returns 204 and removes the cover file.

---

11. **Paid chapters are only hidden by the UI.** `GET api/books/{id}/chapters/{chapterId}` returns the content of a paid book to any signed-in user; the reading page just does not show it below Premium+ (marked `shortcut:` in `ReadChapterPage.jsx`). Candidate for Stage 7 (backend check on the membership claim).
12. **Manual check after Stage 5** (`cd AbiudPad && dotnet run`): I clicked through the flows listed in the Stage 5 log with headless Edge against a temporary copy of the schema (`AbiudPadStage5`, dropped afterwards), but not on your DB and not by hand. Worth a quick look: open a header menu with the keyboard (Tab, Enter, arrows), the register dialog on a phone-sized window, and editing the community book as `comunidad@abiudpad.example` (its internal categories now survive a save).

13. **Static demo (Stage 6).**
    - **Demo logins** (local mode only; the seed stores salted SHA-256 hashes): reader `lector@abiudpad.example` / `lector123` (Lucía F.), writer `escritora@abiudpad.example` / `escritora123` (Valeria O., owns the 4 paid seed books). The login dialog's "Iniciar sesión como lector/escritor" buttons fill these in. The other seed authors exist as data only and cannot sign in locally.
    - **Cloudflare Pages settings** (Dashboard → Workers & Pages → Create → Pages → connect the GitHub repo):
      | Setting | Value |
      |---|---|
      | Production branch | your choice (`main` after merging, or `portfolio-revamp` to preview it now) |
      | Framework preset | None |
      | Root directory | `AbiudPad/ClientApp` |
      | Build command | `npm run build` |
      | Build output directory | `dist` |
      | Node version | read from `AbiudPad/ClientApp/.nvmrc` (26). If the build image rejects it, set env var `NODE_VERSION=24` (and relax `engines` in `package.json`) — see item 9, not verified without a real deploy |
      | Env vars | none: `VITE_DATA_SOURCE=local` comes from the tracked `.env.production` |
      `public/_redirects` (SPA fallback) and `public/_headers` (CSP and security headers, immutable cache for `/assets/*`) are copied into `dist` and applied by Pages.
    - **API-mode production build**: `dotnet publish` already builds the SPA in api mode (the csproj passes `VITE_DATA_SOURCE=api` to `npm run build`). For a standalone `npm run build` in api mode, create `AbiudPad/ClientApp/.env.production.local` (git-ignored) with `VITE_DATA_SOURCE=api`.
    - **Manual check**: I clicked through the flows in the Stage 6 log with headless Edge on `npm run preview` and on `wrangler pages dev dist` (Cloudflare's local emulator, applies `_headers`), not by hand and not on a real Pages deploy. After the first deploy, open the browser console on the live URL once and confirm there are no CSP errors.

14. **Manual check after Stage 7.** Local mode was checked headless (Stage 7 log). In API mode (`cd AbiudPad && dotnet run`) take a quick look: header search, an author page, a category chip, and the "+" button, which should show "Las listas de lectura solo están disponibles en la demo estática." (by design: reading lists exist only in the static demo; say if you want a backend table + endpoints instead).

15. **Repository URL placeholder (Stage 8).** The demo dialog's "Ver el repositorio" link points to `https://github.com/USUARIO/abiudpad`. Replace `repository.url` in `AbiudPad/ClientApp/src/components/DemoNotice/demoNotice.config.js` with the real URL (after renaming the GitHub repository, item 5).
16. **Manual check after Stage 8.** Checked headless on `npm run preview` (Stage 8 log). Worth a look by hand: the bar and the dialog on your phone, and one "No disponible en esta demo" with a screen reader (the message lives in an always-mounted `role="status"` region; the snackbar itself is visual only).
17. **First CI run (Stage 10).** `.github/workflows/ci.yml` was validated locally but has never run on GitHub. After pushing `portfolio-revamp`, open the Actions tab and check both jobs (`frontend`, `backend`) are green. If the repository restricts actions to an allow-list, allow `actions/checkout`, `actions/setup-node` and `actions/setup-dotnet`.
18. **README placeholders (Stage 11).** `README.md` has `<LIVE_DEMO_URL>` and six screenshot paths in `docs/screenshots/` (`home.png`, `book-detail.png`, `reading.png`, `editor.png`, `search.png`, `mobile.png`); the folder does not exist yet. Add the images (or remove the rows you do not want) after deploying.
19. **API-mode seed password (Stage 11).** The README tells API-mode users to register, because the password of the SQL seed users (`valeria@abiudpad.example` …) is not written anywhere in the repo (only PBKDF2 hashes). If you want reviewers to sign in as a seed user in API mode, add the password to the README's "API mode" section.

---

## Proposals (not scheduled — approve or drop)

1. **Login rate limiting** with the built-in ASP.NET Core rate limiter (no new package) after the .NET 10 upgrade. Cheap security signal.
2. **OpenAPI document in Development** using the built-in .NET 10 OpenAPI support. Shows the API surface to reviewers.
3. **Single seed source**: generate both the SQL seed and the Stage 6 JSON seed from one file, so API mode and static mode show the same fictional content.
4. **Docker Compose for SQL Server** so anyone can run API mode without a local SQL Server install.
5. ~~**Replace `react-material-ui-carousel`**~~ Approved and done in Stage 9: the bundle analysis showed it pulled all of `@mui/material` into the bundle.
6. **MUI theme instead of global `!important` overrides**, keeping the same look. Fixes focus styles and makes the AbiudPad palette one object.
7. **Public browsing**: let visitors read book details and chapters without logging in (as Wattpad does), keeping writing behind login. Better first impression for recruiters.
8. **TypeScript migration** of the service layer only (contracts as types). Not needed for the demo; would be a portfolio signal.

---

## Lighthouse results

Lighthouse 13.8.0 (`npm run lighthouse -- <label>` in `AbiudPad/ClientApp`, reports in the git-ignored `lighthouse-reports/`), headless Edge 159, `npm run preview` in local mode, cold HTTP cache; signed in as the demo writer for every page except Home (logged out). URLs: `/`, `/books/1`, `/read/1/1`, `/write/1`. Cells are Performance / Accessibility / Best Practices / SEO.

| Page | Device | Before | After |
|---|---|---|---|
| Home | Mobile | 93 / 93 / 100 / 92 | 94 / 100 / 100 / 100 |
| Home | Desktop | 99 / 98 / 100 / 92 | 100 / 100 / 100 / 100 |
| Book detail | Mobile | 81 / 97 / 100 / 92 | **89** / 100 / 100 / 100 |
| Book detail | Desktop | 100 / 97 / 100 / 92 | 100 / 100 / 100 / 100 |
| Reading page | Mobile | 93 / 98 / 100 / 92 | 94 / 100 / 100 / 100 |
| Reading page | Desktop | 100 / 98 / 100 / 92 | 100 / 100 / 100 / 100 |
| Writer's book editor | Mobile | 90 / 99 / 100 / 91 | **87** / 100 / 100 / 100 |
| Writer's book editor | Desktop | 100 / 99 / 100 / 92 | 100 / 100 / 100 / 100 |

- **Before** = single runs at the start of Stage 9 (`034c17d`). **After** = median of 3 runs (`npm run lighthouse -- after`). Bold = below target (see Blockers).
- **Same-method baseline**: `034c17d` re-measured right after the final run, also median of 3 (built in a temporary worktree): mobile Performance home 93, detail 83, reading 87, editor 85 (desktop 100; Accessibility/BP/SEO as in Before). So the like-for-like mobile gains are +1, +6, +7 and +2.
- **Noise**: Lighthouse's CPU benchmark index on this machine ranged from about 1100 to 1850 during the session, and the same build scored anywhere from 80 to 89 on the editor. Treat ±5 points on mobile Performance as noise; that is why the script keeps the median.
- **Bundle**: one chunk of 996 kB / 314.5 kB gzip at the start of Stage 9 (287.9 kB at Stage 0, before Stages 6–8 added code) → entry chunk 451.8 kB / **147.8 kB gzip** plus 46 lazy chunks (215.8 kB gzip for all JS). JS a page actually downloads: 312.5 kB → 153–173 kB; everything a page downloads: 372–381 kB → 221–231 kB. No more chunk-size warning.
- **What made the difference**: (1) removing `react-material-ui-carousel` (it pulled all of `@mui/material` through a CommonJS `require` of the barrel; −124 kB gzip alone); (2) lazy routes and auth dialogs plus dropping the unused data source (−43 kB gzip); (3) `<main>`, heading order, button name and `robots.txt` took Accessibility and SEO to 100. The CLS fixes (header placeholder, Suspense boundaries) were needed only because of (2).

---

## Stage log

### Stage 0 — Planning (2026-12-09)
- Read the whole tracked codebase (backend, frontend, SQL, config) and ran baseline builds (both green) and `npm audit`.
- Created branch `portfolio-revamp` from `dev`, wrote `PROGRESS.md` and `STAGES.md`, committed them with `Wattpad/docs/reference/demo-notice.txt` (unchanged).
- Stage order kept as requested. Dependencies found and handled inside the stages: Stage 1 must also fix `WattpadContext` configuration (otherwise secrets cannot leave `appsettings.json`); Stage 1 must enforce a ≥ 32-byte JWT key (newer JwtBearer versions used in Stage 3 reject short keys); delete-book UI is added in Stage 5 because Stages 6 and 10 need full CRUD.
- Next: **Stage 1 — Security**.

### Stage 1 — Security (2026-12-10)
- **Secrets:** JWT key and connection string removed from `Wattpad/appsettings.json` (empty placeholders), `appsettings.Example.json` added, `UserSecretsId` added, `WattpadContext` configured from DI (`OnConfiguring` and the private `ConfigurationBuilder` removed), fail-fast in `Program.cs` for a missing/short key and a missing connection string. `.gitignore` rules for `appsettings.json` replaced with rules for real secret files. History not rewritten (decision in Findings).
- **Passwords:** `PasswordHasher<WUsuario>` (PBKDF2). Register hashes; login looks up by e-mail, verifies, returns the same 401 for unknown e-mail and wrong password, rehashes on `SuccessRehashNeeded`. New script `01 - Base de datos/Updates/2026-12-10/Hashear contrasenias.sql`; `[INSERTS].sql`, `Updates/2023-05-20/Agregar libro comunidad.sql` and `[CREAR BD Y TABLAS].sql` (column now `VARCHAR(255)`, so a fresh install accepts the hashes) updated; EF `HasMaxLength(255)`. Hashes were generated once with a throwaway console app (not committed).
- **Users API:** `GET GetAll` and `DELETE {id}` removed (and the unused `deleteUsuario` in the client). Register takes `WRegistroUsuarioForAPI` (role allow-list `L`/`A`, membership always 1) and returns `WUsuarioResponse` (never the password). `PUT` updates only the caller (id from the token), cannot change the user type, keeps the membership change (1–3) and returns a new token; the client stores it instead of logging in again with the password. `GetUsuarioLogeado` reads the user from the DB. Token: `DateTime.UtcNow`, 1 hour, no e-mail/birth-date claims.
- **Books API:** author from the token on `Post`; ownership check (404/403) on `Put`, `Delete`, `AddCapitulo`, `UpdateCapitulo`, `DeleteCapitulo` and `SubirImagen`; `idLibro` header parsed with `TryParse` (400). `SubirImagen`: role `A`, owner only, 2 MB limit (`RequestSizeLimit` + length check), extension allow-list (jpg/jpeg/png/webp) with matching content type, magic-byte check, GUID file name, `Path.Combine` + containment check; it stores the name on the book and returns it. `AgregarLibro.js` now uploads the cover after creating the book, with the new id. `e.Message` no longer returned.
- **Validation and errors:** DataAnnotations on request DTOs (book name 100, description 500, cover 200, chapter title 50, user name 100, e-mail 200 + format, password 6–100). `WCapituloForAPI.Contenido` became optional: it was implicitly required, so deleting a chapter (the client sends empty content) was rejected. Bare ProblemDetails for unhandled errors and HSTS outside Development; `RequireHttpsMetadata` only outside Development. No CORS (decision in Findings).
- **Frontend:** removed the `console.log` that printed the password; `updateUsuario` uses the returned token and the default content type; XSS/secrets scan clean; token storage decision recorded.
- **Dependencies:** see Findings → Dependency audit (npm 117 → 113, NuGet vulnerable transitive 8 → 4; the rest needs majors, logged for Stage 3).
- **Verification:** `dotnet build` 0 warnings (besides the net6.0 EOL notice from the .NET 10 SDK), `npm run lint` 0 errors / 42 warnings (all pre-existing: BOMs, hook deps, `eqeqeq`), `npm run build` OK (288.8 kB gzip, +0.8 kB from the router patch). Startup refused with no key, a short key and no connection string. On a temporary copy of the local DB with the update script applied: seed login OK, wrong password and unknown e-mail both 401 with the same body; removed endpoints 404; register ignores `idTipoMembresia`/`idUsuario`, rejects role `X` and short passwords (400), duplicate e-mail 409; a reader's `PUT` with `idUsuario: 1` header and `tipoUsuario: "A"` only changed their own membership and stayed `L`; membership 9 rejected; an author got 403 on another author's book and chapters (PUT, DELETE, AddCapitulo, UpdateCapitulo, DeleteCapitulo, SubirImagen); bad `idLibro` header 400; a book posted with someone else's `idUsuarioAutor` was saved under the caller; uploads: PNG and WebP OK (GUID names), text renamed `.png` 400, PNG declared as JPEG 400, SVG 400, 3 MB 400, `../../../evil.png` saved as a GUID inside `portadas/`. Production mode returns `{"type":…,"title":"An error occurred while processing your request.","status":500}` with no exception text. The CRA dev server proxied `/api/*` correctly with `http-proxy-middleware` 2.0.12. Test uploads, the DB copy and its backup file were removed. The UI itself was not clicked through in a browser.
- Next: **Stage 2 — Branding and copyright cleanup**.

### Stage 2 — Branding and copyright cleanup (2026-12-10)
- **Renames** (paths now under `AbiudPad/`): pure-rename commit `Wattpad/` → `AbiudPad/`, `Wattpad.sln`/`.csproj` → `AbiudPad.*`, `WattpadContext.cs` → `AbiudPadContext.cs` (`git diff -M` shows 184 R100 entries), then namespace/usings, `AbiudPadContext`, `.sln` project entry, `.vscode` launch/tasks, launch profile `AbiudPad`, `package.json`/lockfile name `abiudpad`, DB name `AbiudPad` in every SQL script and in `appsettings.Example.json`, CLAUDE.md paths. `SpaRoot` (`ClientApp\`) needed no change. `docs/` was already moved by you in `eb073dc` (pure rename, verified). The Stage 1 password script now matches seed users by id. `W` prefix kept (Stage 4/5). Component `WattpadStudiosInfo.js` renamed to `AbiudPadStudiosInfo.js` (brand, not a Spanish-identifier change).
- **Identity:** original SVG logo (open book on an indigo rounded square + "AbiudPad" wordmark) in the header, `favicon.svg`, `favicon-32.png`, `apple-touch-icon.png` (rasterized with headless Edge), manifest and `index.html` (title, theme-color `#3949ab`, meta description with the origin statement). `wattpad.ico` deleted.
- **Palette** (`:root` in `Index.css`): `--ap-accent #3949ab`, `--ap-accent-hover #283593`, `--ap-premium #8e24aa`, `--ap-premium-light #ce93d8`, `--ap-premium-dark #3c1053`, `--ap-premium-soft #f3e5f5`. Contrast on white 7.7 / 10.4 / 7.0:1. Besides the listed hexes, also replaced Wattpad's teal `#00b2b2` (progress bar, invite box), help-center coral `#ff4b46` (`Common.css`) and the Premium page purple/peach (`#2a1c60`, `#ffd9ca`).
- **Artwork:** all listed images replaced by original SVGs generated for this stage, same size/aspect (logo, icon, studios logo/poster, Premium logos, home banner art, home wall, devices, help header, invite, Premium background, corner shapes, 3 house ads, 4 carousel banners, 16 covers). No third-party images, so `docs/ASSETS.md` was not needed. Partner logos removed; the studios block is a fictional "AbiudPad Studios" with text placeholders (Cine / Series / Audiolibros) in the same row.
- **Content:** 15 fictional books with short original Spanish chapters (42 chapters, same counts as before), fictional authors on `@abiudpad.example`, community book "Comunidad AbiudPad" (3 fictional announcements, no sweepstakes or addresses), category 16 "AbiudPad". Same ids, stats, author per book and categories; Stage 1 hashes kept. SQL files are UTF-8. Seed covers are tracked SVGs; `.gitignore` now ignores only `portadas/*` except `*.svg` (uploads are jpg/png/webp with GUID names, SVG is rejected by `SubirImagen`). Frontend copy, alt texts, notifications, carousel and prices (`$49` / `$79` MXN) updated.
- **Share buttons** (`CompartirPerfil.js`): kept the MUI brand icons and their colors; they read as ordinary share affordances (nominative use), not endorsements.
- **Remaining `git grep -i wattpad` hits** (all allowed): the origin statement in `public/index.html` (meta description), `public/manifest.json` (description), `README.md` and `CLAUDE.md`; plus `PROGRESS.md`, `STAGES.md`, `docs/reference/demo-notice.txt`. No hits for `wp.com`, the old hexes or Sony/Hulu/Syfy.
- **Verification:** `dotnet build` 0 errors (only the net6.0 EOL warning); `npm run lint` 0 errors / 42 warnings (unchanged); `npm run build` OK. Seed tested on a temporary DB (`AbiudPadSeedTest`, all 5 scripts + the password script, exit 0): 10 users, 16 books, 45 chapters, 20 categories, 66 relations, accents correct; DB dropped afterwards. `dotnet run` against it started the SPA through SpaProxy (SpaRoot correct); screenshots via headless Edge of home (logged out/in, mobile), book detail, reading page, profile, Premium, help, notifications and the community book: same layout as before, new assets render, no broken images. Your `AbiudPad` DB was not touched.
- Next: **Stage 3 — Tooling migration (CRA → Vite) and upgrades**.
- **Follow-up (owner request):** the four `Updates/` scripts were folded into `[CREAR BD Y TABLAS].sql` (membership table and `id_tipo_membresia` FK on users, `es_historia_pagada` on books) and `[INSERTS].sql` (membership tiers, paid flag for author 1's books, community book appended at the end so ids 10/16/16–20 hold), then deleted with the untracked rename script. The password script is unnecessary because the seed already holds hashes and the column is `VARCHAR(255)`. A fresh install on a temporary DB gave the same result as the old multi-script install (3 tiers, 10 users, 16 books, 3 paid, 45 chapters, 20 categories, 66 relations); dropped afterwards. Schema changes from now on go into the base scripts (no `Updates/` folder; later stage prompts that mention it should edit the base scripts instead).

### Stage 3 — Tooling migration and upgrades (2026-12-10)
- **Vite:** files containing JSX renamed `.js` → `.jsx` in a pure-rename commit (96 files; `FechasData.js` and `AuthenticatedRequest.js` stay `.js`). `index.html` moved to `AbiudPad/ClientApp/` (no `%PUBLIC_URL%`, no `<base>`, module script `/src/index.jsx`), `BrowserRouter` without basename, `setupProxy.js` replaced by `server.proxy` for `/api` (same target logic, fallback `http://localhost:5001`, `secure: false`), port 44420 `strictPort`, `.env`/`.env.development` deleted, no `REACT_APP_` usages existed, CSS asset URLs now `/resources/...`. Scripts `dev`/`build`/`preview`/`lint`/`test`. csproj: `SpaProxyLaunchCommand` `npm run dev`, publish copies `dist/`, restores use `npm ci`. `.gitignore` ignores `/dist`.
- **Tests and lint:** Vitest (jsdom, jest-dom setup in `src/setupTests.js`) with one smoke test (`TabPanel.test.jsx`). Minimal flat config `eslint.config.mjs`.
- **Dependencies and backend:** see Findings → Versions after Stage 3 (version table, rejected upgrades, audit counts). Backend on `net10.0` with `global.json`; `AddProblemDetails()` + `UseExceptionHandler()` replace the hand-written 500 handler (Stage 1 leftover); CA2022 fixed in the cover magic-byte check (`ReadAtLeastAsync`, a short read used to leave part of the header unread). No other breaking changes surfaced.
- **Verification:** `npm ci` from an empty `node_modules`, `npm run build`, `npm run lint` (0 errors), `npm test` (1 passed); `dotnet build` 0 warnings, 0 errors. `dotnet run` (AbiudPad profile, local DB): SpaProxy started Vite on 44420 and redirected `/` there; through the Vite proxy a seed login returned a token, `GET /api/WLibro/GetAll` with it returned the 16 books, without it 401, categories 200. Headless Edge: logged-out home renders with backgrounds, icons and carousel on the dev server and on `vite preview` (production build). The logged-in pages were not clicked through in a browser.
- `git grep` finds no `react-scripts`, `setupProxy`, `REACT_APP_` or `%PUBLIC_URL%` outside the docs; no `^`/`~` in `package.json`.
- Next: **Stage 4 — Backend refactor (C#)**.

### Stage 4 — Backend refactor (2026-12-10)
- **Paths:** `00 - Analisis/` → `docs/analysis/`, `01 - Base de datos/` → `database/` with the scripts renamed to `create-schema.sql` and `seed.sql` (pure `git mv`); CLAUDE.md updated. The `Updates/` folder no longer existed (Stage 2 folded it), so the new script lives in `database/updates/2026-12-10/`.
- **Schema (SQL scripts, no EF migrations — nothing forced them):** tables `membership_tiers` (typo fixed), `users`, `categories`, `books`, `book_categories`, `chapters`; English snake_case columns; constraints `PK_*`/`FK_<table>_<table>`/`DF_<table>_<column>`; role values `Writer`/`Reader` (`VARCHAR(10)`); the users → tiers FK has no cascade any more; new `categories.is_internal` (ids 16–20). `rename-schema-to-english.sql` is idempotent and transactional. Verified on temporary databases: old scripts + update script (run twice) and the new scripts give identical schemas (columns and order, constraint names, FK actions, defaults) and identical data checksums; the update on a fresh new-schema DB is a no-op.
- **Backend:** `Auth/` (roles, membership tiers, claim names, `CurrentUser`), `Options/` (`JwtOptions`, `UploadOptions`, `ValidateDataAnnotations` + `ValidateOnStart`; a missing/short key, an empty covers path stop startup with a message), `Entities/`, `Data/AbiudPadContext.cs`, `Dtos/` (records), `Services/` (`AuthService`, `UserService`, `BookService` with chapters and covers, `CategoryService`, concrete classes, no interfaces), `Errors/` (`ProblemException` + `IExceptionHandler`), five thin controllers. Routes exactly as the stage prompt lists them; no custom id headers. Role + ownership are enforced in `BookService` (the `[Authorize(Roles)]` attributes stay as a first gate). Book list returns summaries (`coverUrl`, author, categories, chapter ids/titles); content comes from `GET api/books/{id}/chapters/{chapterId}`.
- **Decisions:** business errors are exceptions mapped to ProblemDetails by one handler (keeps controllers to one line; .NET 10 does not log handled exceptions). Chapter ids stay per book because the SPA routes use them (`/LeerCapitulo/:idLibro/:idCapitulo`); `AddChapterAsync` first runs `UPDATE books SET updated_at` inside a transaction, which holds the book row lock until commit, then takes `MAX+1`. Simpler than an identity key + order column and correct: 10 parallel requests got ids 3–12. `coverUrl` is derived from the stored file name: `.svg` = seed cover in `ClientApp/public/resources/portadas`, anything else = upload under `/uploads/covers` (uploads cannot be SVG). Login verifies against a dummy hash for unknown e-mails (equal cost). `BirthDate` is `DateOnly`.
- **SPA (minimal):** the contexts call the new routes and map the English payloads to the existing Spanish component shapes (Stage 5 removes the adapters); `ROLES` constant in `WUsuarioContext`; covers use the API URL; reading/editing pages fetch chapter content; saves await the API before navigating; `findNextCap` follows list order (ids can have gaps after a delete); `updateUsuario` removed (its only caller, the plan change, uses `PUT api/users/me/membership`); Vite proxies `/uploads`. **Regression fixed from Stage 3:** the fetch wrapper used a relative `api/` prefix that only worked with CRA's `<base>` tag, so every call from a nested route (`/AgregarCapitulo/5`, `/EditarLibro/5`...) hit `/AgregarCapitulo/api/...`; it is `/api` now.
- **Verification:** `dotnet build` 0 warnings, 0 errors; `npm run lint` 0 errors / 45 warnings (53 before); `npm run build` OK; `npm test` 1 passed. Against a temporary DB: curl over every endpoint (201/204/400 validation/401/403 owner and role/404/409, views and rating ignored on PUT, internal and unknown categories 400, uploads: PNG OK, fake PNG and SVG 400, other writer 403, replaced and deleted covers removed from disk, `nosniff` on served covers, old routes 404) and a headless-Edge click-through of the real SPA through the Vite proxy: register a writer, auto login, list, create a paid book with a cover (cover loads via `/uploads`), add two chapters, edit a chapter, paid chapter hidden for Basic, plan change to Premium+ from `/Premium`, read + "next part", delete a chapter, edit the book, detail page, "Mis historias", wrong-password message and login. Temporary DBs dropped; your `AbiudPad` DB was not touched (see Needs your attention 10). Not clicked: reader-only UI, mobile header.
- Next: **Stage 5 — Frontend refactor (React)**.

### Stage 5 — Frontend refactor (2026-12-11)
- **Structure:** `src/app` (`App`, `AppRoutes`, `guards`, `NotFoundPage`), `src/features/{auth,books,reading,writing,profile,library,help,premium,home,settings}`, `src/components` (shared: `Alert`, `ConfirmDialog`, `PageState` with `PageSkeleton`/`ErrorState`/`EmptyState`, `TabbedPanels` + `TabPanel`, `LabelIconButton`, `DarkTooltip`, `layout/{Header,Footer,NavMenu,UserMenu}`), `src/services`, `src/hooks`, `src/styles` (all CSS, imported once in `index.jsx`). Files were moved with `git mv` where one old file maps to one new file. English file, component, variable and CSS class names; UI text unchanged. Merged: desktop/mobile header (one `Header`, one generic `NavMenu` for the read/write/account menus), the two tab controllers (`TabbedPanels`), create/edit chapter (`ChapterEditorPage`), the three book cards (`BookCard` with `variant` full/summary/edit), the two category viewers (`CategoryChips` with `limit`), the two Premium cards (`PremiumCard` + data), the shared book form fields (`BookForm`). Removed: the Spanish adapters (`toLibro`…; components use the API shapes), `WLibroContext`, `RutasProtegidas`, dead components (`Capitulobar`, `HomeConAuth`, `ErrorAlert`, the unused library tabs…), empty `Image.css`, unused CSS rules, every BOM (18 in `src` plus `index.html`).
- **Data layer:** `src/services/index.js` picks the implementation from `VITE_DATA_SOURCE` (default `api`; an unknown value throws a message listing the valid ones); contracts are JSDoc typedefs in `src/services/contracts.js`; `src/services/api/http.js` (the old `AuthenticatedRequest.js`) is the only `fetch`: token, JSON, ProblemDetails → `ServiceError(status, title)`, a 401 with a token clears it and signs the app out. Context only where it removes prop drilling: `AuthProvider` (session, `login`/`logout`/`register`/`changeMembership`, `isWriter`, `showAds`), `CategoriesProvider` (header, list page and book form), `AuthDialogsProvider` (login/register dialogs opened from the header and the home page, replacing the hidden-button `.click()` hack). Reads go through `useAsync` / `useBooks` / `useBook` / `useChapter` (fresh data per page, no shared mutable book list); writes are awaited service calls in event handlers with the error shown inline or in a snackbar. Decision: pages call `bookService` writes directly instead of through a hook that would only re-export them.
- **Auth and guards:** `user` is `undefined` while a stored token is validated (`RequireAuth` shows a skeleton), `null` when signed out. Layout routes `RequireAuth` → `RequireRole role="Writer"` → `PageContainer`. The edit-chapter route is writer-only now; editing pages show "No tienes permisos para editar este libro." for someone else's book (UX only, the API enforces it). No `window.location` reloads: login/register navigate to `/`, logout lets the guards redirect, saves navigate.
- **Forms and states:** login, register, create/edit book and chapter are `<form noValidate>` with `<label>`s (styled like the old `<h3>`), inline messages, submit disabled while pending, Enter submits. Register shows Spanish messages for 409 and other errors; the cover is checked client-side (JPG/PNG/WebP up to 2 MB, like the API); the chapter title/content prompts are placeholders instead of pre-filled values. Shared loading/empty/error states (`PageState`). **Delete book:** "Eliminar historia" on the edit page's details tab, confirmation dialog, `DELETE api/books/{id}`, then "Mis historias".
- **Bugs fixed:** `length ?? 0 !== 0`; stars show the plain rating (no "K"); `window.matchMedia` in render → `useMediaQuery`; the 3 s timeout after creating a book; "Abril 2023" → the book's `updatedAt`; "Comenzar a leer" always opened chapter id 1 (now the first chapter, disabled without chapters); the uncontrolled→controlled warning in the chapter editor; `<center>` replaced by a `.centered` class with the same browser behaviour; menu entries are real links (`MenuItem component={Link}`) and icon buttons have Spanish `aria-label`s. **Backend (one line, own commit):** `BookService.UpdateAsync` keeps internal categories, so saving the community book from the editor no longer drops them.
- **Tooling:** ESLint flat config with the recommended react, react-hooks (incl. the compiler rules) and jsx-a11y sets plus `eqeqeq`; `npm run lint` = `eslint . --max-warnings 0`; Prettier 3.10.2 (exact) with `format`/`format:check` and `endOfLine: auto` because `core.autocrlf` checks files out with CRLF. No MUI theme: nothing in this stage needed new global styles (Proposal 6 stays open), so the dialog buttons keep the #222 of the global `!important` rule.
- **Route map:**

  | Path | Page | Access |
  |---|---|---|
  | `/` | `HomePage` | everyone |
  | `/categories/:categoryId` | `BookListPage` | signed in |
  | `/books/:bookId` | `BookDetailPage` | signed in |
  | `/read/:bookId/:chapterId` | `ReadChapterPage` | signed in |
  | `/profile`, `/premium`, `/help` | `ProfilePage`, `PremiumPage`, `HelpPage` | signed in |
  | `/messages`, `/notifications`, `/library`, `/settings` | `MessagesPage`, `NotificationsPage`, `LibraryPage`, `SettingsPage` | signed in |
  | `/write/new` | `CreateBookPage` | Writer |
  | `/write/:bookId` | `EditBookPage` (details + delete, chapters, notes) | Writer, owner (UX check) |
  | `/write/:bookId/chapters/new`, `/write/:bookId/chapters/:chapterId` | `ChapterEditorPage` | Writer, owner (UX check) |
  | `/my-stories` | `MyStoriesPage` | Writer |
  | `*` | `NotFoundPage` | everyone |

  Old → new: `/Libros/:id` → `/categories/:id`, `/DetalleLibro/:id` → `/books/:id`, `/LeerCapitulo/:b/:c` → `/read/:b/:c`, `/AgregarLibro` → `/write/new`, `/EditarLibro/:id` → `/write/:id`, `/AgregarCapitulo/:id` → `/write/:id/chapters/new`, `/EditarCapitulo/:b/:c` → `/write/:b/chapters/:c`, `/VerMisHistorias` → `/my-stories`, `/Perfil`, `/Premium`, `/Ayuda`, `/Mensajes`, `/Notificaciones`, `/Libreria`, `/Configuraciones` → `/profile`, `/premium`, `/help`, `/messages`, `/notifications`, `/library`, `/settings`.
- **Verification:** `npm run lint` (0 warnings), `npm run format:check`, `npm test` (1 passed), `npm run build` (same chunk-size warning as before, Stage 9) and `dotnet build` (0 warnings) pass; `git grep "fetch(" src` only hits `services/api/http.js`. Temporary DB `AbiudPadStage5` (create + seed scripts), backend on port 5001, Vite dev server. 25 screenshots before and after (desktop, 390 px mobile, writer, reader, dialogs) compared side by side with headless Edge: same layout and text, differences only where intended (rating without "K", real update date, delete button, chapter placeholders). Headless click-through, 31 checks passed with no console errors or React warnings: login validation and wrong-password message, login, hard refresh on `/profile` and `/write/:id` keeps the page, read menu → category, create-book validation, create with cover → new chapter, chapter title required, create/edit/read/delete chapter, edit book, "Mis historias", delete book with confirmation (API then 404, uploaded cover removed from disk), logout, reader redirected from the five writer routes, reader hard refresh on `/profile`, invalid token → signed out and token cleared, anonymous redirect, home button opens sign-up. Internal-category fix: `PUT api/books/16` with `[1,2,3]` kept 16–20. Your `AbiudPad` DB was not touched.
- **Leftovers:** `CLAUDE.md` still describes the old frontend layout (Stage 11). Paid content is not enforced by the API (Needs your attention 11).
- Next: **Stage 6 — Static demo mode for Cloudflare Pages**.

### Stage 6 — Static demo mode (2026-12-11)
- **Data source `local`** (`src/services/local/`): `index.js` implements the four Stage 5 contracts over `localStorage`; `storage.js` is the only storage access: keys `abiudpad:v1:{users,books,chapters,session}`, a missing or unparsable collection falls back to a copy of the seed (so the first write copies it), keys of other versions are dropped on first load, a `QuotaExceededError` becomes `ServiceError(507)` with a Spanish `userMessage` and nothing is written (the previous data stays). `ServiceError` gained an optional `userMessage` and `errorMessage(err, fallback)`; the create/edit book and chapter, register and plan-change handlers show it. IDs are `MAX+1` (chapters per book, like the API); chapters are returned in id order. `src/services/index.js` registers `local`; `demo` (credentials + reset) is exported only by that source, so every demo-only UI is hidden in api mode.
- **Seed** (`src/data/seed/*.json`): generated once from `database/seed.sql` with a throwaway script (same 16 books, 45 chapters, 20 categories incl. the 5 internal ones, covers, paid flag, community book; fixed dates). Proposal 3 (single seed source) is still open: today a change to `seed.sql` has to be mirrored by hand.
- **Demo auth**: the reader (Lucía F.) and the first writer (Valeria O.) got demo e-mails and passwords (Needs your attention 13); the seed stores a per-user random salt and `SHA-256(salt + password)` hex (Web Crypto). Login hashes even for unknown e-mails and fails with the same 401 for both cases, so the dialog shows the API-mode message. Register hashes with a fresh salt, allows only `Reader`/`Writer`, 409 on a taken e-mail (case-insensitive), membership Basic. Every write checks session (401), role (403) and ownership (403) inside the service; reads need a session, like the API. The top of `local/index.js` states it is a client-side simulation and that real security lives in the API. `local.test.js` (Vitest) covers wrong credentials, a reader calling writer functions (403), ownership, and reset.
- **Covers**: `bookService.coverPresets` (local only) lists the 16 seed covers; on "Crear nuevo libro" `CoverUpload` shows them as thumbnails under the picker and passes the path instead of a File. Uploads are decoded with `createImageBitmap`, scaled into 360×560 on a canvas and stored as a WebP data URL (JPEG if the browser cannot encode WebP), rejected above ~400 k characters. Book cards already render any URL. Changing the cover of an existing book stays out (there is no UI for it in either mode).
- **UI**: login dialog quick-fill buttons (fill e-mail and password, clear field errors, do not submit). `components/ResetDemoData.jsx` (render prop + MUI confirmation) in the user menu, on `/settings` and in the footer (reachable signed out); it removes only `abiudpad:*` keys from local and session storage and does a full load of `/`, the simplest way to drop every in-memory copy and land signed out on the seed. Footer rows now wrap on narrow screens (they were clipped before, which would have hidden the reset link on phones); desktop unchanged.
- **Cloudflare Pages / build**: `public/_redirects` (`/* /index.html 200`), `public/_headers` exactly as specified (CSP, nosniff, referrer policy, Permissions-Policy, immutable `/assets/*`); no relaxation was needed. `.env.production` (`VITE_DATA_SOURCE=local`, tracked), `npm run dev:local` (`vite --mode demo`, reads the tracked `.env.demo`; mode `local` is unusable because Vite reserves `.env.local`). **Fonts:** `index.html` loaded Open Sans from Google Fonts, an external request the CSP blocks, so it is now self-hosted through `@fontsource-variable/open-sans` 5.3.1 (exact, OFL) — pulled forward from Stage 9 because the stage requires zero third-party requests. `.wrangler/` ignored by git and ESLint.
- **API mode stays API mode on publish**: the csproj's publish step runs `npm run build` with `VITE_DATA_SOURCE=api` (a process env var wins over `.env.production`), checked by building with that variable: the bundle selects `api`.
- **Verification**: `npm run lint` (0 warnings), `npm run format:check`, `npm test` (5 passed), `npm run build` (same chunk-size warning, Stage 9), `dotnet build` (0 errors). Backend not running. A headless-Edge script (17 steps) passed on `npm run preview` and on `wrangler pages dev dist` (applies `_headers`): home; login validation; wrong password message; reader quick-fill fills without submitting (no session until "Iniciar sesión"); read a chapter via deep link + refresh; reader redirected from `/write/new`, `/my-stories`, `/write/1`, `/write/1/chapters/1`; reset present in menu and settings; logout; writer quick-fill login; create a book with a preset cover; create, edit, read and delete a chapter; refresh on `/write/:id`, edit the book; delete it; create a book with an uploaded 900×1400 PNG (stored as a 360×560 WebP data URL and rendered); someone else's book shows the permission message; reset from the footer keeps a foreign localStorage key, clears session storage and restores the seed; unknown route answers 200 with the SPA. No console errors or CSP violations, no failed requests, no request outside the origin; `curl` confirmed the headers. Screenshots of the login dialog and footer on desktop and 390 px checked by eye.
- Next: **Stage 7 — Functional improvements**.

### Stage 7 — Functional improvements (2026-12-14)
- **Chosen (5):**
  1. **Search** — the biggest missing piece for a reading site. Desktop header gets a "Buscar" box after "Comunidad" (MUI outlined field like the rest of the header, `role="search"`); mobile gets a search icon next to Comunidad. `/search?q=` (signed in, like every book page) filters `bookService.list()` by title, author name or category name, ignoring case and accents (`features/search/search.js`, unit-tested). The results page repeats the box so phones can search.
  2. **Author page** `/authors/:authorId` — fixes `AuthorLink`'s `href="#"` and the no-op avatar on the detail page. Computed from the book list: the 2023 grey profile banner (`ProfileHeader`, now taking `name`/`subtitle`/`stats`) with Historias, Partes and Vistas, then the author's books. An id with no books shows "No encontramos a este autor." (authors are only known through their books; there is no public user endpoint).
  3. **Category chips** link to `/categories/:id` (real `<a>`s, keyboard focusable). Internal categories (the community book's chips) now get their name from the book, since the pickable list does not have them.
  4. **Reading list and current reads** — the two "+" buttons (detail page and reading bar) are one `AddToListButton`: adds the book, turns into a check that removes it, snackbar confirms. Opening a chapter records it; the library's "Lecturas actuales" lists the books opened (most recent first) with "Continuar leyendo" to the last chapter read, "Listas de lectura" lists the reading list. Replaces the hard-coded book 16.
  5. **Styled 404** — big accent "404", "Esta página no existe", "Volver al inicio" (`accentButton`).
  Shared: `features/books/BookGrid.jsx`, the two-column card grid extracted from `BookListPage` and reused by search, author and library.
- **Data-mode decision:** 1, 2, 3 and 5 are computed from existing data, so they work in both modes. The reading list is per-user, so it is a new service contract, `libraryService` (`get`, `addToReadingList`, `removeFromReadingList`, `markRead`). **local:** stored under `abiudpad:v1:library` per user id; every call needs a session (401), unknown book/chapter 404 (tested in `local.test.js`); the demo reset clears it. **api:** every call rejects with `ServiceError(501)` and the Spanish `userMessage` "Las listas de lectura solo están disponibles en la demo estática." (marked `shortcut:`). The "+" shows it in a snackbar, the library tabs show it without a retry button, and recording a read fails silently. A backend version would need a table, entity, service, controller and SQL script changes — more than "a few lines" — so it stays a possible follow-up.
- **Rejected:** *Votar* — the data has a star `rating`, not a vote count; a real vote needs a new field in both seeds and the API, and the bar would show a number nobody can verify. *Seguir* (follow) — nothing in the app would use the follow (no feed, the profile counters are placeholders), so it would be a toggle with no effect. Both stay dead for Stage 8. Paid-content enforcement in the API (Needs your attention 11) is a backend fix, not one of the listed features; still open.
- **Verification:** `npm run lint` (0 warnings), `npm test` (8 passed: + library service, + search), `npm run build` (same chunk-size warning, Stage 9), `dotnet build` (0 errors). Backend off, `npm run preview`, headless Edge via CDP, 9 checks passed: styled 404; header search submits to `/search?q=` with results; author-name search and no-match message; author link → author page with stats, unknown author message; detail avatar links to the author, an internal category chip opens its list with the right title; "+" on the detail page toggles and shows in "Listas de lectura"; reading-bar "+" and two opened books in "Lecturas actuales" with the right "Continuar leyendo" links; signed out `/library` redirects home; mobile search icon and author page at 390 px. No console errors or warnings, no external requests. Screenshots (search, author, library, 404, detail) checked by eye. API mode not clicked through (no DB in the session): the new features there only read `bookService.list()` (unchanged) or get the 501 path above.
- Next: **Stage 8 — Demo notice and "not available in this demo"**.

### Stage 8 — Demo notice (2026-12-14)
- **Component** `src/components/DemoNotice/` (`demoNotice.config.js`, `DemoNotice.jsx`, `DemoNotice.css`), mounted once as `DemoNoticeProvider`, the outermost provider in `app/App.jsx`. Same structure and behavior as the reference: fixed bottom bar, closed per session (`sessionStorage`, key `abiudpad:demoNoticeClosed`, so the demo reset clears it and the bar returns), `ResizeObserver` sets `--demo-bar-height` and `body.has-demo-bar` pads the body, native `<dialog>` closed by Escape, "Entendido" or a backdrop click. Changes: the dialog is always mounted (so it opens after the bar was closed); visibility is read in a lazy `useState` (no SSR here, and the React Compiler lint rejects setState in effects). CSS bug fixed (`color:` on `.demo-bar__badge`, now `--demo-warn-ink`); `:root` variables map to `--ap-*` (ink/accent = indigo, warn = premium light, thread = accent → premium → premium light); bar `z-index: 1250`: above MUI's AppBar (1100), because the footer is an `AppBar` and scrolls under the bar (the first version used 900 and the footer covered the bar mid-scroll; found by the user, the end-of-page check had missed it), below menus and MUI dialogs (1300) and the snackbar (1400). The reading bar (1020) is fixed at the top and does not meet it. A scroll sweep (every 40 px on `/`, `/read/2/1` and `/help`, 1280 and 390 px) confirms the bar is the topmost element at every position and fails with the old value.
- **Content** (Spanish): summary, four paragraphs (fictional content and 2023 look; data only in this browser + where the reset lives; replicated features incl. the Stage 7 ones; dead buttons show a notice), legal text, "Ver el repositorio" with a placeholder URL (Needs your attention 15). The dialog also has "Restablecer datos de la demo", reusing `ResetDemoData` (it closes the native dialog first: an MUI dialog cannot sit above a modal `<dialog>`).
- **Global access:** `useDemoNotice()` → `{ openDetails, notAvailable }`, `useNotAvailable()` → the onClick handler, `NotAvailableNote` for sections (library "Archivo", story notes tab). One MUI `Snackbar` "No disponible en esta demo" with a "Más información" action that opens the dialog; Escape closes it (MUI), it never takes focus, it sits above the bar; screen readers get the text through an always-mounted `role="status"` / `aria-live="polite"` region (a freshly mounted snackbar is not reliably announced). After the dialog closes, focus returns to the control that showed the snackbar. The global `.MuiButtonBase-root { color: #222 !important }` made the action invisible on the dark snackbar; one rule in `DemoNotice.css` overrides it.
- **Wired** (inventory updated): footer links (now `<button>`s with the old `a` look), vote, follow, comment bubbles ("Comentar el párrafo N"), share icons ("Compartir en …"), "+N more", content guide, report, forgot password (closes the login dialog first: MUI's focus trap would fight the native dialog), "Nuevo mensaje" (its sendless dialog was removed), invite, Twitter / e-mail, help search (now a form) and tiles (now buttons), profile "Crear lista de lectura" and "Siguiendo", home "Ver mi historia" items (now buttons).
- **Verification:** `npm run lint` (0 warnings), `npm run format:check`, `npm test` (8 passed), `npm run build` (same chunk-size warning, Stage 9), `dotnet build` (0 errors). Backend off, `npm run preview`, headless Edge via CDP: 109 checks passed, no console errors or warnings. The bar shows on first visit, body padding = bar height, badge and bar colors, footer not covered; dialog opens and closes with Escape, the button and a backdrop click (a click inside keeps it); every control listed above focused and triggered with Enter (and Space for one footer link) shows the snackbar and the status text, keeps focus, and Escape closes it; the snackbar action opens the dialog and focus comes back; closing the bar survives a reload; reset from the dialog brings the bar back. Screenshots of bar, snackbar and dialog at 1280 px and 390 px, home items and help tiles checked by eye. API mode not clicked through (no DB): the notice does not depend on the data source, and the reset link is hidden there.
- Next: **Stage 9 — Performance and Lighthouse**.

### Stage 9 — Performance and Lighthouse (2026-12-14)
- **Measuring**: `scripts/lighthouse.mjs` (`npm run lighthouse -- <label>`; Lighthouse 13.8.0 Node API + puppeteer-core 26.1.0 driving the installed Edge, both exact devDependencies). It audits home signed out, then logs in through the UI with the "Iniciar sesión como escritor" quick-fill and audits `/books/1`, `/read/1/1` and `/write/1`, mobile and desktop, cold HTTP cache (storage reset is off so the session survives), median of `RUNS` (3) runs; JSON + HTML reports in the git-ignored `lighthouse-reports/`. Worked on the first attempt, so no manual DevTools run is needed. `ANALYZE=1 npm run build` writes a bundle treemap there (rollup-plugin-visualizer 7.3.0, dev only).
- **Proposal 5 approved and done**: the bundle analysis showed `react-material-ui-carousel` (CommonJS) requiring the whole `@mui/material` barrel (148 components) plus framer-motion. The home carousel is now a CSS scroll-snap track with dot buttons (24 px targets, `aria-current`, keyboard checked); autoplay dropped because it had no pause control (WCAG 2.2.2). Same look at 1280 and 390 px.
- **Code splitting**: every page `React.lazy` with `PageSkeleton` as fallback; login/register dialogs lazy (mounted on first open, kept mounted for the close transition); `services/index.js` compares `VITE_DATA_SOURCE` to literals so the build drops the unused source. That added a paint before the session is restored and pages jumped (CLS 0.05–0.107 on phones): fixed with a hidden placeholder for the mobile Premium row while the session is checked, `RequireAuth` rendering nothing during that check (with its own Suspense), and a Suspense inside `PageContainer`. CLS ≤ 0.026 on every route (measured with a layout-shift observer, 4× CPU).
- **Fonts**: own `styles/fonts.css` with the latin + latin-ext variable files (weights 300–800, 48 + 35 kB) instead of `@fontsource-variable/open-sans`'s ten subsets; the latin file is preloaded from `index.html` (Vite rewrites it to the hashed asset); OFL at `public/licenses/OpenSans-OFL.txt`; dependency removed. One variable file is smaller than the three static weights in use (400/600/700, plus 500/800). No Google Fonts links were left (Stage 6 removed them); no request leaves the origin (checked).
- **Images**: all are hand-made SVGs ≤ 4 kB (133 kB total), so converting to WebP/AVIF would make them bigger and blurrier: skipped. Intrinsic `width`/`height` everywhere (with `height: auto` where CSS sets the width), `loading="lazy"` + `decoding="async"` below the fold, `fetchpriority="high"` on the detail cover (its LCP). Preloading the LCP image is not possible from the static HTML (it depends on the route and the book), so only the font is preloaded.
- **Accessibility / SEO**: `<main>` landmark; h6/h4 labels (user name, `LabelIconButton`, "Actualizado") turned into span/p; the auth buttons' `aria-label` moved from the hidden icon to the button (Stage 6 finding); a 2 px accent focus ring on `.MuiButtonBase-root.Mui-focusVisible` (the ripple alone was faint under the global overrides); `public/robots.txt`. `lang="es"`, meta description and theme-color were already in place. Contrast and touch targets pass on the audited pages. Not changed: `.chapterTextarea:focus { outline: none }` (a borderless writing surface; the caret shows focus).
- **Stage 6–8 notes for this stage**: sideways scroll on `/help` and the detail page fixed (`box-sizing: border-box`; `scrollWidth` = `clientWidth` on the five audited routes at 1280 and 390 px). Data-source split and auth button name done (above). Open Sans was already self-hosted.
- **Memoization**: none added. The mapped CPU profile (sourcemap build, 4× CPU) is first-mount work (react-dom, emotion insert/serialize, MUI, `TextareaAutosize` layout), not re-renders, so `memo`/`useMemo` would not help.
- **Verification**: `npm run lint` (0 warnings), `npm run format:check`, `npm test` (8 passed), `npm run build` (no chunk-size warning), `dotnet build` (0 errors). Headless Edge on `npm run preview`: home carousel dots by keyboard, login dialog opens from the keyboard with a visible focus ring, font loaded, no console errors or warnings, no failed or external requests. A commit (`ce522a8`) accidentally included four screenshots; `9d6187f` removes them (history not rewritten).
- **Results**: see Lighthouse results (two mobile Performance misses logged in Blockers).
- Next: **Stage 10 — Basic tests and CI**.

### Stage 10 — Basic tests and CI (2026-12-15)
- **Frontend** (`src/app/App.test.jsx`, 6 tests): renders the whole `App` with React Testing Library + `@testing-library/user-event` 14.6.15 (exact, new devDependency). Vitest sets `VITE_DATA_SOURCE=local` (`test.env` in `vite.config.mjs`), so tests use the localStorage services and need no backend; `setupTests.js` runs RTL `cleanup()` and clears local and session storage after every test (each starts signed out on the seed) and stubs `ResizeObserver` (missing in jsdom, used by the demo bar). Covered: login with valid credentials; wrong password shows "no podemos encontrar una cuenta"; quick-fill fills both fields and does not sign in; a writer creates a book through `/write/new` (title, description, three categories, preset cover), edits book 1's title and deletes it through the confirmation dialog; a reader opening `/write/new` lands on `/`. Service-level rules were already in `local.test.js` (Stage 6/7): reader gets 403 from writer functions, ownership, reset restores the seed and clears only `abiudpad:*` keys. The reset is not tested in the UI: it ends in `window.location.assign`, which jsdom cannot perform or stub.
- **Backend** (`tests/AbiudPad.Tests`, added to `AbiudPad/AbiudPad.sln`; outside `AbiudPad/` because the web project's default globs would compile it): 8 tests (12 cases) on the real services over in-memory SQLite (`Microsoft.EntityFrameworkCore.Sqlite` 10.0.16, `xunit.v3` 4.0.4): hashes are salted and not the password; login returns a token carrying the role; 401 for a wrong password and for an unknown e-mail; another author gets 403 on update and delete (book unchanged); a reader gets 403 on create; the author can update and delete; chapter ids are per book and MAX+1; the sign-up DTO accepts only `Reader`/`Writer` (case-sensitive). The schema comes from EF's create script with `varchar(max)` swapped for `TEXT` (SQLite rejects it).
- **`dotnet test` and Microsoft.Testing.Platform:** the .NET 10 SDK refuses to run xunit.v3 through VSTest, so `global.json` gained `"test": { "runner": "Microsoft.Testing.Platform" }`; `Microsoft.NET.Test.Sdk` and `xunit.runner.visualstudio` are therefore not referenced. In this mode `dotnet test` takes no positional path: run it from `AbiudPad/` (one solution there) or pass `--solution AbiudPad/AbiudPad.sln`.
- **CI** (`.github/workflows/ci.yml`), on every push and pull request, `permissions: contents: read`, checkout with `persist-credentials: false`, no secrets, no deploy. `frontend` (ubuntu-latest, in `AbiudPad/ClientApp`): setup-node from `.nvmrc` with npm cache → `npm ci`, `npm run lint`, `npm run format:check`, `npm test`, `npm run build`. `backend` (in `AbiudPad/`): setup-dotnet from `global.json` → `dotnet restore`, `dotnet build --no-restore -c Release`, `dotnet test --no-build -c Release`; Release skips the csproj's `DebugEnsureNodeEnv` (npm) target, so no Node there. Actions pinned to commit SHAs: `actions/checkout` v7.0.1, `actions/setup-node` v7.2.0, `actions/setup-dotnet` v6.1.0. Validated with `npx @action-validator/cli` (actionlint not installed). Lighthouse stays out of CI (Stage 9).
- **Spot checks:** making `RequireRole` always pass fails the reader-redirect UI test; inverting the ownership check in `BookService.GetOwnedBookAsync` fails 3 backend tests. Both reverted.
- **Verification:** `npm ci`, `npm run lint` (0 warnings), `npm run format:check`, `npm test` (14 passed), `npm run build`; `dotnet restore`, `dotnet build -c Release` (0 warnings, 0 errors), `dotnet test -c Release` (12 passed), and the same in Debug. The first real Actions run happens after you push (Needs your attention 17).
- Next: **Stage 11 — Documentation**.

### Stage 11 — Documentation (2026-12-15)
- **README.md** (English) replaces the two-line Spanish one: description and the exact disclaimer, live demo and screenshot placeholders (Needs your attention 18), features and what is intentionally not implemented, demo credentials (fictional, client-side), tech stack with versions from `package.json` / csproj / `global.json`, Mermaid architecture flowchart (SPA → service layer → `api` → API → SQL Server | `local` → localStorage + JSON seed) and `erDiagram` (membership tiers, users, books, chapters, categories), data modes, running locally in both modes (prerequisites, `sqlcmd` scripts, User Secrets, `dotnet run` vs `npm run dev:local`), tests, Cloudflare Pages settings, security notes (incl. the simulated static-demo auth and the paid-chapter gap), and the project history per stage.
- **Other docs:** `CLAUDE.md` (tracked) gets the current commands (`dev:local`, `format:check`, `dotnet test`), the tests project, and a rewritten frontend architecture (service layer, `app/` routes and guards, features, hooks); the old contexts / `RutasProtegidas` / `AuthenticatedRequest` description is gone (the setupProxy rule was already removed in Stage 3). `docs/analysis/Entidades.md` → `docs/analysis/entities.md`, rewritten from `create-schema.sql` (tables, columns, keys, cascades, the static-demo-only library data). `docs/ASSETS.md` does not exist (Stage 2: every asset is original; the font's OFL is in `public/licenses/`). `STAGES.md` unchanged.
- **Stale references:** `git grep` for `Wattpad/`, `setupProxy`, `react-scripts`, `CRA`, the old Spanish identifiers (`WLibro…`, `RutasProtegidas`, `LeerCapitulo`, `AuthenticatedRequest`, old folder names) outside `PROGRESS.md`, `STAGES.md` and the historical `database/updates/` script finds nothing. The remaining `Wattpad` hits are the disclaimers (README, `index.html` meta description, `manifest.json`, the demo notice config, CLAUDE.md's project line). No code comment needed changes.
- **Verification on a clean clone** (`git clone` of the branch into the scratchpad): `npm ci`, `npm run lint` (0 warnings), `npm run format:check`, `npm test` (14 passed), `npm run build`; `npm run dev:local` answered 200 on 44420 with the `local` source, `npm run preview` 200 on 4173 (deep link); `dotnet build` (0 errors) and `dotnet test` (12 passed) from `AbiudPad/`. Not run: the `sqlcmd` scripts (they create a database named `AbiudPad`, which would collide with yours), `dotnet user-secrets set` (it would overwrite your secrets) and `dotnet run` against a database; these are the same commands Stages 2–4 verified, now only re-documented. **Mermaid:** rendering with `@mermaid-js/mermaid-cli` was refused in this session, so both blocks were checked by hand against the flowchart and erDiagram syntax (quoted edge labels, `PK, FK` keys, quoted attribute comments); look at them once on GitHub after pushing.
- This was the last stage.

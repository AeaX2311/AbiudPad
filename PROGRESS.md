# AbiudPad revamp — progress

Turn the 2023 Wattpad replica into **AbiudPad**, a zero-maintenance portfolio piece (static demo on Cloudflare Pages plus the original ASP.NET Core API mode). Branch: **`portfolio-revamp`** (created from `dev`).

Stage prompts live in [`STAGES.md`](STAGES.md). Run one stage per session, in order.

---

## Stage checklist

- [x] **Stage 0 — Planning** (this file and `STAGES.md`)
- [ ] **Stage 1 — Security**
  - [ ] Move JWT key and connection string out of `Wattpad/appsettings.json` (User Secrets / env vars), add placeholder example config, fix `.gitignore`
  - [ ] Make `WattpadContext` take its connection string from DI configuration (it currently reads `appsettings.json` by itself, so secrets would be ignored)
  - [ ] Fail fast at startup when the JWT key is missing or shorter than 32 bytes
  - [ ] Record the "git history stays as is" decision in this file
  - [ ] Hash passwords (PBKDF2 via `PasswordHasher<T>` from the shared framework), SQL update script that widens the column and rehashes the seed users, update `[INSERTS].sql`
  - [ ] Lock down `WUsuarioController` (remove anonymous `GetAll`, remove or self-restrict `Delete`, self-only `Put` without role/membership escalation, DTO for register, never return passwords)
  - [ ] Ownership checks on book and chapter write endpoints; author id from the token, not the body
  - [ ] Harden `SubirImagen` (server-generated file name, extension/content/size checks, no path traversal)
  - [ ] Input validation matching DB column lengths; no `e.Message` leaks; global exception handling
  - [ ] Frontend review (token storage decision, XSS vectors, remove `console.log` of the password)
  - [ ] `npm audit` and `dotnet list package --vulnerable`: fix in-major issues, remove unused vulnerable deps, log the rest
  - [ ] Builds green, stage log entry
- [ ] **Stage 2 — Branding and copyright cleanup**
  - [ ] Rename product to AbiudPad in UI text, `<title>`, `manifest.json`, meta tags, favicon
  - [ ] Rename `Wattpad/` → `AbiudPad/`, `Wattpad.sln`/`.csproj` → `AbiudPad.*`, namespace `Wattpad` → `AbiudPad`, `WattpadContext` → `AbiudPadContext`, DB name, `package.json` name; fix every path reference (`.vscode`, csproj, launchSettings, docs)
  - [ ] Move `Wattpad/docs/` to repo-root `docs/` (unchanged content)
  - [ ] Original SVG logo + favicon; replace `#ff6122` / `#e64809` / `#E81249` with an AbiudPad accent palette
  - [ ] Replace every Wattpad / third-party brand image (see Findings) with original or license-free self-hosted assets
  - [ ] Fictional books, chapters, authors, users, notifications and banners (frontend copy and SQL seed)
  - [ ] Builds green, stage log entry
- [ ] **Stage 3 — Tooling migration (CRA → Vite) and upgrades**
  - [ ] Vite setup (`index.html` at root, `.js`→`.jsx` where JSX is used, `server.proxy` replacing `setupProxy.js`, port 44420)
  - [ ] SpaProxy settings in `.csproj` and `launchSettings.json`; publish target uses `dist/`
  - [ ] Vitest replaces react-scripts Jest; minimal ESLint flat config so `npm run lint` keeps working
  - [ ] Remove unused deps; upgrade low-risk deps to current majors; exact pins; lockfile; `.nvmrc` + `engines`
  - [ ] Backend to current .NET LTS (.NET 10) with exact package versions and `global.json`, or log it if the SDK is missing
  - [ ] Builds green, stage log entry
- [ ] **Stage 4 — Backend refactor (C#)**
  - [ ] English identifiers (entities, DTOs, controllers, routes, DB objects via SQL scripts), frontend calls updated in the same stage
  - [ ] Thin controllers + services, DTOs, async end to end, validation, ProblemDetails, structured logging, Options pattern
  - [ ] RESTful routes (ids in the route, not in custom headers), list endpoint without chapter bodies
  - [ ] Cover uploads stored outside the source tree
  - [ ] Rename `00 - Analisis/` and `01 - Base de datos/` folders to English
  - [ ] Builds green, app works end to end in API mode, stage log entry
- [ ] **Stage 5 — Frontend refactor (React)**
  - [ ] English file/component/hook/variable names, feature-based folders
  - [ ] Service layer (`authService`, `bookService`, `categoryService`, `userService`) with `api` implementation, selected by `VITE_DATA_SOURCE`
  - [ ] Auth bootstrap + role-based route guards (fixes redirect-on-refresh), validated forms, consistent loading/error states
  - [ ] Delete-book action for writers (backend endpoint already exists, UI does not)
  - [ ] Remove hacks and dead code (hidden-link `.click()`, `window.location` reloads, state mutation, BOMs)
  - [ ] ESLint + Prettier configured, lint clean
  - [ ] Builds green, stage log entry
- [ ] **Stage 6 — Static demo mode for Cloudflare Pages**
  - [ ] `local` service implementation, fictional JSON seed, namespaced versioned `localStorage`, quota handling, cover presets/resizing
  - [ ] Demo reader + writer with SHA-256 hashed passwords; role checks inside the service layer
  - [ ] Quick-fill buttons in the login dialog (fill, do not submit)
  - [ ] "Reset demo data" with confirmation
  - [ ] `public/_redirects`, `public/_headers`, `.env.production`
  - [ ] `npm run build` + `npm run preview` with the backend off; Cloudflare settings recorded here
  - [ ] Builds green, stage log entry
- [ ] **Stage 7 — Functional improvements**
  - [ ] Pick and implement 3–5 features from the inventory; record chosen/rejected with reasons
  - [ ] Builds green, stage log entry
- [ ] **Stage 8 — Demo notice and "not available in this demo"**
  - [ ] `src/components/DemoNotice/` from the reference (CSS bug fixed, AbiudPad colors), mounted once
  - [ ] Notice content in Spanish, repository link placeholder
  - [ ] `DemoNoticeProvider` + `useDemoNotice()`
  - [ ] One reusable, keyboard-accessible "No disponible en esta demo" mechanism wired to every remaining dead control
  - [ ] Builds green, stage log entry
- [ ] **Stage 9 — Performance and Lighthouse**
  - [ ] Baseline Lighthouse scores recorded
  - [ ] Route-level code splitting, image formats/sizes/lazy loading, self-hosted fonts with `font-display: swap`, bundle analysis
  - [ ] After scores recorded; targets met or logged as blockers
  - [ ] Builds green, stage log entry
- [ ] **Stage 10 — Basic tests and CI**
  - [ ] Vitest + RTL tests (login, quick-fill, writer CRUD in local mode, reader blocked, demo reset)
  - [ ] xUnit tests for backend services
  - [ ] GitHub Actions workflow (lint, test, build for both; no deploy)
  - [ ] Stage log entry
- [ ] **Stage 11 — Documentation**
  - [ ] English README (all sections listed in `STAGES.md`)
  - [ ] Update other docs, final summary here
  - [ ] Stage log entry

---

## Findings

Analysis done on `dev` @ `cd9a055` on 2026-12-09.

### Stack and versions

| Area | Current | Notes |
|---|---|---|
| Backend target | `net6.0` (`Wattpad/Wattpad.csproj`) | .NET 6 is out of support (Nov 2024). |
| .NET on this machine | SDK **8.0.204** only; runtimes 6.0.29, 7.0.18, 8.0.4/8.0.34, 9.0.23 | **No .NET 10 SDK.** .NET 8 left support on 2026-11-10; current LTS is .NET 10. |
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

### Security issues (input for Stage 1)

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
| `Navbar/WFooter/WFooterNavBar.js` | all | 11 footer links (Historias pagadas, Prueba premium, Obtener la app, Idioma, Escritores, Negocio, Acerca de, Términos, Privacidad, Accesibilidad, Ayuda) | MUI `Link` with a router-only `to` prop → renders without `href`, does nothing |
| `Navbar/WEncabezado/MobileScreen/ComunidadM.js` | all (mobile) | Community icon | Wrapped in a link but the `IconButton` is `disabled` |
| `Navbar/WEncabezado/FullScreen/MenuFS.js` | all | "Comunidad" | Works only if book id 16 exists (hard-coded Wattpad community book) |
| `Home/SinAuth/SeeYourStory.js` | `/` | 3 items (películas, series, publicaciones) | Static text; would open adaptation showcases |
| `Home/SinAuth/WattpadStudiosInfo.js` | `/` | Studios block / partner logos | Static |
| `Usuario/Sesion/IniciarSesionDialog.js` | dialog | "¿Olvidaste tu contraseña?" | Only closes the dialog; would start password recovery. Also not a `<form>`: Enter does not submit |
| `Autor/LinkAutor.js` | cards, detail | "by {author}" | `href="#"`; would open the author profile |
| `Usuario/Perfil/LabelIconUsuario.js` (non-header use) | `/DetalleLibro/:id` | Author avatar/name | No-op `onClick` |
| `Categoria/CategoriaVisorCompleto.js`, `CategoriaVisorReducido.js` | detail, lists | Category chips, "+N more" | No-op `onClick`; would open the category list |
| `Libro/Detalle/CuerpoDetalleLibro.js` | `/DetalleLibro/:id` | "Guía de contenido", "Reportar esta historia" | No-op |
| `Libro/Leer/BotonLeer.js` | `/DetalleLibro/:id` | "+" next to "Comenzar a leer" | Would add to a reading list |
| `Libro/Agregar/AgregarALista.js` | `/LeerCapitulo/...` | "+" | Would add to a reading list |
| `Libro/Agregar/VotarLibro.js` | `/LeerCapitulo/...` | "Votar" | Would vote for the story |
| `Libro/Leer/ContenidoPorLineas.js` | `/LeerCapitulo/...` | Comment bubble on every paragraph | Would open inline comments |
| `Autor/FollowAutor.js` | `/LeerCapitulo/...` | "Seguir" | Would follow the author |
| `Usuario/Perfil/CompartirPerfil.js` | reading page, `/Perfil` | Facebook, Twitter, Pinterest, Tumblr, e-mail | Would share (also third-party brand icons) |
| `Usuario/Perfil/PerfilDetalle.js` | `/Perfil` | "Crear lista de lectura", "Siguiendo" avatar, "Descripción..." placeholder, counters fixed at 0 (`EncabezadoPerfil.js`) | Reading lists, following, bio, stats |
| `Configuracion/Mensajes.js` | `/Mensajes` | "Nuevo mensaje" | Opens a dialog with a recipient field and no send action |
| `Configuracion/Notificaciones.js`, `Usuario/Perfil/InvitarUsuario.js` | `/Notificaciones` | Static notifications, "Invitar", Twitter / e-mail buttons | Notifications feed, invitations |
| `Configuracion/Libreria/*` | `/Libreria` | "Lecturas actuales" (hard-coded book 16), "Archivo", "Listas de lectura" (empty) | Real reading progress and lists |
| `Configuracion/Ayuda/EncabezadoAyuda.js`, `Ayuda.js` | `/Ayuda` | Search field + "Buscar", 9 topic tiles | Help center |
| `Configuracion/Configuraciones.js` | `/Configuraciones` | Static text | Account settings |
| `Libro/Editar/Tabs/NotasTab.js` | `/EditarLibro/:id` | "Notas de la historia" tab | Static |
| `Libro/Editar/EditarLibro.js` | `/EditarLibro/:id` | Cover (`clickable={false}`) | Cover cannot be changed after creation |
| `Libro/Listado/TarjetaLibroForEdit.js` | `/VerMisHistorias` | "Continuar escribiendo" | The whole card navigates; the button itself has no handler |
| — | — | **Delete book** | Backend `DELETE api/WLibro/{id}` exists, **no UI** (needed for full CRUD, scheduled in Stage 5) |
| — | — | Search | Does not exist (candidate for Stage 7) |
| `Pages/NotFound.js` | `*` | Bare `<h1>` | Candidate for a styled 404 in Stage 7 |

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
- `.vscode/launch.json` hard-codes `bin/Debug/net6.0/Wattpad.dll`.
- `00 - Analisis/Entidades.md` is out of date; SQL scripts are ANSI encoded.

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

---

## Blockers

_None yet._ Format: **Stage N — what failed** · attempts (up to 3) · suggested next step.

---

## Needs your attention

1. **Install the .NET 10 SDK before Stage 3.** Only SDK 8.0.204 is installed, and .NET 8 left support on 2026-11-10. Without .NET 10, Stage 3 will skip the backend upgrade and log it.
2. **Local database after Stage 1.** You will need to run the new SQL update script (password hashing) and set User Secrets locally; Stage 1 will log the exact commands here.
3. **Reference file location.** You described `docs/reference/demo-notice.txt`; it actually lives at `Wattpad/docs/reference/demo-notice.txt`. It is committed there unchanged in Stage 0, and Stage 2 moves it to the repo-root `docs/reference/` when the project folder is renamed.
4. **`CLAUDE.md` is untracked.** It was not committed. It will be out of date after Stages 2–5; commit it yourself if you want it in the repo (Stage 11 updates it if present).
5. **GitHub repository name** (`ProyectoWattpad`) contains the trademark. Consider renaming it on GitHub (your action); the README and the demo notice will use a placeholder URL.
6. **Real people in seed data.** The seed has names that look like real people (including yours). Stage 2 replaces them; git history keeps them.
7. Placeholders you will fill in later: repository URL (Stage 8), live demo URL and screenshots (Stage 11).

---

## Proposals (not scheduled — approve or drop)

1. **Login rate limiting** with the built-in ASP.NET Core rate limiter (no new package) after the .NET 10 upgrade. Cheap security signal.
2. **OpenAPI document in Development** using the built-in .NET 10 OpenAPI support. Shows the API surface to reviewers.
3. **Single seed source**: generate both the SQL seed and the Stage 6 JSON seed from one file, so API mode and static mode show the same fictional content.
4. **Docker Compose for SQL Server** so anyone can run API mode without a local SQL Server install.
5. **Replace `react-material-ui-carousel`** (small, unmaintained) with a tiny CSS scroll-snap carousel. One less dependency to rot.
6. **MUI theme instead of global `!important` overrides**, keeping the same look. Fixes focus styles and makes the AbiudPad palette one object.
7. **Public browsing**: let visitors read book details and chapters without logging in (as Wattpad does), keeping writing behind login. Better first impression for recruiters.
8. **TypeScript migration** of the service layer only (contracts as types). Not needed for the demo; would be a portfolio signal.

---

## Lighthouse results

| Page | Device | Performance | Accessibility | Best Practices | SEO | Before / After |
|---|---|---|---|---|---|---|
| Home | Mobile | | | | | |
| Home | Desktop | | | | | |
| Book detail | Mobile | | | | | |
| Book detail | Desktop | | | | | |
| Reading page | Mobile | | | | | |
| Reading page | Desktop | | | | | |
| Writer's book editor | Mobile | | | | | |
| Writer's book editor | Desktop | | | | | |

---

## Stage log

### Stage 0 — Planning (2026-12-09)
- Read the whole tracked codebase (backend, frontend, SQL, config) and ran baseline builds (both green) and `npm audit`.
- Created branch `portfolio-revamp` from `dev`, wrote `PROGRESS.md` and `STAGES.md`, committed them with `Wattpad/docs/reference/demo-notice.txt` (unchanged).
- Stage order kept as requested. Dependencies found and handled inside the stages: Stage 1 must also fix `WattpadContext` configuration (otherwise secrets cannot leave `appsettings.json`); Stage 1 must enforce a ≥ 32-byte JWT key (newer JwtBearer versions used in Stage 3 reject short keys); delete-book UI is added in Stage 5 because Stages 6 and 10 need full CRUD.
- Next: **Stage 1 — Security**.

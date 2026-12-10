# AbiudPad revamp — stage prompts

Each stage below holds a self-contained prompt. Run one stage per fresh Claude Code session, in order, by pasting the prompt inside the `~~~` fence. Progress, findings and decisions live in [`PROGRESS.md`](PROGRESS.md).

---

## Shared rules

1. **Branch.** Work only on `portfolio-revamp`. At the start of the session run `git branch --show-current` and stop if it is not `portfolio-revamp`.
2. **Commits.** Small, logical commits using Conventional Commits in English (`feat:`, `fix:`, `refactor:`, `chore:`, `docs:`, `test:`, `build:`, `ci:`, `perf:`, `security` fixes as `fix(security):`), each with a body that explains *why*. Never push. Never rewrite history (no amend of earlier commits, no rebase, no force, no `filter-repo`).
3. **Scope.** Read `PROGRESS.md` first. Work only on the current stage. If you notice something that belongs to another stage, write it in `PROGRESS.md` (under that stage's checklist, Needs your attention or Proposals) instead of doing it.
4. **Retry policy.** When something blocks you, try up to 3 genuinely different approaches. After the third failure, log it under **Blockers** in `PROGRESS.md` (stage, what failed, the 3 attempts, suggested next step) and continue with the rest of the stage if possible.
5. **Checklist.** Tick `PROGRESS.md` checkboxes as sub-tasks are completed and commit that file together with the work it describes.
6. **Before closing a stage.** Build the frontend, build the backend and run the existing tests; fix anything you broke. Commands by stage:
   - Stages 1–2 (CRA): in the SPA folder `npm run build` and `npm run lint`; in the .NET project folder `dotnet build`.
   - Stage 3 onward (Vite): `npm run build`, `npm run lint`, `npm test` (Vitest) in the SPA folder; `dotnet build` (and `dotnet test` once a test project exists) from the folder that holds the solution.
   - Never run `npm install` without a reason; use `npm ci` to restore. When adding packages use `npm install --save-exact` and commit `package-lock.json`.
7. **Closing a stage.** Append a summary to the **Stage log** in `PROGRESS.md`, then reply to the user in **Spanish (Mexico)** with: what was done, blockers, items that need their attention, and the next stage to run.
8. **Language.** Code, identifiers (from Stage 4/5 on), comments, commits and docs in English. User-facing UI text stays in the app's UI language, **Spanish (Mexico)**. Do not translate UI strings.
9. **Brand.** Never introduce real Wattpad content, logos, colors or trademarks (or other companies' logos) into the UI. Keep the 2023 layout and visual design; only brand-identifying elements and real content change.
10. **Dependencies.** Add one only when it clearly pays for itself. Pin exact versions (no `^`/`~`, exact NuGet versions). No runtime dependency on third-party APIs or CDNs; fonts and images are self-hosted.
11. **Pragmatic seniority.** Senior-level code, no over-engineering: no patterns, layers, libraries or abstractions the app size does not justify. Prefer deleting code to adding it.
12. **Paths move.** The .NET project folder is `Wattpad/` until Stage 2 and `AbiudPad/` afterwards; the SPA lives in `<project>/ClientApp/`. File names are Spanish until Stage 4 (backend) and Stage 5 (frontend). If a path in a prompt does not exist, locate the file with `git ls-files` / `git log --follow` instead of guessing, and mention the new path in the Stage log.
13. **Do not touch** `docs/reference/demo-notice.txt` (it lives in `Wattpad/docs/reference/` until Stage 2 moves it). Do not commit untracked files you did not create (for example `CLAUDE.md`).
14. **Database availability.** SQL Server may not be reachable in the session. If a task needs the database to be verified and it is not available, verify by build plus code review, and log the manual check under **Needs your attention** with the exact commands or SQL script to run.
15. **Environment.** Windows 11, PowerShell and Git Bash available, Node 26 and npm 11 installed. Write SQL scripts and source files as UTF-8 without BOM.

---

## Stage 1 — Security

~~~
Read the "Shared rules" section of STAGES.md and the current PROGRESS.md (especially Findings → "Secrets and sensitive config" and "Security issues") before doing anything. You are running Stage 1 — Security.

Goal: no secrets in tracked files, a backend that enforces authentication, authorization and ownership on the server, safe password storage, safe uploads, no information leaks in errors, and a frontend without obvious leaks. Keep the app working end to end with the current UI.

Tasks
1. Secrets and configuration (project folder: Wattpad/)
   - Remove the JWT key and the connection string values from Wattpad/appsettings.json. Keep the file tracked with non-secret settings and empty placeholders. Use .NET User Secrets for local development (add a UserSecretsId to Wattpad/Wattpad.csproj); environment variables (`JWT__key`, `ConnectionStrings__DBconnection`) must also work.
   - Add Wattpad/appsettings.Example.json (or a documented secrets.example.json) with placeholder values, and write the exact `dotnet user-secrets set` commands under Needs your attention in PROGRESS.md.
   - WattpadContext (Wattpad/Models/global/WattpadContext.cs) builds its own ConfigurationBuilder over appsettings.json in OnConfiguring, so secrets would be ignored. Configure it from DI instead: `builder.Services.AddDbContext<WattpadContext>(o => o.UseSqlServer(builder.Configuration.GetConnectionString("DBconnection")))` and delete the private configuration field and OnConfiguring. Keep this change minimal; the full refactor is Stage 4.
   - In Program.cs, fail fast with a clear message when `JWT:key` is missing or shorter than 32 bytes (HS256 needs ≥ 256 bits; the old 19-byte key would also break the JwtBearer upgrade in Stage 3).
   - .gitignore: the root .gitignore ends with an `appsettings.json` rule while the file is tracked. Replace it with rules that ignore real secret files (`appsettings.*.local.json`, `*.env.local`, `.env.*.local` at any depth, `secrets.json`) and keep tracked templates trackable. Check Wattpad/.gitignore and Wattpad/ClientApp/.gitignore for gaps.
   - Record in PROGRESS.md (Findings → Secrets) the conscious decision: git history is not rewritten because the key and connection string were local-only and this is a demo; the old key is retired and must never be reused.
2. Passwords
   - Hash with `Microsoft.AspNetCore.Identity.PasswordHasher<WUsuario>` (PBKDF2, part of the ASP.NET Core shared framework, no new package). Register uses HashPassword; Login looks the user up by e-mail and uses VerifyHashedPassword (constant-time), returning the same generic error for unknown e-mail and wrong password. Rehash when the result is SuccessRehashNeeded.
   - Add a SQL script in "01 - Base de datos/Updates/<today>/" that widens `w_usuarios.contrasenia` (VARCHAR(50) is too short; use VARCHAR(255)) and sets every existing seed user's password to a precomputed hash of the current demo password (generate it once with PasswordHasher; do not add runtime "plaintext fallback" code). Update `[INSERTS].sql` and "Updates/2023-05-20/Agregar libro comunidad.sql" to insert hashes instead of plaintext, and update the EF HasMaxLength. Log in Needs your attention that the user must run the script on their local DB.
3. WUsuarioController (Wattpad/Controllers/WUsuarioController.cs)
   - Delete `GET api/WUsuario/GetAll` (anonymous, returns passwords, unused by the UI).
   - Delete `DELETE api/WUsuario/{id}` or restrict it to the current user (it is unused by the UI; prefer deleting it and the unused `deleteUsuario` in Wattpad/ClientApp/src/context/WUsuarioContext.js).
   - Register (`POST`): accept a dedicated request DTO (name, e-mail, date of birth, password, role). Validate the role against an allow-list (`"L"` reader, `"A"` writer — choosing it at sign-up is a product feature) and always start membership at 1. Return 201 with a DTO that never contains the password. Keep the duplicate e-mail 409.
   - Update (`PUT`): only the logged-in user can update themselves; take the id from the token's NameIdentifier, not from the `idUsuario` header. Do not let the client change `TipoUsuario`. Membership change (used by the simulated Premium page) stays allowed for self only. Return a freshly issued token so the frontend no longer needs the password to "log in again".
   - Token: use `DateTime.UtcNow`, a 1-hour lifetime (fix the comment/code mismatch), remove e-mail and date of birth from claims only if nothing in the UI needs them (check WUsuarioContext/Perfil first; otherwise keep and note it). Keep the two Role claims for now (Stage 4 redesigns claims) but read them by type, not by position, if you touch that code.
4. WLibroController (Wattpad/Controllers/WLibroController.cs)
   - Post: set `IdUsuarioAutor` from the token, ignore the body value.
   - Put, Delete, AddCapitulo, UpdateCapitulo, DeleteCapitulo: load the book and return 403 (or 404) unless it belongs to the current user.
   - Validate the `idLibro` header with int.TryParse (400 on bad input) — the move to route parameters is Stage 4.
   - SubirImagen: require role "A" and ownership of the target book, generate the file name on the server (GUID + validated extension from an allow-list jpg/jpeg/png/webp), check the content type and magic bytes, cap the size (for example 2 MB with RequestSizeLimit), build paths with Path.Combine and verify the final path stays inside the covers folder. Keep the current storage folder (moving it out of the source tree is Stage 4) but return the generated file name so the frontend can store it as `portadaNombreImagen`; update `addPortada` / AgregarLibro.js accordingly.
   - Remove `return BadRequest(new { mensaje = e.Message })`; let unexpected errors go to a global handler.
5. Validation and errors
   - Add DataAnnotations to the request DTOs matching DB lengths: book name 100, description 500, cover 200, chapter title 50, user name 100, e-mail 200 ([EmailAddress]), password min 6 (the UI already says so).
   - Program.cs: `AddProblemDetails()`, `UseExceptionHandler()` outside Development, `UseHsts()` outside Development; switch `RequireHttpsMetadata` to `!builder.Environment.IsDevelopment()`. Do not configure CORS (same-origin through the SPA proxy is correct); write that decision in PROGRESS.md.
6. Frontend review (Wattpad/ClientApp/src)
   - Remove the `console.log(usuario)` in components/Usuario/Agregar/CrearUsuarioDialog.js (it logs the password).
   - Token storage: keep localStorage (the static demo in Stage 6 cannot use httpOnly cookies, and cookie auth would add CSRF handling); document the trade-off and the mitigations (short-lived token, no HTML injection, CSP in Stage 6) in PROGRESS.md.
   - Confirm there is no `dangerouslySetInnerHTML`, `innerHTML`, `eval` or secret in client code or `.env*` files; record the result.
   - Fix `updateUsuario` to use the new token returned by PUT and the correct content type.
7. Dependency audit
   - `npm audit` in Wattpad/ClientApp: remove unused direct dependencies that carry advisories (at least `oidc-client`; others listed in Findings may wait for Stage 3), and update `react-router-dom` and `http-proxy-middleware` within their current major. Do not upgrade react-scripts or any major (Stage 3). Record before/after counts.
   - `dotnet list package --vulnerable --include-transitive` in Wattpad/: apply patch-level fixes within the current major if any exist; log the rest for Stage 3.

Acceptance criteria
- `git grep` finds no JWT key value or machine-specific connection string in tracked files; the app starts with User Secrets set and refuses to start with a missing/short key.
- Seed SQL contains no plaintext passwords; a new update script exists; login works for a seed user after running it (or the manual check is logged if no DB is available).
- No endpoint returns a password; there is no anonymous user listing; a user cannot update another user or escalate their role; an author cannot modify another author's book or chapters (verify by reading the code paths, and with requests if the DB is available).
- Upload rejects non-images, oversize files and traversal attempts.
- Errors return ProblemDetails without exception messages outside Development.
- `npm run build`, `npm run lint` and `dotnet build` succeed; audit counts recorded.
- PROGRESS.md updated (checklist, decisions, Needs your attention, Stage log).

Out of scope
- Renaming the product, files or identifiers (Stage 2 and Stages 4–5).
- Major upgrades, CRA → Vite, .NET upgrade (Stage 3).
- Service layer, route redesign, moving uploads out of the source tree (Stage 4).
- Rate limiting and OpenAPI (Proposals, not scheduled).
~~~

---

## Stage 2 — Branding and copyright cleanup

~~~
Read the "Shared rules" section of STAGES.md and the current PROGRESS.md (especially Findings → "Wattpad brand assets and real content") before doing anything. You are running Stage 2 — Branding and copyright cleanup.

Goal: the product is called AbiudPad everywhere, nothing in the repo identifies Wattpad's brand or reproduces real stories, covers, names or other companies' logos, and the 2023 layout and structure stay exactly as they are.

Tasks
1. Project and folder renames (use `git mv` so history follows)
   - Wattpad/ → AbiudPad/ (keep the SPA folder name `ClientApp`, which the SPA template and SpaProxy expect), Wattpad.sln → AbiudPad.sln, Wattpad.csproj → AbiudPad.csproj (update the project entry inside the .sln), root namespace and every `namespace Wattpad...` / `using Wattpad...` → `AbiudPad`, WattpadContext → AbiudPadContext, DB name `Wattpad` → `AbiudPad` in all SQL scripts (`USE`, `CREATE DATABASE`) and in the example config.
   - Update every reference: AbiudPad/.vscode/launch.json (dll path) and tasks.json, Properties/launchSettings.json profile name, `SpaRoot`, `package.json` "name" (`abiudpad`), package-lock.json name fields (regenerate with `npm install --package-lock-only` if needed), Pages/_ViewImports.cshtml, any docs. Keep the `W` entity/controller prefix for now; dropping it is Stage 4.
   - Move Wattpad/docs/ (contains reference/demo-notice.txt) to the repository root as docs/ with `git mv`, content unchanged.
2. Identity
   - Create an original AbiudPad logo as a simple SVG (wordmark plus a mark that does not resemble Wattpad's "W"/orange shape) for the full-screen header (replace resources/FullLogo.png in components/Navbar/WEncabezado/FullScreen/LogoFS.js) and a square icon. Produce `favicon.svg` plus a 32×32 and 180×180 PNG (or .ico) and wire them in public/index.html and public/manifest.json; delete public/wattpad.ico.
   - Pick an AbiudPad accent palette (primary accent + darker hover + Premium accent) that is clearly not Wattpad orange (#ff6122 / #e64809) or Premium pink (#E81249) and still passes WCAG AA for text on white where it is used for text. Replace those values in src/Index.css, components/Home/SinAuth/SinAuth.css, components/Libro/Libro.css, components/Usuario/Premium/PremiumBoton.js, StyledPremiumCard.js and anywhere `git grep -i` finds them. Introduce CSS custom properties in Index.css (for example `--ap-accent`) so later stages reuse them.
   - Update `<title>`, `theme-color`, add a meta description, and manifest `name`/`short_name`.
3. Brand images and third-party logos (public/resources/)
   - Replace or remove: FullLogo.png, Icon.png, WIcon1.jpg, wattpadStudiosLogo.svg, wattpadStudiosPoster.png, PremiumLogo.svg, PremiumPlusLogo.svg, BannerInfo.png, wattpadWall.png, footer-devices.png, HelpHeader.jpeg, Invitar.png, PremiumFooter.png, topRightPortal.svg, bottomLeftPortal.svg, sony.svg, hulu.svg, syfy.svg, Anuncio1–3.png, Banner-*.jpg/png. Prefer original simple SVG illustrations/shapes you create (no external downloads needed); if you use third-party license-free images, record source and license in docs/ASSETS.md. Keep the same dimensions/aspect ratios so the layout does not shift.
   - The "Wattpad Studios" block (components/Home/SinAuth/WattpadStudiosInfo.js) becomes a fictional "AbiudPad Studios" block with no partner logos (replace the partner row with neutral placeholders or remove the row while keeping the grid).
   - Ads become fictional AbiudPad house ads.
4. Real content → fictional content
   - Covers: replace the 14 tracked files in public/resources/portadas/ with self-hosted placeholder covers (original SVG/PNG/WebP you generate: title text on a colored/gradient background is fine) named after the new fictional books. Remove the `**/portadas/` ignore rule problem: seed covers must be tracked so a fresh clone has no broken images (keep ignoring user uploads by moving them to a separate subfolder or pattern, coordinate with what Stage 1 implemented).
   - SQL seed ("01 - Base de datos/[INSERTS].sql" and "Updates/2023-05-20/Agregar libro comunidad.sql"): fictional authors (no real people), fictional e-mails on a reserved domain (for example `@abiudpad.example`), fictional book titles, descriptions and short original chapter text in Spanish, keep the same counts/ids/categories so relations and hard-coded ids (book 16 "community" book, categories 16–20) still work. The community book becomes an "AbiudPad community" book with fictional announcements (no sweepstakes rules, no real addresses). Re-save the SQL files as UTF-8 so accents are correct. Keep the password hashes Stage 1 introduced.
   - Frontend copy that references real content or brand: components/Home/ConAuth/Carrusel.js (real titles/characters), Home/SinAuth/Banner.js ("Hola, somos Wattpad", "90 millones"), Footer.js, Navbar/WFooter/WFooterNavBar.js ("© 2023 Wattpad" → "© 2023 AbiudPad"), Usuario/Agregar/CrearUsuarioDialog.js (title, tooltip, terms), Usuario/Sesion/IniciarSesionDialog.js, Usuario/Perfil/InvitarUsuario.js, Usuario/Perfil/PerfilDetalle.js (aria-label), Configuracion/Ayuda/Ayuda.js ("WATTPAD PREMIUM"), Configuracion/Notificaciones.js (real news items), Usuario/Premium/CardPremium*.js (use fictional prices), alt texts. Keep Spanish.
   - Share buttons (Usuario/Perfil/CompartirPerfil.js) show third-party brand icons; keep them (they are generic MUI icons, nominative use) but remove brand colors only if they read as endorsements — note your decision.
5. Verify with `git grep -i -n "wattpad"` (and "Wattpad Corp", "wp.com", the old color hexes): only allowed hits remain — the origin statement ("Réplica inspirada en Wattpad (2023), sin afiliación con Wattpad") where you add it (README/manifest description/meta description if appropriate), PROGRESS.md/STAGES.md, docs/reference/demo-notice.txt. List any remaining hits and why in the Stage log.

Acceptance criteria
- `dotnet build` succeeds for AbiudPad/AbiudPad.csproj; `dotnet run` from AbiudPad/ still launches the SPA (SpaRoot correct); `npm run build` and `npm run lint` succeed in AbiudPad/ClientApp.
- No Wattpad logo, color, image, real story, real cover, real person name or third-party company logo remains in tracked files (the git grep check above is clean except for listed allowed hits).
- Pages keep the same layout (compare the home, book detail, reading, profile, premium and help pages visually if you can run the dev server; otherwise note it).
- docs/reference/demo-notice.txt exists at the repo root, unchanged (`git diff --stat -M` shows a pure rename).
- PROGRESS.md updated.

Out of scope
- Renaming Spanish identifiers or the `W` prefix (Stage 4 backend, Stage 5 frontend).
- CRA → Vite and upgrades (Stage 3).
- Self-hosting the Google Font (Stage 9; Stage 3 may move it only if Vite forces it).
- Demo notice (Stage 8).
~~~

---

## Stage 3 — Tooling migration (CRA → Vite) and upgrades

~~~
Read the "Shared rules" section of STAGES.md and the current PROGRESS.md before doing anything. You are running Stage 3 — Tooling migration and upgrades. The SPA is in AbiudPad/ClientApp (formerly Wattpad/ClientApp); the .NET project is AbiudPad/AbiudPad.csproj.

Goal: the frontend builds with Vite, tests run with Vitest, dependencies are current where low risk and pinned exactly, Node is pinned, and the backend runs on the current .NET LTS — while `dotnet run` still starts both backend and frontend.

Tasks
1. Vite migration (current stable Vite major and @vitejs/plugin-react, exact versions)
   - Move public/index.html to ClientApp/index.html, add `<script type="module" src="/src/index.jsx">`, drop `%PUBLIC_URL%` and the `<base href>` tag; in src/index.js(x) stop reading the base tag for BrowserRouter's basename.
   - Vite does not parse JSX in .js files: rename files that contain JSX to .jsx with `git mv` (do not change their Spanish names; Stage 5 renames them).
   - Replace src/setupProxy.js with `server.proxy` in vite.config.js: same target logic (ASPNETCORE_HTTPS_PORT → https://localhost:<port>, else first entry of ASPNETCORE_URLS, else http://localhost:5001 from launchSettings), `secure: false`, and proxy the whole `/api` prefix instead of a per-controller list (this also removes the "add every new controller to setupProxy" trap; note it for CLAUDE.md/README). Remove `http-proxy-middleware`.
   - `server.port: 44420`, `strictPort: true`; delete .env (BROWSER) and .env.development (PORT) if nothing else is in them. Rename any `REACT_APP_*` usages to `VITE_*` (none were found in Stage 0; verify).
   - CSS files reference public assets through relative paths like `url(../../../../public/resources/...)`: change to absolute `/resources/...` so Vite serves them from public/.
   - Scripts: `dev` (vite), `build` (vite build), `preview` (vite preview --port 4173 --strictPort), `lint`, `test` (vitest run). Remove react-scripts, rimraf, cross-env, the `eslintConfig` and `browserslist` blocks that only CRA used.
   - AbiudPad.csproj: `SpaProxyLaunchCommand` → `npm run dev`, keep `SpaProxyServerUrl` http://localhost:44420; publish target copies `$(SpaRoot)dist\**` instead of `build\**`. Properties/launchSettings.json keeps `ASPNETCORE_HOSTINGSTARTUPASSEMBLIES=Microsoft.AspNetCore.SpaProxy`. Update ClientApp/.gitignore (`/dist`).
2. Testing and linting
   - Vitest with jsdom and @testing-library/jest-dom setup file (exact versions). Add one tiny smoke test (renders the app shell or a pure helper) so `npm test` proves the setup; real tests are Stage 10.
   - Replace eslint-config-react-app with a minimal ESLint flat config (eslint, @eslint/js, eslint-plugin-react, eslint-plugin-react-hooks, eslint-plugin-jsx-a11y; exact versions) so `npm run lint` works. Full rule set and Prettier are Stage 5; do not mass-fix warnings here.
3. Dependencies
   - Remove the unused packages listed in PROGRESS.md Findings (jquery, oidc-client if still present, reactstrap, react-router-bootstrap, merge, web-vitals, all workbox-*, ajv, nan, typescript, eslint-plugin-flowtype). Add `prop-types` explicitly only if TabPanel still uses it (or drop the propTypes).
   - Replace `@mui/base` (alpha) with `TextareaAutosize` from `@mui/material`.
   - Upgrade to current stable majors where risk is low and the app still looks the same: React + react-dom, react-router-dom, MUI (@mui/material, @mui/icons-material) and emotion. Check that react-material-ui-carousel supports the chosen React/MUI majors; if it does not, keep the versions it supports and log a note (Proposal 5 in PROGRESS.md replaces it). Record every version decision and rejected upgrade in PROGRESS.md.
   - Every dependency pinned exactly; regenerate and commit package-lock.json; `npm ci` must work from a clean node_modules.
   - Add `.nvmrc` with the current Node Active LTS major (24 at the time of planning; confirm with `npx -y node@lts -v` or `nvm ls-remote --lts` if available) and `"engines": { "node": ">=<that major>" }`. Cloudflare Pages reads .nvmrc.
   - `npm audit`: record the new counts (they should drop sharply without react-scripts).
4. Backend upgrade
   - Check `dotnet --list-sdks`. If a .NET 10 SDK is installed: target net10.0, update Microsoft.AspNetCore.Authentication.JwtBearer, Microsoft.AspNetCore.SpaProxy, Microsoft.EntityFrameworkCore.SqlServer and Microsoft.EntityFrameworkCore.Tools to exact 10.0.x versions (EF Core is currently 7.0.3 on net6 — align it), add a root `global.json` pinning the SDK with `"rollForward": "latestFeature"`, update .vscode/launch.json's dll path, fix new analyzer warnings/breaking changes, and run `dotnet list package --vulnerable --include-transitive`.
   - If no .NET 10 SDK is installed: do not do a partial upgrade. Log it under Needs your attention ("install .NET 10 SDK and re-run Stage 3 task 4") and leave the backend on its current target. (.NET 8 is installed but left support on 2026-11-10, so it is not an acceptable target.)

Acceptance criteria
- `npm ci && npm run build && npm run lint && npm test` succeed in AbiudPad/ClientApp; `npm run dev` serves on 44420 and proxies /api to the backend.
- `dotnet build` succeeds; `dotnet run` (AbiudPad profile) starts the Vite dev server through SpaProxy and the app logs in and lists books (or the manual check is logged if no DB).
- No `react-scripts`, `setupProxy.js`, `REACT_APP_` or `%PUBLIC_URL%` remain; no `^`/`~` in package.json; .nvmrc and engines present.
- Backend on net10.0 with global.json, or the missing SDK logged.
- PROGRESS.md updated with version table, audit counts and decisions.

Out of scope
- Renaming files/identifiers to English (Stages 4–5).
- Restructuring folders, service layer, Prettier, fixing lint warnings (Stage 5).
- Code splitting, image/font optimization (Stage 9).
- CI workflow (Stage 10).
~~~

---

## Stage 4 — Backend refactor (C#)

~~~
Read the "Shared rules" section of STAGES.md and the current PROGRESS.md (Findings → "Bad practices and tech debt" → Backend) before doing anything. You are running Stage 4 — Backend refactor. The project is AbiudPad/AbiudPad.csproj; the SPA is AbiudPad/ClientApp.

Goal: an idiomatic, English, thin-controller ASP.NET Core API with services, DTOs, async EF Core, validation, ProblemDetails, structured logging and the Options pattern — and the existing UI keeps working against it.

Tasks
1. English naming
   - Entities: WLibro → Book, WCapitulo → Chapter, WCategoria → Category, WUsuario → User, WLoginUsuario → LoginRequest; drop the `W` prefix everywhere (controllers, DTOs, DbSets). Properties in English (Nombre → Title/Name, Descripcion → Description, PortadaNombreImagen → CoverFileName, Vistas → Views, Estrellas → Rating, HorasLecturaEstimadas → EstimatedReadingHours, EsHistoriaPagada → IsPaid, IdUsuarioAutor → AuthorId, TipoUsuario → Role, IdTipoMembresia → MembershipTier, Contrasenia → PasswordHash, CorreoElectronico → Email, FechaNacimiento → BirthDate, Titulo → Title, Contenido → Content, etc.). JSON stays camelCase.
   - Roles: replace the codes "A"/"L" with "Writer"/"Reader" (constants in one place) and carry membership in its own claim type instead of a second Role claim. Update `[Authorize(Roles = ...)]` and the frontend role checks in the same stage.
   - Database objects: the repo uses hand-written SQL scripts, not EF migrations (see CLAUDE.md/PROGRESS.md). Keep that convention: add an idempotent script in database/updates/<today>/ that renames tables/columns/constraints to English (also fix the `w_tipos_memebresias` typo and its ON DELETE CASCADE to users), update the create and seed scripts to the English schema, and update the EF mappings. Only introduce EF migrations if a concrete problem forces it; log the reason.
   - Rename the folders "00 - Analisis" → docs/analysis and "01 - Base de datos" → database (Updates → updates) with `git mv`, and fix references.
2. Structure (pragmatic, no generic repositories)
   - Controllers: AuthController (login), UsersController (register, me, update me, membership), BooksController, ChaptersController (nested under books), CategoriesController. Thin: bind, call a service, map result to an HTTP response.
   - Services: AuthService (hashing, token), UserService, BookService, CategoryService. Concrete classes registered in DI; add an interface only if a test in Stage 10 needs a seam. EF Core DbContext used directly inside services.
   - Request/response DTOs (records) separated from entities; mapping in small static methods or the service, no AutoMapper.
   - Async end to end with CancellationToken; AsNoTracking for reads; one SaveChangesAsync per operation (fix the double save in book creation); chapter numbering without the MAX+1 race (transaction or a separate identity key plus an order column — choose the simplest that is correct and document it).
   - Book list endpoint returns summaries without chapter bodies; chapter content comes from `GET api/books/{bookId}/chapters/{chapterId}`. Update the frontend contexts to fetch chapter content on the reading/editing pages.
   - RESTful routes, ids in the route: `POST api/auth/login`, `POST api/users`, `GET/PUT api/users/me`, `PUT api/users/me/membership`, `GET api/books`, `GET api/books/{id}`, `POST api/books`, `PUT api/books/{id}`, `DELETE api/books/{id}`, `POST api/books/{id}/cover`, `GET/POST api/books/{id}/chapters`, `GET/PUT/DELETE api/books/{id}/chapters/{chapterId}`, `GET api/categories`. Remove custom id headers.
   - Categories 16–20 are filtered by hard-coded ids in the old category controller: replace with a column or a named constant list with a comment explaining why.
3. Cross-cutting
   - Validation with DataAnnotations on request DTOs ([ApiController] returns ValidationProblemDetails); business errors as ProblemDetails with correct status codes (404/403/409); global exception handler; never leak exception messages.
   - Options pattern: JwtOptions (and UploadOptions) bound from configuration with ValidateDataAnnotations + ValidateOnStart, replacing the manual Program.cs check from Stage 1.
   - Structured logging with ILogger message templates (no string interpolation) at key points (login failure, forbidden write, upload). No new logging library.
   - Program.cs: AddControllers instead of AddControllersWithViews, MapControllers instead of the conventional route, remove the unused Razor Pages (Pages/) and the empty IsDevelopment block.
   - Cover uploads: store them in a configurable folder outside ClientApp (for example AbiudPad/App_Data/covers or wwwroot/uploads) and serve them at a stable URL (for example /uploads/covers/{file}); add that prefix to the Vite proxy. Seed covers stay in ClientApp/public.
   - Nullable reference types correct (no `= null!` on nullable members), no custom Equals/GetHashCode on entities unless EF needs them.
4. Frontend adaptation (minimal, same UI): update AuthenticatedRequest.js callers and the contexts in AbiudPad/ClientApp/src/context to the new routes, payload names and role values. Do not restructure the frontend (Stage 5).

Acceptance criteria
- `dotnet build` with zero warnings you introduced; `npm run build`, `npm run lint`, `npm test` pass.
- No Spanish identifiers remain in AbiudPad/**/*.cs (`git grep` for common words like Libro, Capitulo, Usuario, Categoria returns nothing in C#), and none in SQL scripts' schema names.
- Every write endpoint enforces role + ownership in a service; controllers contain no EF queries.
- With a database available: register, login, list, detail, read chapter, create/edit/delete book, add/edit/delete chapter, upload cover, change membership all work from the UI. Without a database: log the manual test script under Needs your attention.
- PROGRESS.md updated (including the DB update script the user must run).

Out of scope
- Frontend renaming, folder structure, service layer, guards (Stage 5).
- Static/local data mode (Stage 6). Tests (Stage 10).
~~~

---

## Stage 5 — Frontend refactor (React)

~~~
Read the "Shared rules" section of STAGES.md and the current PROGRESS.md (Findings → "Bad practices and tech debt" → Frontend, and the non-functional inventory) before doing anything. You are running Stage 5 — Frontend refactor in AbiudPad/ClientApp.

Goal: an English, feature-organized React codebase with a service layer that hides the data source, correct auth/route guarding, validated forms and consistent states — the UI text and the 2023 look stay the same.

Tasks
1. Naming and structure
   - Rename components, hooks, files, variables and CSS class names to English without changing any visible text (for example IniciarSesionDialog → LoginDialog, AgregarLibro → CreateBookPage, LeerCapitulo → ReadChapterPage, TarjetaLibro → BookCard, WEncabezadoNavbar → Header). Route paths may become English and kebab-case (for example /books/:bookId, /read/:bookId/:chapterId, /write/new); update every link.
   - Feature-based folders, for example: src/app (providers, routes, guards), src/features/{auth,books,reading,writing,profile,library,help,premium,home,settings}, src/components (shared UI: alerts, tab panel, layout header/footer), src/services, src/hooks, src/styles.
   - Merge duplicated code where it is a clear win: full-screen vs mobile header menus, the two TabControllers, create/edit chapter pages, the three book-card variants (one card with props).
   - Remove dead code, unused imports/files and the 18 UTF-8 BOMs.
2. Data access layer
   - src/services/index.js exports `authService`, `bookService`, `categoryService`, `userService`, picking the implementation from `import.meta.env.VITE_DATA_SOURCE` (`api` default; `local` is added in Stage 6 — leave a clear extension point, throw a helpful error for unknown values).
   - Document each service contract with JSDoc (the "interface"); src/services/api/* implements it on top of one fetch helper (from context/AuthenticatedRequest.js) that handles the token, JSON, ProblemDetails errors and 401 (log out).
   - Components and hooks never call fetch; contexts/hooks call services. Keep context only where it removes real prop drilling (auth session for sure; categories/books only if several distant components need them). Custom hooks such as useBooks, useBook, useChapter, useAuth.
   - No in-place mutation of state; every async call awaited with errors surfaced to the UI.
3. Auth and guards
   - Auth bootstrap state (`loading` until the stored token is validated) so a hard refresh on a protected route no longer redirects to "/". Guards: RequireAuth and RequireRole("Writer"); the edit-chapter route must be writer-only (it is not today). Client-side ownership check stays as UX only (the server enforces it since Stage 1/4).
   - Replace `window.location.href` reloads after login/logout/register/save with navigation and state updates.
4. Forms and states
   - Login and register are real `<form>` elements (Enter submits) with `<label>`s instead of `<h3>` labels, inline validation messages and disabled submit while pending. Same for create/edit book and chapter. No form library unless clearly justified.
   - Consistent loading (MUI Skeleton as today), empty and error states via shared components.
   - Add the missing **delete book** action for writers (on the edit book page and/or "Mis historias"), with a confirmation dialog, using the existing DELETE endpoint. UI text in Spanish.
   - Fix known bugs: `libros?.length ?? 0 !== 0` precedence, stars shown as "4.5K", hidden-link `.click()` hacks (use navigate/Link), `window.matchMedia` during render (use useMediaQuery), the 3-second setTimeout after creating a book, hard-coded "Abril 2023" (use the book's update date if the API provides it, else remove the date).
5. Tooling
   - Complete the ESLint flat config (react, react-hooks, jsx-a11y recommended) and add Prettier (exact version) with `format` and `format:check` scripts; make `npm run lint` pass with zero warnings, fixing exhaustive-deps properly.
   - Prefer an MUI theme for colors/typography over new global `!important` rules; moving all existing overrides is Proposal 6 (only do what the refactor needs).

Acceptance criteria
- `npm run build`, `npm run lint` (0 warnings), `npm run format:check`, `npm test` and `dotnet build` pass.
- `git grep -n "fetch(" src` only hits the api fetch helper; no Spanish identifiers in src file names, component names or variables (UI strings excepted).
- Hard refresh on /profile (or its new path) keeps you there when logged in; a reader cannot open writer routes; a writer can create, edit and delete a book and its chapters against the API (or manual check logged if no DB).
- Visual result matches the previous pages (same layout and text).
- PROGRESS.md updated, including the final route map.

Out of scope
- `local` data source, demo users, reset (Stage 6).
- New features from the inventory (Stage 7). Demo notice and "not available" messages (Stage 8).
- Performance work (Stage 9). Tests beyond keeping the smoke test green (Stage 10).
~~~

---

## Stage 6 — Static demo mode for Cloudflare Pages

~~~
Read the "Shared rules" section of STAGES.md and the current PROGRESS.md before doing anything. You are running Stage 6 — Static demo mode, in AbiudPad/ClientApp. Read src/services/ (Stage 5 service contracts) first.

Goal: with `VITE_DATA_SOURCE=local` the app runs as a fully static site — no backend, no third-party calls — with fictional seed data, browser persistence, demo login with roles enforced in the service layer, a demo reset, and Cloudflare Pages config.

Tasks
1. Local implementation (src/services/local/*), same contracts as src/services/api/*
   - Seed in src/data/seed/*.json (books, chapters, categories, users) with the same fictional content as the SQL seed from Stages 2/4 (same titles, covers, categories, community book). Bundled with the app.
   - Persistence in localStorage under namespaced, versioned keys (for example `abiudpad:v1:books`, `abiudpad:v1:users`, `abiudpad:v1:session`); first load copies the seed; a version bump re-seeds. One small storage module handles JSON parse errors (fall back to seed) and QuotaExceededError (show a clear Spanish message, do not lose existing data).
   - Covers: the writer can pick one of the preset covers or upload an image that is resized client-side with a canvas (for example max 360×560, WebP/JPEG ~0.8 quality, reject if still too large) and stored as a data URL. The book card/detail components render either a preset path or a data URL.
   - IDs generated locally; chapters ordered; simulated latency is not needed.
2. Demo auth
   - Two demo users in the seed: one reader and one writer (fictional names, e-mails on a reserved domain such as `lector@abiudpad.example` / `escritora@abiudpad.example`, simple passwords). Store only SHA-256 hashes (Web Crypto `crypto.subtle.digest`, hex) — include a per-user salt string in the seed and hash `salt + password`. Login rejects unknown e-mail and wrong password with clear Spanish messages (same generic message for both is fine; match API-mode wording).
   - Registration works locally (hash on create, role allow-list Reader/Writer, membership starts at basic).
   - Every write operation in the local services checks the session user's role and ownership and throws an authorization error otherwise (do not rely on the UI guards).
   - Put a clear comment at the top of the local auth service: this is a client-side simulation for the demo; anything in the browser can be tampered with; real security lives in the API mode.
   - Record the demo credentials in PROGRESS.md (and later README).
3. Login dialog quick-fill
   - In the existing login dialog add two buttons, "Iniciar sesión como lector" and "Iniciar sesión como escritor" (Spanish UI), shown only in local mode, that fill e-mail and password with the demo credentials WITHOUT submitting, so the visitor still presses "Iniciar sesión" and sees validation and the normal flow.
4. Demo reset
   - A visible "Restablecer datos de la demo" action (for example in the user menu and on the settings page, and reachable when logged out, for example in the footer) that asks for confirmation (MUI dialog), clears only `abiudpad:*` keys (localStorage and sessionStorage), reloads the seed and returns to home logged out.
5. Cloudflare Pages
   - public/_redirects: `/* /index.html 200`.
   - public/_headers: for `/*` a Content-Security-Policy compatible with the app (`default-src 'self'; script-src 'self'; style-src 'self' 'unsafe-inline'` (emotion injects styles); `img-src 'self' data: blob:`; `font-src 'self'`; `connect-src 'self'`; `object-src 'none'`; `base-uri 'self'`; `form-action 'self'`; `frame-ancestors 'none'`), `X-Content-Type-Options: nosniff`, `Referrer-Policy: strict-origin-when-cross-origin`, `Permissions-Policy` disabling camera/microphone/geolocation/etc.; for `/assets/*` `Cache-Control: public, max-age=31536000, immutable`. Adjust only if the built app needs it, and explain any relaxation in a comment.
   - .env.production with `VITE_DATA_SOURCE=local` (tracked, no secrets). Developers who want an API-mode production build override it with .env.production.local (ignored). `npm run dev` stays in api mode by default; add an `dev:local` script for local mode.
6. Verification
   - Stop the backend. `npm run build` then `npm run preview`: browse home, log in as reader and as writer with quick-fill, read a chapter, create/edit/delete a book and chapter as writer, confirm the reader is blocked from writer routes and from writer service calls, refresh pages (deep links work through the SPA fallback in preview), reset demo data. Check the browser console for CSP violations and failed network requests (there must be no external requests).
   - Record in PROGRESS.md the Cloudflare Pages settings: production branch (user's choice), root directory `AbiudPad/ClientApp`, build command `npm run build`, output directory `dist`, Node version from `.nvmrc` (or `NODE_VERSION` env var), env var `VITE_DATA_SOURCE=local` not required because .env.production sets it.

Acceptance criteria
- Production build works with the backend off and makes zero external network requests; deep links and refresh work in preview.
- Seed passwords are only stored as salted SHA-256 hashes; unknown user/wrong password are rejected with clear messages; quick-fill fills without submitting.
- A reader calling a writer service function directly (for example from a test or the console through the service module) gets an authorization error.
- Reset clears only AbiudPad keys and restores the seed.
- _redirects, _headers, .env.production present; no CSP violations in the console.
- `npm run build`, `npm run lint`, `npm test`, `dotnet build` pass. PROGRESS.md updated (credentials, Cloudflare settings, Stage log).

Out of scope
- New features (Stage 7). Demo notice and "not available" mechanism (Stage 8).
- Performance tuning (Stage 9). Automated tests for these flows (Stage 10). README (Stage 11).
~~~

---

## Stage 7 — Functional improvements

~~~
Read the "Shared rules" section of STAGES.md and the current PROGRESS.md (Findings → "Non-functional buttons and links" and Proposals) before doing anything. You are running Stage 7 — Functional improvements in AbiudPad/ClientApp.

Goal: turn 3 to 5 of the dead controls into small, real features that add value to the static demo, keeping the 2023 design.

Tasks
1. Choose 3–5 features. Strong candidates, in suggested priority:
   - Search (title, author, category) with a results page, reachable from the header in the 2023 style.
   - Author profile page from "by {author}" links (author's books, basic stats) — fixes LinkAutor's `href="#"`.
   - Category chips navigate to the category list (they have no-op onClick today).
   - Reading list / library: the "+" buttons ("Agregar a lista" on the reading bar and next to "Comenzar a leer") add the book to the user's reading list, shown in the library's "Listas de lectura" tab; "Lecturas actuales" shows the books the user actually opened (last chapter read) instead of the hard-coded book.
   - Vote ("Votar") toggles a per-user vote and updates the count.
   - A styled 404 page in the 2023 look (replaces the bare `<h1>`).
2. Data-mode rule: prefer features computed from existing data (search, author page, category links, 404) because they work in both data modes. Per-user features (reading list, votes, follows) must go through the service layer; implement them for `local`, and for `api` either add a small backend endpoint + table (only if it is a few lines in the Stage 4 structure) or make the api implementation throw a typed "not supported in API mode" error that the UI handles gracefully. Record the choice.
3. Log in PROGRESS.md which features you chose and why, and which candidates you rejected and why. Leave every control you did not implement untouched (Stage 8 handles them).

Acceptance criteria
- 3–5 features work in local mode (build + preview with backend off) and do not break api mode.
- Design matches the surrounding 2023 UI; UI text in Spanish; keyboard accessible.
- Services enforce any per-user permission (for example only logged-in users can vote).
- `npm run build`, `npm run lint`, `npm test`, `dotnet build` pass. PROGRESS.md updated, the non-functional inventory annotated with what is now implemented.

Out of scope
- The demo notice and "No disponible en esta demo" handling of the remaining dead controls (Stage 8).
- Performance (Stage 9), tests (Stage 10), README (Stage 11).
~~~

---

## Stage 8 — Demo notice and "not available in this demo" warnings

~~~
Read the "Shared rules" section of STAGES.md and the current PROGRESS.md before doing anything. You are running Stage 8 — Demo notice, in AbiudPad/ClientApp. Read docs/reference/demo-notice.txt at the repository root (if it is not there, it is still at Wattpad/docs/reference/ or AbiudPad/docs/reference/); do not modify that file.

Goal: a demo notice adapted from the reference implementation, openable from anywhere, plus one reusable, accessible "No disponible en esta demo" mechanism for every control that still does nothing.

Tasks
1. Demo notice component
   - Create src/components/DemoNotice/ with demoNotice.config.js, DemoNotice.jsx and DemoNotice.css following the reference: keep its structure, behavior (bottom bar, close stored in sessionStorage, ResizeObserver body padding, native `<dialog>` with backdrop click to close) and design. Namespace the storage key (for example `abiudpad:demoNoticeClosed`) so the Stage 6 reset also clears it.
   - Fix the reference CSS bug: in `.demo-bar__badge` the line `#3b2a00;` is missing `color:` → `color: #3b2a00;`.
   - Map the `:root` variables (`--demo-ink`, `--demo-accent`, `--demo-accent-ink`, `--demo-warn`, `--demo-thread`, etc.) to the AbiudPad palette from Stage 2 (reuse the CSS custom properties in the global stylesheet); the thread gradient uses AbiudPad colors, not the reference's flag colors.
   - Make sure the fixed bar does not cover the sticky footer or the reading progress bar (check z-index against MUI: AppBar 1100, modal 1300) and that `body.has-demo-bar` padding works with the existing layout.
   - Mount it once in the app root (the providers/layout file created in Stage 5).
2. Content (Spanish, Mexico), adapted from the reference text:
   - Summary: it is a demo; replica inspired by Wattpad (2023), not affiliated with Wattpad.
   - Paragraphs: content and users are fictional and reflect the 2023 design, so it may look outdated; data is stored only in this browser and can be reset (mention the reset action from Stage 6); replicated features: login with reader/writer roles, book and chapter CRUD for writers, reading, plus the features added in Stage 7 (read PROGRESS.md); buttons that do not work are disabled on purpose and show a notice.
   - Legal: Wattpad is a trademark of its respective owners; this project is a non-commercial portfolio piece and is not affiliated with, sponsored or endorsed by them.
   - Replace `officialSite` with a link to this project's repository using a placeholder URL (for example `https://github.com/USUARIO/abiudpad`, label "Ver el repositorio") and add an entry under Needs your attention to replace it.
3. Global access
   - DemoNoticeProvider + useDemoNotice() hook exposing at least `openDetails()`; the bar's "Más información" and any other caller use it. Optionally add a "Restablecer datos de la demo" button inside the dialog that reuses the Stage 6 reset (no duplicate logic).
4. "No disponible en esta demo"
   - One reusable mechanism (for example a `useNotAvailable()` hook returning an onClick handler, backed by a single MUI Snackbar in the provider) that shows a consistent, non-blocking message "No disponible en esta demo" with a "Más información" action that opens the same dialog. Screen-reader friendly (role="status"/aria-live polite), action button focusable, Escape closes, does not steal focus.
   - Wire it to every control still listed as non-functional in PROGRESS.md (footer links, share buttons, follow, inline comment buttons, forgot password, report/content guide, messages "Nuevo mensaje", invite, help search and tiles, notes tab, etc.). Dead footer links must become real buttons or links with handlers (today they render without href). Icon-only buttons get Spanish aria-labels.
   - Update the inventory in PROGRESS.md: every entry is now either implemented (Stage 7) or "shows not-available notice".

Acceptance criteria
- Notice bar appears on first visit, closes for the session, reopens details via useDemoNotice from anywhere; dialog closes with Escape, the close button and a backdrop click; reference CSS bug fixed; colors follow the AbiudPad palette.
- Every remaining dead control shows the same message; all of them are reachable and operable by keyboard (Tab, Enter/Space).
- No control in the app silently does nothing (spot-check every route).
- Build + preview in local mode with backend off works; `npm run build`, `npm run lint`, `npm test`, `dotnet build` pass. PROGRESS.md updated (placeholder URL under Needs your attention).

Out of scope
- New features (done in Stage 7). Performance (Stage 9). Tests for the notice (Stage 10, optional). README (Stage 11).
~~~

---

## Stage 9 — Performance and Lighthouse

~~~
Read the "Shared rules" section of STAGES.md and the current PROGRESS.md before doing anything. You are running Stage 9 — Performance and Lighthouse, in AbiudPad/ClientApp, measured on the local-mode production build.

Goal: measurable performance and quality: Performance ≥ 90, Accessibility ≥ 95, Best Practices ≥ 95, SEO ≥ 90 on mobile and desktop for home, book detail, reading page and the writer's book editor.

Tasks
1. Baseline: `npm run build` + `npm run preview`, then Lighthouse (pin an exact version, for example `npx -y lighthouse@<exact> <url> --preset=desktop` and the default mobile run, JSON + HTML reports saved outside the repo or in an ignored folder). Fill the "Before" values of the Lighthouse table in PROGRESS.md.
   - Authenticated pages (reading/editor, and detail if it requires login): use Lighthouse's Node API with puppeteer (devDependencies, exact versions) in a small script under scripts/ that logs in through the UI with the demo writer credentials and then audits the URLs; or, if that fails after 3 attempts, measure what you can and log a blocker so the user can run DevTools Lighthouse manually.
2. Improvements (measure, change, re-measure; keep what helps):
   - Route-level code splitting with React.lazy + Suspense (skeleton fallback) for every page; keep the shell small.
   - Bundle analysis (rollup-plugin-visualizer or `vite build --mode` report, exact version, dev only); check MUI icon imports stay per-icon, remove heavy unused code; consider Proposal 5 (carousel) only if the analysis shows it matters — ask in PROGRESS.md rather than doing it if unapproved.
   - Images: convert covers, banners and illustrations to right-sized WebP/AVIF (keep originals out of the bundle), explicit width/height to avoid layout shift, `loading="lazy"` + `decoding="async"` below the fold, `fetchpriority="high"` on the LCP image, preload only the LCP asset.
   - Fonts: remove the Google Fonts `<link>`s from index.html; self-host Open Sans (only the weights actually used, woff2, with its OFL license file) via @font-face with `font-display: swap`, preload the main weight.
   - SEO and Best Practices: meta description, `lang="es"`, theme-color, descriptive link text, robots.txt (allow) in public/; no console errors.
   - Accessibility: color contrast of the AbiudPad palette, labels, heading order, focus visibility (the global `!important` overrides in the base stylesheet may hide focus), touch target sizes.
   - Memoization (React.memo/useMemo/useCallback) only where the React Profiler or a measurement shows a real cost; note the measurement.
3. Record "After" scores, bundle sizes before/after (baseline from Stage 0: 287.9 kB gzip single chunk), and what made the difference. Any target missed after 3 attempts → Blockers with the reason.

Acceptance criteria
- Lighthouse table filled with before/after for all 8 rows; targets met or each miss logged as a blocker with reason.
- No external requests at runtime (fonts self-hosted).
- `npm run build`, `npm run lint`, `npm test`, `dotnet build` pass. PROGRESS.md updated.

Out of scope
- New features, visual redesign. Tests/CI (Stage 10). README (Stage 11).
~~~

---

## Stage 10 — Basic tests and CI

~~~
Read the "Shared rules" section of STAGES.md and the current PROGRESS.md before doing anything. You are running Stage 10 — Basic tests and CI. Basic level: a handful of meaningful tests, not coverage targets.

Goal: the main flows are protected by fast tests, and a GitHub Actions workflow runs lint, tests and builds for both frontend and backend.

Tasks
1. Frontend (AbiudPad/ClientApp): Vitest + React Testing Library + @testing-library/user-event (exact versions; jsdom already configured in Stage 3). Run tests in local data mode (set VITE_DATA_SOURCE or inject the local services) with localStorage cleared between tests.
   - Login: valid credentials log in; invalid e-mail/password shows the error; the quick-fill buttons fill the fields and do not submit.
   - Writer in local mode creates, edits and deletes a book (UI-level where practical, service-level for the rest).
   - Reader cannot reach writer routes (guard redirects) and the local book service rejects writer actions for a reader.
   - Demo reset restores the seed and clears only AbiudPad keys.
2. Backend: an xUnit test project (for example tests/AbiudPad.Tests or AbiudPad.Tests next to the project, added to AbiudPad.sln) testing services with EF Core SQLite in-memory (exact package versions): password hashing/verification, login failure, book ownership enforcement (another author cannot update/delete), chapter numbering, registration role allow-list. Keep it to roughly 5–10 tests.
3. CI: .github/workflows/ci.yml on push and pull_request:
   - frontend job: ubuntu-latest, actions/setup-node with node-version-file `AbiudPad/ClientApp/.nvmrc` and npm cache, `npm ci`, `npm run lint`, `npm run format:check` (if present), `npm test`, `npm run build`.
   - backend job: actions/setup-dotnet using global.json, `dotnet restore`, `dotnet build --no-restore -c Release`, `dotnet test --no-build -c Release`. Make sure the csproj's DebugEnsureNodeEnv/npm targets do not run or fail in CI (Release config, or a condition).
   - Pin third-party actions to full commit SHAs with a version comment; least-privilege `permissions: contents: read`. No deploy step, no secrets.
   - Validate the YAML locally (for example `npx -y @action-validator/cli` or actionlint if available); the user will see the first real run after pushing.

Acceptance criteria
- `npm test` and `dotnet test` pass locally; tests fail when the guarded behavior is broken (spot-check one by temporarily inverting a check, then revert).
- Workflow file is valid and documented in PROGRESS.md.
- `npm run build`, `npm run lint`, `dotnet build` pass. PROGRESS.md updated.

Out of scope
- Coverage thresholds, end-to-end browser tests, deploy automation (Cloudflare builds from the repo itself). README (Stage 11).
~~~

---

## Stage 11 — Documentation

~~~
Read the "Shared rules" section of STAGES.md and the whole current PROGRESS.md before doing anything. You are running Stage 11 — Documentation, the last stage.

Goal: a README that sells and explains the project in English, accurate docs everywhere, and a final summary in PROGRESS.md.

Tasks
1. README.md at the repository root (English), replacing the current two-line Spanish README:
   - What AbiudPad is (one paragraph) and the disclaimer: "Replica inspired by Wattpad (2023), not affiliated with Wattpad. Wattpad is a trademark of its respective owners. Non-commercial portfolio project."
   - Live demo link placeholder and a Screenshots section with placeholders (for example `docs/screenshots/home.png`) the user will fill.
   - Features (from PROGRESS.md: roles, CRUD, reading, Stage 7 additions, demo notice, reset) and what is intentionally not implemented.
   - Demo credentials (reader and writer, from PROGRESS.md) and the note that they are fictional and client-side.
   - Tech stack with versions (from package.json / csproj).
   - Architecture with a Mermaid diagram: React SPA → service layer → (`api` → ASP.NET Core API → SQL Server) | (`local` → localStorage + JSON seed); plus a short ER diagram (Mermaid erDiagram) of users, books, chapters, categories, membership tiers.
   - Data modes (`VITE_DATA_SOURCE=api|local`), how to run locally in both modes (prerequisites: Node from .nvmrc, .NET SDK from global.json, SQL Server; database scripts in database/; User Secrets commands; `dotnet run` vs `npm run dev:local`).
   - Deploy to Cloudflare Pages (settings recorded in PROGRESS.md: root directory, build command, output, Node version, _headers/_redirects).
   - Security notes: password hashing, JWT, ownership checks, upload validation, secrets via User Secrets, CSP; and that client-side auth in the static demo is simulated.
   - Project history: built in 2023 as a CRUD learning project, revamped later; bullet list of what changed per stage (from the Stage log).
2. Other docs: update CLAUDE.md if it is tracked (paths, commands, architecture after Stages 2–6; the "add every controller to setupProxy" rule no longer applies), docs/analysis (formerly "00 - Analisis/Entidades.md") to match the real schema, docs/ASSETS.md (asset sources/licenses) if it exists, and any stale comments that reference Wattpad paths or old names. Keep STAGES.md unchanged except for typos.
3. PROGRESS.md: final summary section at the top (what was achieved, final Lighthouse numbers, open blockers, remaining Needs your attention items, approved/dropped proposals), and the Stage 11 log entry.

Acceptance criteria
- Every command in the README works as written on a clean clone (run the frontend ones; for the backend ones, run what the environment allows and note the rest).
- Mermaid blocks render on GitHub (valid syntax).
- No stale references to Wattpad/ paths, ClientApp setupProxy, CRA or Spanish identifiers in docs (`git grep` check), except the historical notes and the disclaimer.
- `npm run build`, `npm run lint`, `npm test`, `dotnet build`, `dotnet test` pass. PROGRESS.md final summary written.

Out of scope
- Code changes beyond doc comments; new features; deployment itself (the user deploys).
~~~

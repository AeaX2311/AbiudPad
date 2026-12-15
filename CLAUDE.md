# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

Basic reading and writing platform, a portfolio replica inspired by Wattpad (2023), not affiliated with it (code, identifiers, comments and docs in English; UI text in Spanish (Mexico)). ASP.NET Core 10 Web API + React 18 SPA (Vite, launched by `Microsoft.AspNetCore.SpaProxy`), SQL Server via EF Core.

- `AbiudPad/` – the .NET project (`AbiudPad.sln`, `AbiudPad.csproj`); the SPA lives in `AbiudPad/ClientApp/`.
- `tests/AbiudPad.Tests/` – xUnit v3 tests for the services (in the solution; outside `AbiudPad/` so the web project's globs do not compile it).
- `docs/analysis/entities.md` – schema reference. `README.md` – overview, run and deploy instructions. `PROGRESS.md` / `STAGES.md` – revamp log and stage prompts.
- `database/` – SQL scripts: `create-schema.sql` (schema) and `seed.sql` (fictional seed); a fresh install runs both with `sqlcmd -f 65001`. There are no EF migrations; schema changes are edited into these scripts by hand, and the EF model must be updated to match.

## Commands

```bash
# Run backend + SPA together (SpaProxy launches `npm run dev`, Vite on http://localhost:44420, API on http://localhost:5001)
cd AbiudPad && dotnet run
dotnet build && dotnet test   # from AbiudPad/ (Microsoft.Testing.Platform: no positional path; or --solution AbiudPad/AbiudPad.sln)

# Frontend (from AbiudPad/ClientApp)
npm ci             # Node version in .nvmrc; exact pins, add packages with npm install --save-exact
npm run dev        # Vite dev server, api data source; `/api` and `/uploads` are proxied to the backend (vite.config.mjs)
npm run dev:local  # static demo data source (localStorage), no backend (.env.demo)
npm run build      # output in dist/; static demo by default (.env.production)
npm run lint       # eslint . --max-warnings 0
npm run format:check
npm test           # Vitest (jsdom, local data source); single test: npm test -- -t "name" path/to/file
```

## Configuration

`AbiudPad/appsettings.json` holds non-secret settings: `JWT:issuer/audience` and `Uploads:CoversPath` (default `App_Data/covers`, relative to the content root, git-ignored). The secrets `ConnectionStrings:DBconnection` and `JWT:key` (≥ 32 characters) come from User Secrets or the env vars `ConnectionStrings__DBconnection` / `JWT__key`; `appsettings.Example.json` shows the shape. `JwtOptions` and `UploadOptions` are validated at startup (`ValidateOnStart`), so a missing value stops the app with a message.

## Architecture

**Backend** (`AbiudPad/`):
- `Controllers/` – `AuthController` (`POST api/auth/login`), `UsersController` (`POST api/users`, `GET/PUT api/users/me`, `PUT api/users/me/membership`), `BooksController` (`api/books[/{id}]`, `POST api/books/{id}/cover`), `ChaptersController` (`api/books/{bookId}/chapters[/{chapterId}]`), `CategoriesController` (`GET api/categories`). Thin: bind, call a service, return; ids always in the route.
- `Services/` – `AuthService` (PBKDF2 hashing, JWT), `UserService`, `BookService` (books, chapters, covers), `CategoryService`. Concrete classes, scoped in DI, using `AbiudPadContext` directly (no repositories). Every write checks role and ownership in the service. Business errors are thrown as `Errors/ProblemException` and turned into ProblemDetails by `ProblemExceptionHandler`.
- `Entities/` (`User`, `Book`, `Chapter`, `Category`), `Dtos/` (request/response records with DataAnnotations; mapping in the services), `Data/AbiudPadContext.cs` (snake_case columns by convention loop). Reads use `AsNoTracking` + projections; the book list has chapter titles only, content comes from the chapter endpoint.
- Auth: JWT bearer with claims NameIdentifier, Name, Role (`Roles.Writer` / `Roles.Reader` in `Auth/Roles.cs`) and `membership_tier`. Writer-only endpoints use `[Authorize(Roles = Roles.Writer)]`. Changing the profile or membership returns a new token.
- Chapter ids are numbered per book; `BookService.AddChapterAsync` allocates `MAX+1` under a row lock on the book.
- Covers: uploads go to `Uploads:CoversPath` and are served at `/uploads/covers/{file}`; seed covers are SVGs in `ClientApp/public/resources/portadas`. `BookService.CoverUrl` picks the URL from the extension.

**Frontend** (`AbiudPad/ClientApp/src/`):
- `services/` – the only data access. `index.js` picks `api/` or `local/` from `VITE_DATA_SOURCE` at build time (default `api`); both implement the contracts in `contracts.js` (`authService`, `userService`, `categoryService`, `bookService`, `libraryService`; `demo` only in `local`). `api/http.js` is the only `fetch`: `/api` prefix, Bearer token from `localStorage.accessToken`, ProblemDetails → `ServiceError`, a 401 signs the app out. `local/` simulates auth, role and ownership over `localStorage` (`abiudpad:v1:*`, seeded from `data/seed/*.json`; `seed.sql` changes must be mirrored there by hand). Add new data calls to both implementations.
- `app/` – `App.jsx` (providers), `AppRoutes.jsx` (every route, lazy pages), `guards.jsx` (`RequireAuth` → `RequireRole role="Writer"` → `PageContainer` layout routes). Add new pages to `AppRoutes.jsx`.
- `features/<area>/` – pages and their components (auth, books, reading, writing, search, authors, library, profile, premium, help, home, settings). Context only where it removes prop drilling: `AuthProvider`/`useAuth`, `CategoriesProvider`, `AuthDialogsProvider`.
- `hooks/` – `useAsync` and the read hooks (`useBooks`, `useBook`, `useChapter`); writes are awaited service calls in event handlers.
- `components/` – shared UI (`PageState`, `ConfirmDialog`, `TabbedPanels`, `layout/` header/footer/menus, `ResetDemoData`) and `DemoNotice/` (demo bar + dialog, `useNotAvailable()` for controls the demo does not implement).
- UI is MUI 5 (emotion) plus global CSS in `styles/`; fonts and images are self-hosted (no third-party requests; the static demo's CSP in `public/_headers` enforces it).
- Static demo deploy: Cloudflare Pages, root `AbiudPad/ClientApp`, `npm run build`, output `dist` (`public/_redirects`, `public/_headers`).

## Git

Work on `dev` (the revamp lives on `portfolio-revamp`); PRs merge into `main`. CI (`.github/workflows/ci.yml`) runs lint, format check, tests and builds for both projects.

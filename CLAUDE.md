# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

Basic reading and writing platform, a portfolio replica inspired by Wattpad (2023), not affiliated with it (code, identifiers and UI text are in Spanish). ASP.NET Core 10 Web API + React 18 SPA (Vite, launched by `Microsoft.AspNetCore.SpaProxy`), SQL Server via EF Core.

- `AbiudPad/` – the .NET project (`AbiudPad.sln`, `AbiudPad.csproj`); the SPA lives in `AbiudPad/ClientApp/`.
- `docs/analysis/Entidades.md` – entity analysis.
- `database/` – SQL scripts: `create-schema.sql` (schema) and `seed.sql` (fictional seed); a fresh install runs both with `sqlcmd -f 65001`. There are no EF migrations; schema changes are edited into these scripts by hand, and the EF model must be updated to match.

## Commands

```bash
# Run backend + SPA together (SpaProxy launches `npm run dev`, Vite on http://localhost:44420)
cd AbiudPad && dotnet run

# Frontend only (from AbiudPad/ClientApp)
npm ci             # Node version in .nvmrc; exact pins, add packages with npm install --save-exact
npm run dev        # Vite dev server; `/api` and `/uploads` are proxied to the backend (vite.config.mjs)
npm run build      # output in dist/
npm run lint       # eslint ./src/
npm test           # Vitest (jsdom); single test: npm test -- -t "name" path/to/file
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
- `context/AuthenticatedRequest.js` – the single fetch wrapper (`makeApiRequest`, default export `makeApiAuthenticatedRequest`). Prefixes `/api/`, attaches `Bearer` token from `localStorage.accessToken`, throws on non-OK, returns `null` for 204. All API calls go through it.
- `context/W*Context.jsx` – React contexts (`WUsuarioContext`, `WCategoriaContext`, `WLibroContext`) that hold app state and expose the CRUD functions components call. Provider nesting is set in `index.jsx`. Add new API calls to the relevant context, not directly in components. Until Stage 5 the contexts map the English API payloads to the Spanish field names components use (`toLibro`, `toUsuario`, ...).
- Routing: `components/Routes/Routes.jsx` maps `components/Routes/data/RutasProtegidas` entries through `ProtectedRoute` (`withAutorRol` restricts to `ROLES.writer` from `WUsuarioContext`, `container` wraps the page). Add new pages to `RutasProtegidas`.
- UI is MUI (`@mui/material`, emotion); responsive navbar has separate `FullScreen/` and `MobileScreen/` component sets under `components/Navbar/WEncabezado/`.

## Git

Work on `dev`; PRs merge into `main`.

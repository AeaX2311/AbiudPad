# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

Basic reading and writing platform, a portfolio replica inspired by Wattpad (2023), not affiliated with it (code, identifiers and UI text are in Spanish). ASP.NET Core 6 Web API + React 18 SPA (Create React App template with `Microsoft.AspNetCore.SpaProxy`), SQL Server via EF Core.

- `AbiudPad/` – the .NET project (`AbiudPad.sln`, `AbiudPad.csproj`); the SPA lives in `AbiudPad/ClientApp/`.
- `00 - Analisis/Entidades.md` – entity analysis.
- `01 - Base de datos/` – SQL scripts: `[CREAR BD Y TABLAS].sql` (schema) and `[INSERTS].sql` (fictional seed); a fresh install runs both with `sqlcmd -f 65001`. There are no EF migrations; schema changes are edited into these scripts by hand, and the EF model must be updated to match.

## Commands

```bash
# Run backend + SPA together (SpaProxy launches `npm start` on http://localhost:44420)
cd AbiudPad && dotnet run

# Frontend only (from AbiudPad/ClientApp)
npm install
npm start          # dev server; /api/* proxied to the backend via src/setupProxy.js
npm run build
npm run lint       # eslint ./src/
npm test           # CRA/jest, CI mode; single test: npm test -- -t "name" path/to/file
```

There are currently no test files in the repo.

## Configuration

`AbiudPad/appsettings.json` holds `ConnectionStrings:DBconnection` (SQL Server, Trusted_Connection to a machine-specific server name) and `JWT:key/issuer/audience`. `AbiudPadContext.OnConfiguring` reads the connection string directly from configuration rather than through DI options.

## Architecture

**Backend** (`AbiudPad/`):
- `Controllers/` – `WLibroController`, `WUsuarioController`, `WCategoriaController`, all routed `api/[controller]` with `[Route("Action")]` sub-routes (e.g. `api/WLibro/GetAll`). Controllers use `AbiudPadContext` directly (no service/repository layer) and project entities into new model instances in LINQ `Select` to avoid cyclic navigation serialization.
- `Models/common/` – EF entities (`WLibro`, `WCapitulo`, `WCategoria`, `WUsuario`, ...). `Models/api/` – `*ForAPI` DTOs accepted as request bodies. `Models/global/AbiudPadContext.cs` – the DbContext.
- Auth: JWT bearer. `WUsuarioController.Login` issues the token with claims NameIdentifier, Name, Email, DateOfBirth and **two `Role` claims**: first `TipoUsuario` (`"A"` = autor), second `IdTipoMembresia` (membership/premium). `GetUsuarioLogeado` reads them back by position. Author-only endpoints use `[Authorize(Roles = "A")]`.
- Some endpoints take ids via custom request headers (e.g. `idLibro` on PUT) rather than route params.

**Frontend** (`AbiudPad/ClientApp/src/`):
- `context/AuthenticatedRequest.js` – the single fetch wrapper (`makeApiRequest`, default export `makeApiAuthenticatedRequest`). Prefixes `api/`, attaches `Bearer` token from `localStorage.accessToken`, throws on non-OK. All API calls go through it.
- `context/W*Context.js` – React contexts (`WUsuarioContext`, `WCategoriaContext`, `WLibroContext`) that hold app state and expose the CRUD functions components call. Provider nesting is set in `index.js`. Add new API calls to the relevant context, not directly in components.
- **When adding a new controller**, also add its `/api/<Controller>` prefix to the `context` array in `src/setupProxy.js`, otherwise the dev server won't proxy it.
- Routing: `components/Routes/Routes.js` maps `components/Routes/data/RutasProtegidas` entries through `ProtectedRoute` (`withAutorRol` restricts to role `"A"`, `container` wraps the page). Add new pages to `RutasProtegidas`.
- UI is MUI (`@mui/material`, emotion) with some reactstrap; responsive navbar has separate `FullScreen/` and `MobileScreen/` component sets under `components/Navbar/WEncabezado/`.

## Git

Work on `dev`; PRs merge into `main`.

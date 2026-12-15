# AbiudPad

AbiudPad is a small reading and writing platform: readers browse stories by category, search, read chapter by chapter and keep a reading list; writers create books with covers, write and edit chapters, and manage their stories. It started in 2023 as a full-stack CRUD learning project (ASP.NET Core Web API + React + SQL Server) and was later revamped into a portfolio piece that runs two ways: against the real API and database, or as a zero-backend static demo where all data lives in the browser. The UI is in Spanish (Mexico); code and docs are in English.

> Replica inspired by Wattpad (2023), not affiliated with Wattpad. Wattpad is a trademark of its respective owners. Non-commercial portfolio project.

All stories, authors, users, covers and logos are fictional and original.

**Live demo:** `<LIVE_DEMO_URL>` (static demo on Cloudflare Pages)

## Screenshots

| Home | Book detail | Reading |
|---|---|---|
| ![Home](docs/screenshots/home.png) | ![Book detail](docs/screenshots/book-detail.png) | ![Reading a chapter](docs/screenshots/reading.png) |

| Writer: edit book | Search | Mobile |
|---|---|---|
| ![Book editor](docs/screenshots/editor.png) | ![Search results](docs/screenshots/search.png) | ![Mobile home](docs/screenshots/mobile.png) |

## Features

- **Two roles.** Readers read; writers also write. Role and ownership are enforced in the service layer (API) and simulated in the static demo; route guards hide writer pages from readers.
- **Books and chapters CRUD** for writers: create a book (title, description, categories, paid flag, cover upload or preset), edit and delete it with confirmation, add, edit and delete chapters. "Mis historias" lists the writer's books.
- **Reading:** categories, book detail with stats and chapter list, chapter reader with "next part", paid books readable only with the Premium+ membership (simulated plan change on `/premium`).
- **Search** by title, author or category (case and accents ignored).
- **Author pages** with stats and the author's books; category chips link to their category.
- **Reading list and current reads** in the library ("Lecturas actuales" with "Continuar leyendo", "Listas de lectura"). Static demo only; the API mode shows a notice.
- **Demo notice:** a dismissible bar plus a dialog explaining the demo, and one accessible "No disponible en esta demo" snackbar for every control the demo does not implement.
- **Reset demo data** (user menu, settings page, footer, demo dialog) restores the seed in the static demo.
- Styled 404, loading/empty/error states, validated forms, keyboard-accessible menus and dialogs.

**Intentionally not implemented:** voting, following authors, comments, sharing, messages, notifications (static), help center search, story notes, the library archive, password recovery and real payments. They are visible because the 2023 layout is kept, and each one shows the "not available in this demo" notice. Paid chapters are hidden by the UI, not refused by the API (see [Security notes](#security-notes)).

## Demo credentials (static demo)

| Role | E-mail | Password |
|---|---|---|
| Reader | `lector@abiudpad.example` | `lector123` |
| Writer | `escritora@abiudpad.example` | `escritora123` |

The login dialog has "Iniciar sesión como lector / escritor" buttons that fill these in. The accounts are fictional and exist only in the static demo's client-side seed (salted SHA-256 hashes in a JSON file). You can also register new accounts; they live in your browser's `localStorage`.

## Tech stack

| Area | Versions |
|---|---|
| Frontend | React 18.3.1, React Router 7.18.7, MUI 5.18.0 (emotion 11.14), Vite 8.4.2, Node 26 (`.nvmrc`) |
| Frontend tooling | Vitest 5.1.2 + React Testing Library 16.3.3 (jsdom 31.1.0), ESLint 9.39.5 (react, react-hooks, jsx-a11y), Prettier 3.10.2, Lighthouse 13.8.0 |
| Backend | .NET 10 (SDK 10.0.405, `global.json`), ASP.NET Core Web API, EF Core SqlServer 10.0.16, JwtBearer 10.0.16, SpaProxy 10.0.16 |
| Backend tests | xUnit v3 4.0.4 on Microsoft.Testing.Platform, EF Core SQLite 10.0.16 (in memory) |
| Database | SQL Server, hand-written scripts in `database/` (no EF migrations) |
| CI / hosting | GitHub Actions (lint, test, build), Cloudflare Pages (static demo) |

All dependency versions are pinned exactly.

## Architecture

```mermaid
flowchart LR
    SPA["React SPA<br/>(pages, hooks, contexts)"] --> SL["Service layer<br/>src/services"]
    SL -- "VITE_DATA_SOURCE=api" --> API["ASP.NET Core API<br/>controllers → services"]
    API -- "EF Core" --> DB[("SQL Server")]
    SL -- "VITE_DATA_SOURCE=local" --> LS[("localStorage<br/>abiudpad:v1:*")]
    SEED["JSON seed<br/>src/data/seed"] -. "copied on first write" .-> LS
```

- **SPA** (`AbiudPad/ClientApp/src`): feature folders under `features/`, shared UI in `components/`, routes and guards in `app/`. Pages never call `fetch`; they use the service layer.
- **Service layer** (`src/services`): `authService`, `userService`, `categoryService`, `bookService` and `libraryService` with two implementations, `api/` (the only `fetch`, ProblemDetails → `ServiceError`) and `local/` (localStorage with role and ownership checks). The build picks one from `VITE_DATA_SOURCE` and drops the other.
- **API** (`AbiudPad/`): thin controllers (`api/auth`, `api/users`, `api/books`, `api/books/{id}/chapters`, `api/categories`), concrete services using `AbiudPadContext` directly, business errors as ProblemDetails, Options validated at startup.

### Data model

```mermaid
erDiagram
    membership_tiers ||--o{ users : "has"
    users ||--o{ books : "writes"
    books ||--o{ chapters : "contains"
    books }o--o{ categories : "book_categories"

    membership_tiers {
        int id PK
        varchar name "Basica, Premium, Premium+"
    }
    users {
        int id PK
        varchar name
        varchar email
        date birth_date
        varchar password_hash "PBKDF2"
        varchar role "Reader or Writer"
        int membership_tier_id FK
    }
    books {
        int id PK
        varchar title
        varchar cover_file_name
        varchar description
        int views
        decimal rating
        decimal estimated_reading_hours
        int author_id FK
        datetime updated_at
        bit is_paid
    }
    chapters {
        int id PK "numbered per book"
        int book_id PK, FK
        varchar title
        varchar content
    }
    categories {
        int id PK
        varchar name
        bit is_internal
    }
```

## Data modes

| `VITE_DATA_SOURCE` | Where data lives | Used by |
|---|---|---|
| `api` (default) | ASP.NET Core API + SQL Server | `npm run dev`, `dotnet run`, `dotnet publish` |
| `local` | Browser `localStorage`, seeded from `src/data/seed/*.json` | `npm run dev:local` (`.env.demo`), `npm run build` (`.env.production`), tests |

For an API-mode `npm run build`, create `AbiudPad/ClientApp/.env.production.local` (git-ignored) with `VITE_DATA_SOURCE=api`. `dotnet publish` already builds the SPA in API mode.

## Run locally

Prerequisites: Node 26 (`AbiudPad/ClientApp/.nvmrc`) with npm. For API mode also the .NET 10 SDK (`global.json`, 10.0.405 or a later feature band), SQL Server and `sqlcmd`.

### Static demo (no backend)

```bash
cd AbiudPad/ClientApp
npm ci
npm run dev:local        # http://localhost:44420, sign in with the demo credentials above
```

Production build and preview of the static demo:

```bash
npm run build            # output in dist/
npm run preview          # http://localhost:4173
```

### API mode (ASP.NET Core + SQL Server)

1. Create the database (the scripts are UTF-8; `-f 65001` keeps the accents):

   ```bash
   sqlcmd -S <your-sql-server> -E -C -b -f 65001 -i database/create-schema.sql
   sqlcmd -S <your-sql-server> -E -C -b -f 65001 -i database/seed.sql
   ```

2. Set the two secrets with User Secrets (or the environment variables `JWT__key` and `ConnectionStrings__DBconnection`). The key must be at least 32 bytes; the app refuses to start without them. From `AbiudPad/`:

   ```bash
   cd AbiudPad
   dotnet user-secrets set "JWT:key" "<random value of at least 32 bytes, e.g. openssl rand -hex 32>"
   dotnet user-secrets set "ConnectionStrings:DBconnection" "Server=<your-sql-server>;Database=AbiudPad;TrustServerCertificate=True;Trusted_Connection=True;"
   ```

   `appsettings.Example.json` shows the shape; `appsettings.json` holds only non-secret settings (JWT issuer/audience, `Uploads:CoversPath`, default `App_Data/covers`).

3. Run the API; SpaProxy starts the Vite dev server (`npm run dev`, port 44420) and opens it, and Vite proxies `/api` and `/uploads` to the backend (http://localhost:5001):

   ```bash
   dotnet run
   ```

   Register a reader or writer account from the UI. The seed users (`valeria@abiudpad.example` …) store PBKDF2 hashes only, so their password is not listed here.

### Tests and checks

```bash
# in AbiudPad/ClientApp
npm run lint
npm run format:check
npm test

# in AbiudPad/ (the solution includes tests/AbiudPad.Tests)
dotnet build
dotnet test
```

The backend tests use in-memory SQLite, so they need no SQL Server. `npm run lighthouse -- <label>` audits a running `npm run preview` with a local Edge or Chrome (`CHROME_PATH`); it is not part of CI.

## Deploy the static demo to Cloudflare Pages

Dashboard → Workers & Pages → Create → Pages → connect the GitHub repository:

| Setting | Value |
|---|---|
| Framework preset | None |
| Root directory | `AbiudPad/ClientApp` |
| Build command | `npm run build` |
| Build output directory | `dist` |
| Node version | read from `.nvmrc` (26); if the build image rejects it, set `NODE_VERSION=24` and relax `engines` in `package.json` |
| Environment variables | none (`VITE_DATA_SOURCE=local` comes from the tracked `.env.production`) |

`public/_redirects` is the SPA fallback (`/* /index.html 200`) and `public/_headers` sets the Content-Security-Policy, `nosniff`, referrer and permissions policies, and immutable caching for `/assets/*`. Both are copied into `dist/`. The demo makes no request outside its own origin (fonts and images are self-hosted).

## Security notes

- **Passwords** are hashed with PBKDF2 (`PasswordHasher<T>`); login costs the same for unknown e-mails and answers with the same 401 for both cases.
- **JWT** bearer tokens (1 hour) carry the user id, name, role and membership tier; the signing key must be at least 32 bytes and is validated at startup.
- **Authorization:** writer-only endpoints require the `Writer` role, and every book and chapter write checks ownership in `BookService` (the author is always the signed-in user, never a body value). Users can update only themselves and cannot change their role.
- **Cover uploads:** owner only, 2 MB limit, JPG/PNG/WebP with matching content type and magic bytes, server-generated file names, stored outside the source tree and served with `nosniff`.
- **Input validation** matches the database column lengths; errors are ProblemDetails without exception details.
- **Secrets** come from User Secrets or environment variables; nothing secret is tracked. Old values remain in git history and are retired.
- **CSP** and security headers for the static demo in `public/_headers`. No `dangerouslySetInnerHTML` or other HTML sinks in the SPA.
- **The static demo's auth is simulated.** Hashing, sessions, role and ownership checks run in the browser and can be bypassed by anyone with DevTools; they exist to make the demo behave like the real app. Real security lives in the API.
- Known gap: the API returns paid chapters to any signed-in user; only the UI hides them below Premium+.

## Project history

Built in 2023 as a CRUD learning project, then revamped in 2026 on the `portfolio-revamp` branch in eleven stages (details in [PROGRESS.md](PROGRESS.md)):

1. **Security:** secrets out of tracked config, hashed passwords, locked-down user endpoints, ownership checks, hardened uploads, validation and ProblemDetails.
2. **Branding:** renamed to AbiudPad; original logo, palette, artwork, covers and fictional content replaced every third-party asset.
3. **Tooling:** Create React App → Vite, Jest → Vitest, ESLint flat config, .NET 6 → .NET 10, exact pins, zero known vulnerabilities.
4. **Backend refactor:** English schema and code, thin controllers + services, DTOs, async EF Core, RESTful routes, safe chapter numbering, covers outside the source tree.
5. **Frontend refactor:** English feature folders, a service layer, auth bootstrap and role guards, validated forms, delete-book UI, dead code and hacks removed.
6. **Static demo mode:** `local` data source over `localStorage` with a JSON seed, demo accounts, reset, Cloudflare Pages config, self-hosted font.
7. **Features:** search, author pages, linked category chips, reading list and current reads, styled 404.
8. **Demo notice** and one accessible "not available in this demo" mechanism for every dead control.
9. **Performance:** carousel dependency removed, lazy routes, font subsetting; entry bundle 314 → 148 kB gzip, Accessibility/Best Practices/SEO 100.
10. **Tests and CI:** Vitest + RTL UI tests, xUnit service tests, GitHub Actions.
11. **Documentation:** this README and updated project docs.

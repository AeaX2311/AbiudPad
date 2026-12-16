# Entities

The schema as created by `database/create-schema.sql` (SQL Server, snake_case columns). The EF model in `AbiudPad/Entities` and `AbiudPad/Data/AbiudPadContext.cs` maps the same tables; the static demo's JSON seed (`AbiudPad/ClientApp/src/data/seed`) uses the API's camelCase shapes.

## membership_tiers
- `id` PK (identity)
- `name` VARCHAR(50): `Basica` (1), `Premium` (2), `Premium+` (3)

Not mapped in EF; the SPA knows the tier names (`features/auth/constants.js`). Paid books are readable with tier 3.

## users
- `id` PK (identity)
- `name` VARCHAR(100)
- `email` VARCHAR(200)
- `birth_date` DATE
- `password_hash` VARCHAR(255), PBKDF2 (`PasswordHasher<T>`)
- `role` VARCHAR(10), `Reader` (default) or `Writer`
- `membership_tier_id` FK → `membership_tiers`, default 1, no cascade

## categories
- `id` PK (identity)
- `name` VARCHAR(100)
- `is_internal` BIT: categories of the community book (ids 16–20), not offered to writers

## books
- `id` PK (identity)
- `title` VARCHAR(100)
- `cover_file_name` VARCHAR(200), nullable: `.svg` = seed cover in `ClientApp/public/resources/portadas`, anything else = upload under `Uploads:CoversPath`
- `description` VARCHAR(500)
- `views` INT, `rating` DECIMAL(2,1), `estimated_reading_hours` DECIMAL(6,1): not settable by clients
- `author_id` FK → `users`, cascade on delete
- `updated_at` DATETIME
- `is_paid` BIT

## book_categories (N:M)
- `book_id` PK, FK → `books`, cascade
- `category_id` PK, FK → `categories`, cascade

## chapters
- `id` PK, numbered per book (1, 2, ...; `MAX+1` under a row lock on the book)
- `book_id` PK, FK → `books`, cascade
- `title` VARCHAR(50)
- `content` VARCHAR(MAX)

## Static demo only
- Reading list and current reads per user (`libraryService`, `localStorage` key `abiudpad:v1:library`). There is no table for them; in API mode the SPA's `libraryService` rejects with 501.

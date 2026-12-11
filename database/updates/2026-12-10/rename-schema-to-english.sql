/*
  Renames the Spanish schema (w_* tables) to the English schema used by the API since Stage 4.
  Idempotent: every step checks the current state, so running it twice (or on a database that
  was created with the new create-schema.sql) changes nothing.

  Run with:
    sqlcmd -S <server> -E -C -b -f 65001 -i "database/updates/2026-12-10/rename-schema-to-english.sql"
*/
USE [AbiudPad]
GO

SET XACT_ABORT ON;
BEGIN TRANSACTION;

-- Tables
IF OBJECT_ID(N'dbo.w_tipos_memebresias', N'U') IS NOT NULL EXEC sp_rename N'dbo.w_tipos_memebresias', N'membership_tiers';
IF OBJECT_ID(N'dbo.w_usuarios', N'U') IS NOT NULL EXEC sp_rename N'dbo.w_usuarios', N'users';
IF OBJECT_ID(N'dbo.w_categorias', N'U') IS NOT NULL EXEC sp_rename N'dbo.w_categorias', N'categories';
IF OBJECT_ID(N'dbo.w_libros', N'U') IS NOT NULL EXEC sp_rename N'dbo.w_libros', N'books';
IF OBJECT_ID(N'dbo.w_libro_categoria_r', N'U') IS NOT NULL EXEC sp_rename N'dbo.w_libro_categoria_r', N'book_categories';
IF OBJECT_ID(N'dbo.w_capitulos', N'U') IS NOT NULL EXEC sp_rename N'dbo.w_capitulos', N'chapters';

-- Columns (table, old name, new name)
DECLARE @columns TABLE (table_name SYSNAME, old_name SYSNAME, new_name SYSNAME);
INSERT INTO @columns VALUES
	(N'membership_tiers', N'id_tipo_membresia', N'id'),
	(N'membership_tiers', N'descripcion', N'name'),
	(N'users', N'id_usuario', N'id'),
	(N'users', N'nombre', N'name'),
	(N'users', N'correo_electronico', N'email'),
	(N'users', N'fecha_nacimiento', N'birth_date'),
	(N'users', N'contrasenia', N'password_hash'),
	(N'users', N'tipo_usuario', N'role'),
	(N'users', N'id_tipo_membresia', N'membership_tier_id'),
	(N'categories', N'id_categoria', N'id'),
	(N'categories', N'nombre', N'name'),
	(N'books', N'id_libro', N'id'),
	(N'books', N'nombre', N'title'),
	(N'books', N'portada_nombre_imagen', N'cover_file_name'),
	(N'books', N'descripcion', N'description'),
	(N'books', N'vistas', N'views'),
	(N'books', N'estrellas', N'rating'),
	(N'books', N'horas_lectura_estimadas', N'estimated_reading_hours'),
	(N'books', N'id_usuario_autor', N'author_id'),
	(N'books', N'fecha_modifica', N'updated_at'),
	(N'books', N'es_historia_pagada', N'is_paid'),
	(N'book_categories', N'id_libro', N'book_id'),
	(N'book_categories', N'id_categoria', N'category_id'),
	(N'chapters', N'id_capitulo', N'id'),
	(N'chapters', N'id_libro', N'book_id'),
	(N'chapters', N'titulo', N'title'),
	(N'chapters', N'contenido', N'content');

DECLARE @table SYSNAME, @old SYSNAME, @new SYSNAME, @path NVARCHAR(400);
DECLARE column_cursor CURSOR LOCAL FAST_FORWARD FOR SELECT table_name, old_name, new_name FROM @columns;
OPEN column_cursor;
FETCH NEXT FROM column_cursor INTO @table, @old, @new;
WHILE @@FETCH_STATUS = 0
BEGIN
	IF COL_LENGTH(N'dbo.' + @table, @old) IS NOT NULL
	BEGIN
		SET @path = N'dbo.' + @table + N'.' + @old;
		EXEC sp_rename @path, @new, N'COLUMN';
	END
	FETCH NEXT FROM column_cursor INTO @table, @old, @new;
END
CLOSE column_cursor;
DEALLOCATE column_cursor;

-- Primary and foreign keys (old name, new name)
DECLARE @constraints TABLE (old_name SYSNAME, new_name SYSNAME);
INSERT INTO @constraints VALUES
	(N'PK_TipoMembresia', N'PK_membership_tiers'),
	(N'PK_WUsuario', N'PK_users'),
	(N'PK_WCategoria', N'PK_categories'),
	(N'PK_WLibro', N'PK_books'),
	(N'FK_IdUsuarioAutor', N'FK_books_users'),
	(N'PK_LibroCategoria', N'PK_book_categories'),
	(N'FK_Libro', N'FK_book_categories_books'),
	(N'FK_Categoria', N'FK_book_categories_categories'),
	(N'PK_capitulos', N'PK_chapters'),
	(N'FK_LibroCapitulos', N'FK_chapters_books');

DECLARE constraint_cursor CURSOR LOCAL FAST_FORWARD FOR SELECT old_name, new_name FROM @constraints;
OPEN constraint_cursor;
FETCH NEXT FROM constraint_cursor INTO @old, @new;
WHILE @@FETCH_STATUS = 0
BEGIN
	IF OBJECT_ID(N'dbo.' + @old) IS NOT NULL
	BEGIN
		SET @path = N'dbo.' + @old;
		EXEC sp_rename @path, @new, N'OBJECT';
	END
	FETCH NEXT FROM constraint_cursor INTO @old, @new;
END
CLOSE constraint_cursor;
DEALLOCATE constraint_cursor;

-- Membership FK: recreated without ON DELETE/UPDATE CASCADE (deleting a tier used to delete its users).
IF OBJECT_ID(N'dbo.FK_TipoMembresia', N'F') IS NOT NULL
	ALTER TABLE dbo.users DROP CONSTRAINT FK_TipoMembresia;
IF OBJECT_ID(N'dbo.FK_users_membership_tiers', N'F') IS NULL
	ALTER TABLE dbo.users ADD CONSTRAINT FK_users_membership_tiers
		FOREIGN KEY (membership_tier_id) REFERENCES dbo.membership_tiers (id);

-- Role codes 'A'/'L' become 'Writer'/'Reader'. The column default blocks ALTER COLUMN, so drop it first.
DECLARE @sql NVARCHAR(MAX);
IF COL_LENGTH(N'dbo.users', N'role') < 10
BEGIN
	SELECT @sql = N'ALTER TABLE dbo.users DROP CONSTRAINT ' + QUOTENAME(dc.name)
	FROM sys.default_constraints dc
	JOIN sys.columns c ON c.object_id = dc.parent_object_id AND c.column_id = dc.parent_column_id
	WHERE dc.parent_object_id = OBJECT_ID(N'dbo.users') AND c.name = N'role';
	IF @sql IS NOT NULL EXEC sp_executesql @sql;

	ALTER TABLE dbo.users ALTER COLUMN role VARCHAR(10) NOT NULL;
	ALTER TABLE dbo.users ADD CONSTRAINT DF_users_role DEFAULT ('Reader') FOR role;
END
UPDATE dbo.users SET role = CASE role WHEN 'A' THEN 'Writer' ELSE 'Reader' END WHERE role IN ('A', 'L');

-- Internal categories (used only by the community book) replace the hard-coded ids 16-20 in the API.
IF COL_LENGTH(N'dbo.categories', N'is_internal') IS NULL
BEGIN
	ALTER TABLE dbo.categories ADD is_internal BIT NOT NULL CONSTRAINT DF_categories_is_internal DEFAULT (0);
	-- Dynamic SQL: the column does not exist when this batch is compiled.
	EXEC sp_executesql N'UPDATE dbo.categories SET is_internal = 1 WHERE id BETWEEN 16 AND 20;';
END

-- Default constraints had system-generated names (DF__w_libros__vistas__...): name them DF_<table>_<column>.
DECLARE @default SYSNAME;
DECLARE default_cursor CURSOR LOCAL FAST_FORWARD FOR
	SELECT dc.name, t.name, c.name
	FROM sys.default_constraints dc
	JOIN sys.tables t ON t.object_id = dc.parent_object_id
	JOIN sys.columns c ON c.object_id = dc.parent_object_id AND c.column_id = dc.parent_column_id
	WHERE t.name IN (N'users', N'categories', N'books') AND dc.name <> N'DF_' + t.name + N'_' + c.name;
OPEN default_cursor;
FETCH NEXT FROM default_cursor INTO @default, @table, @new;
WHILE @@FETCH_STATUS = 0
BEGIN
	SET @path = N'dbo.' + @default;
	SET @new = N'DF_' + @table + N'_' + @new;
	EXEC sp_rename @path, @new, N'OBJECT';
	FETCH NEXT FROM default_cursor INTO @default, @table, @new;
END
CLOSE default_cursor;
DEALLOCATE default_cursor;

COMMIT TRANSACTION;
GO

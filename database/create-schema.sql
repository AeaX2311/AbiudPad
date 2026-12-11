USE master
GO

/*
USE master
GO
DROP DATABASE AbiudPad
*/

CREATE DATABASE [AbiudPad]
GO

USE [AbiudPad]
GO

CREATE TABLE membership_tiers (
	id INT IDENTITY(1, 1) NOT NULL,
	name VARCHAR(50) NOT NULL,

	CONSTRAINT PK_membership_tiers PRIMARY KEY CLUSTERED (id)
);

CREATE TABLE users (
	id INT IDENTITY(1, 1) NOT NULL,
	name VARCHAR(100) NOT NULL,
	email VARCHAR(200) NOT NULL,
	birth_date DATE NOT NULL,
	password_hash VARCHAR(255) NOT NULL,
	role VARCHAR(10) NOT NULL CONSTRAINT DF_users_role DEFAULT ('Reader'),
	membership_tier_id INT NOT NULL CONSTRAINT DF_users_membership_tier_id DEFAULT (1),

	CONSTRAINT PK_users PRIMARY KEY CLUSTERED (id),
	-- No cascade: deleting a membership tier must not delete its users.
	CONSTRAINT FK_users_membership_tiers FOREIGN KEY (membership_tier_id) REFERENCES membership_tiers (id)
);

CREATE TABLE categories (
	id INT IDENTITY(1, 1) NOT NULL,
	name VARCHAR(100) NOT NULL,
	-- Internal categories belong to the community book and are not offered to writers.
	is_internal BIT NOT NULL CONSTRAINT DF_categories_is_internal DEFAULT (0),

	CONSTRAINT PK_categories PRIMARY KEY CLUSTERED (id)
);

CREATE TABLE books (
	id INT IDENTITY(1, 1) NOT NULL,
	title VARCHAR(100) NOT NULL,
	cover_file_name VARCHAR(200) NULL,
	description VARCHAR(500) NOT NULL,
	views INT NOT NULL CONSTRAINT DF_books_views DEFAULT (0),
	rating DECIMAL(2, 1) NOT NULL CONSTRAINT DF_books_rating DEFAULT (0),
	estimated_reading_hours DECIMAL(6, 1) NOT NULL CONSTRAINT DF_books_estimated_reading_hours DEFAULT (1),
	author_id INT NOT NULL,
	updated_at DATETIME NOT NULL,
	is_paid BIT NOT NULL CONSTRAINT DF_books_is_paid DEFAULT (0),

	CONSTRAINT PK_books PRIMARY KEY CLUSTERED (id),
	CONSTRAINT FK_books_users FOREIGN KEY (author_id) REFERENCES users (id)
		ON DELETE CASCADE
		ON UPDATE CASCADE
);

CREATE TABLE book_categories (
	book_id INT NOT NULL,
	category_id INT NOT NULL,

	CONSTRAINT PK_book_categories PRIMARY KEY CLUSTERED (book_id, category_id),
	CONSTRAINT FK_book_categories_books FOREIGN KEY (book_id) REFERENCES books (id)
		ON DELETE CASCADE
		ON UPDATE CASCADE,
	CONSTRAINT FK_book_categories_categories FOREIGN KEY (category_id) REFERENCES categories (id)
		ON DELETE CASCADE
		ON UPDATE CASCADE
);

-- Chapter ids are numbered per book (1, 2, ...); the API allocates them under a lock on the book row.
CREATE TABLE chapters (
	id INT NOT NULL,
	book_id INT NOT NULL,
	title VARCHAR(50) NOT NULL,
	content VARCHAR(MAX) NOT NULL,

	CONSTRAINT PK_chapters PRIMARY KEY (id, book_id),
	CONSTRAINT FK_chapters_books FOREIGN KEY (book_id) REFERENCES books (id)
		ON DELETE CASCADE
		ON UPDATE CASCADE
);
GO

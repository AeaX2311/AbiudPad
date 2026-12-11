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

CREATE TABLE w_tipos_memebresias (
	id_tipo_membresia INTEGER IDENTITY NOT NULL,
	descripcion VARCHAR(50) NOT NULL,

	CONSTRAINT PK_TipoMembresia PRIMARY KEY CLUSTERED(id_tipo_membresia)
);

CREATE TABLE w_usuarios(
	id_usuario INT IDENTITY(1, 1) NOT NULL,
	nombre VARCHAR(100) NOT NULL,
	correo_electronico VARCHAR(200) NOT NULL,
	fecha_nacimiento DATE NOT NULL,
	contrasenia VARCHAR(255) NOT NULL,
	tipo_usuario VARCHAR(1) NOT NULL DEFAULT('L'),
	id_tipo_membresia INTEGER NOT NULL DEFAULT 1,

	CONSTRAINT PK_WUsuario PRIMARY KEY CLUSTERED(id_usuario),
	CONSTRAINT FK_TipoMembresia FOREIGN KEY (id_tipo_membresia) REFERENCES w_tipos_memebresias (id_tipo_membresia)
		ON DELETE CASCADE
		ON UPDATE CASCADE
);

CREATE TABLE w_categorias(
	id_categoria INT IDENTITY(1, 1) NOT NULL,
	nombre VARCHAR(100) NOT NULL,

	CONSTRAINT PK_WCategoria PRIMARY KEY CLUSTERED(id_categoria)
);

CREATE TABLE w_libros(
	id_libro INT IDENTITY(1, 1) NOT NULL,
	nombre VARCHAR(100) NOT NULL,
	portada_nombre_imagen VARCHAR(200) NULL,
	descripcion VARCHAR(500) NOT NULL,
	vistas INT NOT NULL DEFAULT 0,
	estrellas DECIMAL(2, 1) NOT NULL DEFAULT 0,
	horas_lectura_estimadas DECIMAL(6, 1) NOT NULL DEFAULT 1,
	id_usuario_autor INT NOT NULL,
	fecha_modifica DATETIME NOT NULL,
	es_historia_pagada BIT NOT NULL DEFAULT 0,
		
	CONSTRAINT PK_WLibro PRIMARY KEY CLUSTERED(id_libro),
	CONSTRAINT FK_IdUsuarioAutor FOREIGN KEY (id_usuario_autor) REFERENCES w_usuarios (id_usuario)
		ON DELETE CASCADE
		ON UPDATE CASCADE
);

CREATE TABLE w_libro_categoria_r(
	id_libro INT NOT NULL,
	id_categoria INT NOT NULL,

	CONSTRAINT PK_LibroCategoria PRIMARY KEY CLUSTERED (id_libro, id_categoria),
	CONSTRAINT FK_Libro FOREIGN KEY(id_libro) REFERENCES w_libros (id_libro)
		ON DELETE CASCADE
		ON UPDATE CASCADE,
	CONSTRAINT FK_Categoria FOREIGN KEY(id_categoria) REFERENCES w_categorias (id_categoria)
		ON DELETE CASCADE
		ON UPDATE CASCADE
);

CREATE TABLE w_capitulos(
	id_capitulo INT NOT NULL,
	id_libro INT NOT NULL,
	titulo VARCHAR(50) NOT NULL,
	contenido VARCHAR(MAX) NOT NULL,

	CONSTRAINT PK_capitulos PRIMARY KEY (id_capitulo, id_libro),
	CONSTRAINT FK_LibroCapitulos FOREIGN KEY(id_libro) REFERENCES w_libros (id_libro)
		ON DELETE CASCADE
		ON UPDATE CASCADE,
);
GO

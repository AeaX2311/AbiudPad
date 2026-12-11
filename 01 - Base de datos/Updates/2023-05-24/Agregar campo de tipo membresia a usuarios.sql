USE AbiudPad
GO

-- Crear tabla de membresias
	CREATE TABLE w_tipos_memebresias (
		id_tipo_membresia INTEGER IDENTITY NOT NULL,
		descripcion VARCHAR(50) NOT NULL,

		CONSTRAINT PK_TipoMembresia PRIMARY KEY CLUSTERED(id_tipo_membresia)
	);
GO

-- Agregar tipos de membresia
	INSERT INTO w_tipos_memebresias (descripcion)
	VALUES ('Basica');

	INSERT INTO w_tipos_memebresias (descripcion)
	VALUES ('Premium');

	INSERT INTO w_tipos_memebresias (descripcion)
	VALUES ('Premium+');
GO

-- Agregar campo membresia a usuarios
	ALTER TABLE w_usuarios
	ADD id_tipo_membresia INTEGER NOT NULL
	DEFAULT 1;
GO

-- Agregar FK
	ALTER TABLE w_usuarios
	ADD CONSTRAINT FK_TipoMembresia FOREIGN KEY (id_tipo_membresia)
      REFERENCES w_tipos_memebresias (id_tipo_membresia)
      ON DELETE CASCADE
      ON UPDATE CASCADE;
GO

-- Comprobar
	SELECT * FROM w_tipos_memebresias
	SELECT id_tipo_membresia FROM w_usuarios
GO
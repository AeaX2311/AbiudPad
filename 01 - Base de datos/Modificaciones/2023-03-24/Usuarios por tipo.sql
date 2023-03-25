USE Wattpad
GO

DROP TABLE w_usuarios
GO

CREATE TABLE w_usuarios(
	correo_electronico VARCHAR(200) NOT NULL PRIMARY KEY,
	nombre VARCHAR(100) NOT NULL,
	fecha_nacimiento DATE NOT NULL,
	contrasenia VARCHAR(50) NOT NULL,
	tipo_usuario VARCHAR(1) NOT NULL DEFAULT('L')
);
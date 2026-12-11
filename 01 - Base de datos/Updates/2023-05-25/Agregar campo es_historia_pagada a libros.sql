USE AbiudPad
GO

-- Agregar el campo
	ALTER TABLE w_libros
	ADD es_historia_pagada BIT NOT NULL
	DEFAULT 0
GO

-- Actualizar los libros para el primer autor
	UPDATE w_libros SET
		es_historia_pagada = 1
	WHERE id_usuario_autor = 1
GO
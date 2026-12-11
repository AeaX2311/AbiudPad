USE [AbiudPad]
GO

-- Agregar "Libro" comunidad
INSERT INTO w_usuarios(nombre, correo_electronico, fecha_nacimiento, contrasenia, tipo_usuario) 
VALUES('AbiudPad', 'comunidad@abiudpad.example', GETDATE(), 'AQAAAAEAACcQAAAAENX6+0cG0EeHkGsIjO+kI8wKpVA0x1ld2Lu2nubmPZ23mIp+i/8GZMhWQXzc/rjvAQ==', 'A')

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(10, 'Comunidad AbiudPad', 'ComunidadAbiudPad.svg', 5, 1, 100, 'Bienvenida a la historia de la Comunidad AbiudPad: aquí publicamos anuncios, retos de escritura y consejos para lectores y escritores. Todo el contenido es ficticio y forma parte de esta demo.', GETDATE())

INSERT INTO w_categorias(nombre) VALUES ('AbiudPad')--16
INSERT INTO w_categorias(nombre) VALUES ('Comunidad')--17
INSERT INTO w_categorias(nombre) VALUES ('Lectura')--18
INSERT INTO w_categorias(nombre) VALUES ('Escritores')--19
INSERT INTO w_categorias(nombre) VALUES ('Tips')--20

INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(16, 16)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(16, 17)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(16, 18)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(16, 19)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(16, 20)

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido) 
VALUES (1, 16, '¡Bienvenida a la Comunidad AbiudPad!', '¡Hola, comunidad!
Este es el lugar donde compartimos novedades, retos de escritura y recomendaciones de lectura.
Cada mes publicaremos un reto nuevo. El primero es sencillo: escribe una historia de menos de 300 palabras que empiece con la frase «Nadie esperaba que lloviera hacia arriba».
No hay premios ni sorteos: solo la oportunidad de leernos y comentar.
Agrega esta historia a tu biblioteca para no perderte ninguna actualización.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido) 
VALUES (2, 16, '10 cosas para hacer en tu primer mes en AbiudPad', '1. Completa tu perfil con una descripción corta.
2. Agrega tres historias a tu biblioteca.
3. Lee el primer capítulo de una historia de un género que nunca has probado.
4. Sigue a un autor que te guste.
5. Deja un comentario amable en un capítulo.
6. Crea tu primera lista de lectura.
7. Escribe un microrrelato para el reto del mes.
8. Prueba el modo de lectura nocturno.
9. Revisa la sección de ayuda si tienes dudas.
10. Invita a una amiga o amigo que también ame las historias.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido) 
VALUES (3, 16, 'Únete al equipo de embajadores', 'Hola, comunidad:
El equipo de embajadores de AbiudPad está formado por lectores y escritores voluntarios que ayudan a dar la bienvenida a quienes llegan.
Organizan retos, recomiendan historias y responden dudas en los comentarios.
Si te gusta acompañar a otras personas en su camino como escritoras, deja un comentario en este capítulo contándonos qué te gustaría aportar.
¡Gracias por hacer de AbiudPad un lugar para contar historias!');

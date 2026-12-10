USE [Wattpad]
GO

--------------------------------------------USUARIOS QUE SON AUTORES
INSERT INTO w_usuarios(nombre, correo_electronico, fecha_nacimiento, contrasenia, tipo_usuario) VALUES('Esther A.', 'esther@wp.com', GETDATE(), 'AQAAAAEAACcQAAAAEBrfe5xBLP831xArdMt4GmYKK0vVgzaq6cvVp1svge9qeAfb2yp0pWCWIk3LbCV/Vw==', 'A')
INSERT INTO w_usuarios(nombre, correo_electronico, fecha_nacimiento, contrasenia, tipo_usuario) VALUES('Genesis V.', 'genesis@wp.com', GETDATE(), 'AQAAAAEAACcQAAAAEAmacAHzzCmLbD7d4vAAO3oCPfHS8reVmRkXwAXSm1qRTm7kBy7ei7PhWwjtzoROcw==', 'A')
INSERT INTO w_usuarios(nombre, correo_electronico, fecha_nacimiento, contrasenia, tipo_usuario) VALUES('Juan S.', 'juan@wp.com', GETDATE(), 'AQAAAAEAACcQAAAAECV6wAt5boUAeu15/27gJ+IEHXULVsvwMxy+qbPm7gh+1ih39AhWb/A9PLLf6r3IHA==', 'A')
INSERT INTO w_usuarios(nombre, correo_electronico, fecha_nacimiento, contrasenia, tipo_usuario) VALUES('Ximena B.', 'ximena@wp.com', GETDATE(), 'AQAAAAEAACcQAAAAEKWPTLGK80MFTCwlC3TZq2y9BxtxuyhZ3Mf4KZrpSw2ubLyGsVAr18qf18dSxZTMzw==', 'A')
INSERT INTO w_usuarios(nombre, correo_electronico, fecha_nacimiento, contrasenia, tipo_usuario) VALUES('Nancy A.', 'nancy@wp.com', GETDATE(), 'AQAAAAEAACcQAAAAEEZ4GyaJexNiEW7d7zHSjNw8Wy1iodjdtqlhZCgr7IlV9BVgELU7D2JJA4c2FnLhnw==', 'A')
INSERT INTO w_usuarios(nombre, correo_electronico, fecha_nacimiento, contrasenia, tipo_usuario) VALUES('Alan C.', 'alan@wp.com', GETDATE(), 'AQAAAAEAACcQAAAAEMwX/MijYPTMu3C4FezaX4jDc0RCzlHxLzpZfqe51LGWF6t9O3AIPLPfqpZv4WGEyQ==', 'A')
INSERT INTO w_usuarios(nombre, correo_electronico, fecha_nacimiento, contrasenia, tipo_usuario) VALUES('Pedro R.', 'pedro@wp.com', GETDATE(), 'AQAAAAEAACcQAAAAEJuvjYMxCGNTzoNPLRzH2UdsEl1fSgWRgXrdwsfEToqUyot9hCNizjw+/lMsFN+vgQ==', 'A')
INSERT INTO w_usuarios(nombre, correo_electronico, fecha_nacimiento, contrasenia, tipo_usuario) VALUES('Lupe D.', 'lupe@wp.com', GETDATE(), 'AQAAAAEAACcQAAAAEI6SVQl01V95Q9Kh9stJrmPoOUAxD+I9Wzn5HzrJXuZUvc64CFmtdgtpk3stpnj4tw==', 'A')
INSERT INTO w_usuarios(nombre, correo_electronico, fecha_nacimiento, contrasenia, tipo_usuario) VALUES('Denisse V.', 'denisse@wp.com', GETDATE(), 'AQAAAAEAACcQAAAAENhXn/LMp/0w0BvAtkNUa5ArAPOJpISdMt2he47G3HhFk+N9xIAsLd1ttF8kO8ITzg==', 'L')


--------------------------------------------LIBROS
--------------------------------------------LIBROS
INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(1, 'Steven Universe: La gema oscura', 'StevenUniverse.jpg', 5, 1, 397, 'Historia creada como una teoría, sacada de mis conclusiones, se sitúa en finales de la temporada 5 Sinopsis', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(2, 'Shepherd Moon', 'ShepherdMoon.jpg', 5, 8.2, 48600, 'On the run from the Earth government and military forces, wanted former terrorist Maddy Hawthorn seeks a new life on Mars. When she discovers plans for another terrorist attack, her only hope to prevent a global catastrophe is to seek the help of other insurgents.', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(3,  'La Diosa Griega, Female Kratos', 'Kratos.jpg', 5, 1, 397, 'Kratos aquí es una mujer llamada Bía, madre de atreus (Chico). Su esposo Faye murió y su meta es esparcir sus cenizas en lo mas alto de los 9 reinos, pero alguien mas los acompañará en su viaje', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(4, 'Laxel', 'Laxel.jpg', 4.5, 3, 117000, 'Pequeña historia corta, con un toque de inspiración de Azraiet, de "El coliseo de las bestias" ', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(5, 'El jefe de mi padre', 'JefePadre.jpg', 3.8, 1.9, 57800, 'Debí alejarme de él, ahora tengo que pagar las consecuencias de mis actos.', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(6, 'El elevador de Central Park', 'ElevadorCP.jpg', 4.9, 3, 3700000, '¿Nos odiamos o nos amamos en el elevador de Central Park?', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(7, 'Si me dices que no', 'SiNo.jpg', 4.8, 4.5, 6800000, '¿Y si descubres que el chico que te detesta en realidad está loco por ti?', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(8, 'Amelia', 'Amelia.jpg', 3.2, 0.5, 23011, 'Una madre soltera. Un mecánico sexy.', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(1, 'Yo En Pokemon Como Hermano De Dawn', 'Pokemon.jpg', 3.2, 2, 39337, 'Un tipo de 20 años vivía en su casa con su familia conformada de su padre, su madre y su hermano menor de 10 años. Un día salieron a un cumpleaños de un colega de su padre, de regreso a su casa fueron asaltados por un grupo de 2 ladrones con una pistola a la mano. Alex se interpone entre su familia y los ladrones pudiendo con ellos, pero uno se levanta y le apunta su pistola hacia él muriendo en el acto.', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(1, 'Pasiones y misiones', 'PasionesMisiones.jpg', 4, 2, 3900, 'Ser coronel de una de las organizaciones militares más importantes del país no es fácil, pero sobre todo si eres mujer, mucho más difícil la tarea. Sariah Mansour una coronel honorable, reconocida por su trabajo arduo y exitoso es el punto blanco para el general de brigada el cual al conocerla queda fascinado no solo por su belleza, sino también por su impecable trabajo en la milicia.', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(6, 'La chica sobre los tejados', 'ChicaTejados.jpg', 3.1, 0.5, 203000, 'A Red le gusta observar el mundo desde las alturas. Ningún edificio es demasiado alto ni ningún tejado demasiado escarpado. El viento azota su bufanda roja casi como si quisiese robarla, pero ella se mantiene inamovible..', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(7, 'Casada con el Jefe de la Mafia', 'CasadaMafia.jpg', 4.5, 3, 39447, 'Estefanía o Estefy como todos la conocen es una joven de 17 años que se encuentra en una situación muy difícil al estar enfermo su hermano de 6 años de leucemia y su padre con una gran deuda, un hombre aparece de la nada..', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(8, 'Cielo', 'Cielo.jpg', 3.5, 1, 303300, '- sabes - sorbí mi nariz mirándolo a los ojos - eres el tercer mate que me rechaza Vi como abría los ojos cómo platos entre abriendo los labios - no entendía porque - le dije con las lágrimas quemando mis mejillas ', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(4, 'En mi corazón / Neteyam', 'Neteyam.jpg', 4.5, 2, 30030, 'En la guerra de los caminantes del cielo contra las aldeas de los Omatikaya, peleaban sin parar disparando entre ellos y tratando de obtener la victoria y la paz, en una de esas peleas habrá una sorpresa que cambiará la vida de uno de los na-vi y la trayectoria de esta historia', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(4, 'Refugio de amor', 'RefugioAmor.jpg', 2.5, 0.3, 3400, 'Situaciones desesperadas requieren medidas extremas y Maia Williams lo sabía en carne propia, la enfermedad de su pequeña y el alto costo de su operación habían orillado a Maia a una de las decisiones más trascendentales...', GETDATE())

--INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
--VALUES(1, '', '.jpg', 4.5, 3, 3000, '', '', GETDATE())

------------------------------------------------CATEGORIAS
INSERT INTO w_categorias(nombre) VALUES ('Caricatura')--1
INSERT INTO w_categorias(nombre) VALUES ('Combates')
INSERT INTO w_categorias(nombre) VALUES ('Galaxia')
INSERT INTO w_categorias(nombre) VALUES ('Ciencia ficcion')
INSERT INTO w_categorias(nombre) VALUES ('Accion') --5
INSERT INTO w_categorias(nombre) VALUES ('Aventura')
INSERT INTO w_categorias(nombre) VALUES ('Guerra')
INSERT INTO w_categorias(nombre) VALUES ('Dioses')
INSERT INTO w_categorias(nombre) VALUES ('Amor')
INSERT INTO w_categorias(nombre) VALUES ('Misterio') --10
INSERT INTO w_categorias(nombre) VALUES ('Amistad')
INSERT INTO w_categorias(nombre) VALUES ('Drama')
INSERT INTO w_categorias(nombre) VALUES ('Humor')
INSERT INTO w_categorias(nombre) VALUES ('Secreto')
INSERT INTO w_categorias(nombre) VALUES ('Juvenil') --15

------------------------------------------RELACION LIBRO CATEGORIA
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(1, 1)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(1, 2)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(1, 3)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(1, 4)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(3, 8)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(3, 5)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(3, 6)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(3, 7)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(2, 5)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(2, 6)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(2, 7)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(4, 6)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(4, 9)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(4, 4)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(5, 9)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(5, 6)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(5, 10)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(5, 14)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(6, 9)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(6, 11)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(6, 6)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(6, 12)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(6, 13)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(6, 14)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(7, 9)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(7, 11)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(7, 12)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(7, 14)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(7, 13)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(7, 15)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(8, 9)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(8, 13)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(9, 5)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(9, 6)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(9, 7)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(10, 5)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(10, 6)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(10, 7)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(10, 9)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(10, 15)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(11, 5)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(11, 6)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(11, 11)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(11, 14)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(12, 5)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(12, 9)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(12, 13)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(13, 6)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(13, 9)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(13, 11)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(13, 4)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(14, 4)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(14, 5)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(14, 6)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(14, 9)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(14, 11)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(15, 9)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(15, 11)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(15, 12)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(15, 14)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(15, 15)

-------------------------------------------------------------CAPITULOS
-- LIBRO 1
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido) 
VALUES (1, 1, 'Capitulo 1', 'C1 
Era una mañana en Beach City, pero sobre todo tranquila para Steven el cual se levantó de su cama abrazado a su peluche el maestro de ceremonias oso. Se despertó con hambre el cual fue a la cocina de la casa para preparar unos de su desayunos favoritos, gofres con muchos pisos con nata, se sentó en una silla cercana para comérselo pero rápidamente se dio cuenta de que las gemas no estaban y le vino un recuerdo a la cabeza de por la noche (Flasback)
Steven: Ahg tengo mucho sueño... es de noche quiero irme a dormir ya.
Perla: Vale, buenas noches Steven.
Garnet: Por cierto Steven mañana no vendremos hasta por la tarde así que tendrás que estar solo.
Steven. Bueno... estaré con Peridot y Lapislázuli.
Amatista: Yo también descansaré un poco, mañana va a ser un día muy ajetreado arreglando desastres hechos por monstruitos.
Steven al recordar esto cogió y se comió de golpe los 3 pisos de gofres que él mismo preparó y rápidamente se fue de la casa para visitar a Peridot y Lapislázuli que estaban jugando con el perro (Calabaza).
Al llegar a la cima de la montaña donde se visualizaba toda Beach City le dijo a las chicas:
Steven: ¡Hey! ¿Como os va chicas?
Peridot: ¡¿Porqué has venido así de repente?! 
Steven: Eh... es que...
Lapis: Tranquila Peridot, a venido a visitarnos.
Steven: Eh... ¿me voy mejor?
Peridot: Nah, acabas de venir, así que te enseñaré el telescopio que acabo de crear.
Y en entonces Peridot se hecha a un lado y le muestra el telescopio a  Steven
Peridot: Aquí lo tienes, ¿no es una maravilla?
Steven: Eh... sí, ¿pero para qué lo quieres?
Peridot: Echo de menos mirar la galaxia y los planetas...
Lapis: Yo ya pasé eso... tengo más de 6000 años
Steven: Oh ¡¡¡pero sigues siendo muy guapa!!!, oigan qué os parece si jugamos con...
bueno lo que tengáis.
Lapis: La Calabaza perrito
Peridot: Sí, un bicho muy raro
Steven: Pues juguemos a pillar
Y así estuvieron durante un buen rato hasta que se hizo mediodía y empezó a tener hambre:
Steven: Chicas voy a visitar a mi padre
Lapislázuli y Peridot: Adiós Steven
Steven se fue lo más rápido que pudo hasta donde estaba su padre (Greg), que estaba limpiando la furgoneta al llegar dice:
Steven: ¡Papá!
Greg: ¡Steven! ¿como estás colega?
Steven: Bueno, las gemas se fueron de misión desde esta madrugada y desperté solo en la casa
Greg: Bueno, ¿pues que hacemos?
Steven: Vamos por unas patatas fritas en el puesto
Greg: Ok vamos
Y fueron al puesto y los dos se pidieron sus patatas, y mientras se las comían dando una vuelta por la playa Steven dijo:
Steven: Papá, ya que pasamos mucho tiempos juntos quiero hacerte una pregunta
Greg: ¿Si?
Steven: ¿Cómo seria si yo hubiera tenido un hermano?
Greg: ....
Greg: Eh..., oye ya se está haciendo tarde yo tengo que volver al curro de limpiar la furgo
Y en ese momento se fue corriendo sin dejar que Steven contestara y pensó que a lo mejor las gemas ya habían vuelto a casa por lo cual decidió investigar.
Al llegar a casa vio que las gemas no regresaron con lo cual, cogió su móvil para charlar un poco con su amada Connie Maheswaran y charlaron de una serie de TV.
Se hizo tarde y Steven ya estaba desesperado y en ese mismo momento las gemas regresan mediante el teletransportador y dijo:
Steven: ¡Chicas! ¿porqué tardasteis tanto?
Garnet: La cosa se puso fea y tuvimos que luchar
Steven: ¡Y porqué no me llevasteis! ;(
  Perla: El monstruo era muy peligroso... podría haberte hecho daño
Steven: Ya, ¡pero tengo el escudo!
Amatista: Bueeeeeno, ya será la próxima vez... tranqui Stivin 
Steven: Jo..., ¿Qué es eso?
Al momento se escuchaba a toda la gente de Beach City en las orillas de la playa y estaban mirando algo en el cielo, Steven fue a investigar.
Al meterse entre la avalancha de gente pregunta a Ronaldo (El del puesto de fritangas)
Steven: ¿Qué ocurre?
Ronaldo: ¡Steven! mira eso...
Steven: ¿A donde?
Ronaldo: Al cielo idiota...
Steven al mirar al cielo ve como una nave esférica negra de unos 200 metros se acercaba al sol como si quisiera taparlo y Steven dijo...
Steven: Espera, tengo una amiga con microscopio, voy a pedir que lo traiga
Steven fue de nuevo a donde estaba Peridot y Lapis y dijo desesperado:
Steven: Chicas!!!! Una nave se está aproximando!!!, Peridot porfa déjame el microscopio un momento
Peridot: Vamos!
Peridot mira atrás y dice: 
Peridot: Lapis, ¿te vienes?
Lapis: ..., no, yo se quien viene en esa nave... (llorando)
Steven: ¿Quien?
Peridot: ¡NO HAY TIEMPO!
Corriendo de vuelta a la playa donde estaban los habitantes de Beach City Steven dice:
Steven: Voy a avisar a las gemas!!!
Corriendo lo más rápido que puede, entra a la casa y les dice a las gemas que rápidamente se asomen a ver la nave que viene.
Cuando las gemas llegan, Steven dice:
Steven: Peridot, mira a traves del telescopio para saber que viene
Peridot comprueba por el telescopio y dice que la nave no es del planeta Madre
Perla: Deja que compruebe yo...
Perla mira el telescopio y grita...
Perla: ¡¡¡¡NO PUEDE SER!!!!
Amatista: Me as asustado!!!! Qué ocurre?
Perla: ... h.a llegado Rosven...
Garnet: ....');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 1, 'Capitulo 2', 'C2 
Era una mañana en Beach City, pero sobre todo tranquila para Steven el cual se levantó de su cama abrazado a su peluche el maestro de ceremonias oso. Se despertó con hambre el cual fue a la cocina de la casa para preparar unos de su desayunos favoritos, gofres con muchos pisos con nata, se sentó en una silla cercana para comérselo pero rápidamente se dio cuenta de que las gemas no estaban y le vino un recuerdo a la cabeza de por la noche (Flasback)
Steven: Ahg tengo mucho sueño... es de noche quiero irme a dormir ya.
Perla: Vale, buenas noches Steven.
Garnet: Por cierto Steven mañana no vendremos hasta por la tarde así que tendrás que estar solo.
Steven. Bueno... estaré con Peridot y Lapislázuli.
Amatista: Yo también descansaré un poco, mañana va a ser un día muy ajetreado arreglando desastres hechos por monstruitos.
Steven al recordar esto cogió y se comió de golpe los 3 pisos de gofres que él mismo preparó y rápidamente se fue de la casa para visitar a Peridot y Lapislázuli que estaban jugando con el perro (Calabaza).
Al llegar a la cima de la montaña donde se visualizaba toda Beach City le dijo a las chicas:
Steven: ¡Hey! ¿Como os va chicas?
Peridot: ¡¿Porqué has venido así de repente?! 
Steven: Eh... es que...
Lapis: Tranquila Peridot, a venido a visitarnos.
Steven: Eh... ¿me voy mejor?
Peridot: Nah, acabas de venir, así que te enseñaré el telescopio que acabo de crear.
Y en entonces Peridot se hecha a un lado y le muestra el telescopio a  Steven
Peridot: Aquí lo tienes, ¿no es una maravilla?
Steven: Eh... sí, ¿pero para qué lo quieres?
Peridot: Echo de menos mirar la galaxia y los planetas...
Lapis: Yo ya pasé eso... tengo más de 6000 años
Steven: Oh ¡¡¡pero sigues siendo muy guapa!!!, oigan qué os parece si jugamos con...
bueno lo que tengáis.
Lapis: La Calabaza perrito
Peridot: Sí, un bicho muy raro
Steven: Pues juguemos a pillar
Y así estuvieron durante un buen rato hasta que se hizo mediodía y empezó a tener hambre:
Steven: Chicas voy a visitar a mi padre
Lapislázuli y Peridot: Adiós Steven
Steven se fue lo más rápido que pudo hasta donde estaba su padre (Greg), que estaba limpiando la furgoneta al llegar dice:
Steven: ¡Papá!
Greg: ¡Steven! ¿como estás colega?
Steven: Bueno, las gemas se fueron de misión desde esta madrugada y desperté solo en la casa
Greg: Bueno, ¿pues que hacemos?
Steven: Vamos por unas patatas fritas en el puesto
Greg: Ok vamos
Y fueron al puesto y los dos se pidieron sus patatas, y mientras se las comían dando una vuelta por la playa Steven dijo:
Steven: Papá, ya que pasamos mucho tiempos juntos quiero hacerte una pregunta
Greg: ¿Si?
Steven: ¿Cómo seria si yo hubiera tenido un hermano?
Greg: ....
Greg: Eh..., oye ya se está haciendo tarde yo tengo que volver al curro de limpiar la furgo
Y en ese momento se fue corriendo sin dejar que Steven contestara y pensó que a lo mejor las gemas ya habían vuelto a casa por lo cual decidió investigar.
Al llegar a casa vio que las gemas no regresaron con lo cual, cogió su móvil para charlar un poco con su amada Connie Maheswaran y charlaron de una serie de TV.
Se hizo tarde y Steven ya estaba desesperado y en ese mismo momento las gemas regresan mediante el teletransportador y dijo:
Steven: ¡Chicas! ¿porqué tardasteis tanto?
Garnet: La cosa se puso fea y tuvimos que luchar
Steven: ¡Y porqué no me llevasteis! ;(
  Perla: El monstruo era muy peligroso... podría haberte hecho daño
Steven: Ya, ¡pero tengo el escudo!
Amatista: Bueeeeeno, ya será la próxima vez... tranqui Stivin 
Steven: Jo..., ¿Qué es eso?
Al momento se escuchaba a toda la gente de Beach City en las orillas de la playa y estaban mirando algo en el cielo, Steven fue a investigar.
Al meterse entre la avalancha de gente pregunta a Ronaldo (El del puesto de fritangas)
Steven: ¿Qué ocurre?
Ronaldo: ¡Steven! mira eso...
Steven: ¿A donde?
Ronaldo: Al cielo idiota...
Steven al mirar al cielo ve como una nave esférica negra de unos 200 metros se acercaba al sol como si quisiera taparlo y Steven dijo...
Steven: Espera, tengo una amiga con microscopio, voy a pedir que lo traiga
Steven fue de nuevo a donde estaba Peridot y Lapis y dijo desesperado:
Steven: Chicas!!!! Una nave se está aproximando!!!, Peridot porfa déjame el microscopio un momento
Peridot: Vamos!
Peridot mira atrás y dice: 
Peridot: Lapis, ¿te vienes?
Lapis: ..., no, yo se quien viene en esa nave... (llorando)
Steven: ¿Quien?
Peridot: ¡NO HAY TIEMPO!
Corriendo de vuelta a la playa donde estaban los habitantes de Beach City Steven dice:
Steven: Voy a avisar a las gemas!!!
Corriendo lo más rápido que puede, entra a la casa y les dice a las gemas que rápidamente se asomen a ver la nave que viene.
Cuando las gemas llegan, Steven dice:
Steven: Peridot, mira a traves del telescopio para saber que viene
Peridot comprueba por el telescopio y dice que la nave no es del planeta Madre
Perla: Deja que compruebe yo...
Perla mira el telescopio y grita...
Perla: ¡¡¡¡NO PUEDE SER!!!!
Amatista: Me as asustado!!!! Qué ocurre?
Perla: ... h.a llegado Rosven...
Garnet: ....');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 1, 'Capitulo 3', 'C3 
Era una mañana en Beach City, pero sobre todo tranquila para Steven el cual se levantó de su cama abrazado a su peluche el maestro de ceremonias oso. Se despertó con hambre el cual fue a la cocina de la casa para preparar unos de su desayunos favoritos, gofres con muchos pisos con nata, se sentó en una silla cercana para comérselo pero rápidamente se dio cuenta de que las gemas no estaban y le vino un recuerdo a la cabeza de por la noche (Flasback)
Steven: Ahg tengo mucho sueño... es de noche quiero irme a dormir ya.
Perla: Vale, buenas noches Steven.
Garnet: Por cierto Steven mañana no vendremos hasta por la tarde así que tendrás que estar solo.
Steven. Bueno... estaré con Peridot y Lapislázuli.
Amatista: Yo también descansaré un poco, mañana va a ser un día muy ajetreado arreglando desastres hechos por monstruitos.
Steven al recordar esto cogió y se comió de golpe los 3 pisos de gofres que él mismo preparó y rápidamente se fue de la casa para visitar a Peridot y Lapislázuli que estaban jugando con el perro (Calabaza).
Al llegar a la cima de la montaña donde se visualizaba toda Beach City le dijo a las chicas:
Steven: ¡Hey! ¿Como os va chicas?
Peridot: ¡¿Porqué has venido así de repente?! 
Steven: Eh... es que...
Lapis: Tranquila Peridot, a venido a visitarnos.
Steven: Eh... ¿me voy mejor?
Peridot: Nah, acabas de venir, así que te enseñaré el telescopio que acabo de crear.
Y en entonces Peridot se hecha a un lado y le muestra el telescopio a  Steven
Peridot: Aquí lo tienes, ¿no es una maravilla?
Steven: Eh... sí, ¿pero para qué lo quieres?
Peridot: Echo de menos mirar la galaxia y los planetas...
Lapis: Yo ya pasé eso... tengo más de 6000 años
Steven: Oh ¡¡¡pero sigues siendo muy guapa!!!, oigan qué os parece si jugamos con...
bueno lo que tengáis.
Lapis: La Calabaza perrito
Peridot: Sí, un bicho muy raro
Steven: Pues juguemos a pillar
Y así estuvieron durante un buen rato hasta que se hizo mediodía y empezó a tener hambre:
Steven: Chicas voy a visitar a mi padre
Lapislázuli y Peridot: Adiós Steven
Steven se fue lo más rápido que pudo hasta donde estaba su padre (Greg), que estaba limpiando la furgoneta al llegar dice:
Steven: ¡Papá!
Greg: ¡Steven! ¿como estás colega?
Steven: Bueno, las gemas se fueron de misión desde esta madrugada y desperté solo en la casa
Greg: Bueno, ¿pues que hacemos?
Steven: Vamos por unas patatas fritas en el puesto
Greg: Ok vamos
Y fueron al puesto y los dos se pidieron sus patatas, y mientras se las comían dando una vuelta por la playa Steven dijo:
Steven: Papá, ya que pasamos mucho tiempos juntos quiero hacerte una pregunta
Greg: ¿Si?
Steven: ¿Cómo seria si yo hubiera tenido un hermano?
Greg: ....
Greg: Eh..., oye ya se está haciendo tarde yo tengo que volver al curro de limpiar la furgo
Y en ese momento se fue corriendo sin dejar que Steven contestara y pensó que a lo mejor las gemas ya habían vuelto a casa por lo cual decidió investigar.
Al llegar a casa vio que las gemas no regresaron con lo cual, cogió su móvil para charlar un poco con su amada Connie Maheswaran y charlaron de una serie de TV.
Se hizo tarde y Steven ya estaba desesperado y en ese mismo momento las gemas regresan mediante el teletransportador y dijo:
Steven: ¡Chicas! ¿porqué tardasteis tanto?
Garnet: La cosa se puso fea y tuvimos que luchar
Steven: ¡Y porqué no me llevasteis! ;(
  Perla: El monstruo era muy peligroso... podría haberte hecho daño
Steven: Ya, ¡pero tengo el escudo!
Amatista: Bueeeeeno, ya será la próxima vez... tranqui Stivin 
Steven: Jo..., ¿Qué es eso?
Al momento se escuchaba a toda la gente de Beach City en las orillas de la playa y estaban mirando algo en el cielo, Steven fue a investigar.
Al meterse entre la avalancha de gente pregunta a Ronaldo (El del puesto de fritangas)
Steven: ¿Qué ocurre?
Ronaldo: ¡Steven! mira eso...
Steven: ¿A donde?
Ronaldo: Al cielo idiota...
Steven al mirar al cielo ve como una nave esférica negra de unos 200 metros se acercaba al sol como si quisiera taparlo y Steven dijo...
Steven: Espera, tengo una amiga con microscopio, voy a pedir que lo traiga
Steven fue de nuevo a donde estaba Peridot y Lapis y dijo desesperado:
Steven: Chicas!!!! Una nave se está aproximando!!!, Peridot porfa déjame el microscopio un momento
Peridot: Vamos!
Peridot mira atrás y dice: 
Peridot: Lapis, ¿te vienes?
Lapis: ..., no, yo se quien viene en esa nave... (llorando)
Steven: ¿Quien?
Peridot: ¡NO HAY TIEMPO!
Corriendo de vuelta a la playa donde estaban los habitantes de Beach City Steven dice:
Steven: Voy a avisar a las gemas!!!
Corriendo lo más rápido que puede, entra a la casa y les dice a las gemas que rápidamente se asomen a ver la nave que viene.
Cuando las gemas llegan, Steven dice:
Steven: Peridot, mira a traves del telescopio para saber que viene
Peridot comprueba por el telescopio y dice que la nave no es del planeta Madre
Perla: Deja que compruebe yo...
Perla mira el telescopio y grita...
Perla: ¡¡¡¡NO PUEDE SER!!!!
Amatista: Me as asustado!!!! Qué ocurre?
Perla: ... h.a llegado Rosven...
Garnet: ....');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (4, 1, 'Capitulo 4', 'C4 
Era una mañana en Beach City, pero sobre todo tranquila para Steven el cual se levantó de su cama abrazado a su peluche el maestro de ceremonias oso. Se despertó con hambre el cual fue a la cocina de la casa para preparar unos de su desayunos favoritos, gofres con muchos pisos con nata, se sentó en una silla cercana para comérselo pero rápidamente se dio cuenta de que las gemas no estaban y le vino un recuerdo a la cabeza de por la noche (Flasback)
Steven: Ahg tengo mucho sueño... es de noche quiero irme a dormir ya.
Perla: Vale, buenas noches Steven.
Garnet: Por cierto Steven mañana no vendremos hasta por la tarde así que tendrás que estar solo.
Steven. Bueno... estaré con Peridot y Lapislázuli.
Amatista: Yo también descansaré un poco, mañana va a ser un día muy ajetreado arreglando desastres hechos por monstruitos.
Steven al recordar esto cogió y se comió de golpe los 3 pisos de gofres que él mismo preparó y rápidamente se fue de la casa para visitar a Peridot y Lapislázuli que estaban jugando con el perro (Calabaza).
Al llegar a la cima de la montaña donde se visualizaba toda Beach City le dijo a las chicas:
Steven: ¡Hey! ¿Como os va chicas?
Peridot: ¡¿Porqué has venido así de repente?! 
Steven: Eh... es que...
Lapis: Tranquila Peridot, a venido a visitarnos.
Steven: Eh... ¿me voy mejor?
Peridot: Nah, acabas de venir, así que te enseñaré el telescopio que acabo de crear.
Y en entonces Peridot se hecha a un lado y le muestra el telescopio a  Steven
Peridot: Aquí lo tienes, ¿no es una maravilla?
Steven: Eh... sí, ¿pero para qué lo quieres?
Peridot: Echo de menos mirar la galaxia y los planetas...
Lapis: Yo ya pasé eso... tengo más de 6000 años
Steven: Oh ¡¡¡pero sigues siendo muy guapa!!!, oigan qué os parece si jugamos con...
bueno lo que tengáis.
Lapis: La Calabaza perrito
Peridot: Sí, un bicho muy raro
Steven: Pues juguemos a pillar
Y así estuvieron durante un buen rato hasta que se hizo mediodía y empezó a tener hambre:
Steven: Chicas voy a visitar a mi padre
Lapislázuli y Peridot: Adiós Steven
Steven se fue lo más rápido que pudo hasta donde estaba su padre (Greg), que estaba limpiando la furgoneta al llegar dice:
Steven: ¡Papá!
Greg: ¡Steven! ¿como estás colega?
Steven: Bueno, las gemas se fueron de misión desde esta madrugada y desperté solo en la casa
Greg: Bueno, ¿pues que hacemos?
Steven: Vamos por unas patatas fritas en el puesto
Greg: Ok vamos
Y fueron al puesto y los dos se pidieron sus patatas, y mientras se las comían dando una vuelta por la playa Steven dijo:
Steven: Papá, ya que pasamos mucho tiempos juntos quiero hacerte una pregunta
Greg: ¿Si?
Steven: ¿Cómo seria si yo hubiera tenido un hermano?
Greg: ....
Greg: Eh..., oye ya se está haciendo tarde yo tengo que volver al curro de limpiar la furgo
Y en ese momento se fue corriendo sin dejar que Steven contestara y pensó que a lo mejor las gemas ya habían vuelto a casa por lo cual decidió investigar.
Al llegar a casa vio que las gemas no regresaron con lo cual, cogió su móvil para charlar un poco con su amada Connie Maheswaran y charlaron de una serie de TV.
Se hizo tarde y Steven ya estaba desesperado y en ese mismo momento las gemas regresan mediante el teletransportador y dijo:
Steven: ¡Chicas! ¿porqué tardasteis tanto?
Garnet: La cosa se puso fea y tuvimos que luchar
Steven: ¡Y porqué no me llevasteis! ;(
  Perla: El monstruo era muy peligroso... podría haberte hecho daño
Steven: Ya, ¡pero tengo el escudo!
Amatista: Bueeeeeno, ya será la próxima vez... tranqui Stivin 
Steven: Jo..., ¿Qué es eso?
Al momento se escuchaba a toda la gente de Beach City en las orillas de la playa y estaban mirando algo en el cielo, Steven fue a investigar.
Al meterse entre la avalancha de gente pregunta a Ronaldo (El del puesto de fritangas)
Steven: ¿Qué ocurre?
Ronaldo: ¡Steven! mira eso...
Steven: ¿A donde?
Ronaldo: Al cielo idiota...
Steven al mirar al cielo ve como una nave esférica negra de unos 200 metros se acercaba al sol como si quisiera taparlo y Steven dijo...
Steven: Espera, tengo una amiga con microscopio, voy a pedir que lo traiga
Steven fue de nuevo a donde estaba Peridot y Lapis y dijo desesperado:
Steven: Chicas!!!! Una nave se está aproximando!!!, Peridot porfa déjame el microscopio un momento
Peridot: Vamos!
Peridot mira atrás y dice: 
Peridot: Lapis, ¿te vienes?
Lapis: ..., no, yo se quien viene en esa nave... (llorando)
Steven: ¿Quien?
Peridot: ¡NO HAY TIEMPO!
Corriendo de vuelta a la playa donde estaban los habitantes de Beach City Steven dice:
Steven: Voy a avisar a las gemas!!!
Corriendo lo más rápido que puede, entra a la casa y les dice a las gemas que rápidamente se asomen a ver la nave que viene.
Cuando las gemas llegan, Steven dice:
Steven: Peridot, mira a traves del telescopio para saber que viene
Peridot comprueba por el telescopio y dice que la nave no es del planeta Madre
Perla: Deja que compruebe yo...
Perla mira el telescopio y grita...
Perla: ¡¡¡¡NO PUEDE SER!!!!
Amatista: Me as asustado!!!! Qué ocurre?
Perla: ... h.a llegado Rosven...
Garnet: ....');

-- LIBRO 2
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 2, 'Capitulo 1', 'C1 The trees were melting, dripping like candles under the incandescent sunlight, their branches twisting in the heat, bending down until they coalesced into molten pools at the roots. Their leaves vanished in sudden flashes of light and fire.
Midsummer noon on Eridu, the only inhabited world of the Sirius system; the reign of heat; the season of fire in a wilderness of barren stone. This was the time the people took shelter in their underground caverns, shut steel doors on the outside world and cooled off in subterranean lakes that had never felt the fiery wrath of their angry double star. This was the time the rocks glowed and the air became a white dazzle that seared the retina, when the scattered, miniscule oceans evaporated, leaving behind a parched, salty earth. This was the time the planet burned like a phoenix, became ashes that would eventually give rise to a new world when it had swung to the other end of its eccentric orbit around the uneasy giant-dwarf star combination of Utu and Anu.
The low range of hills on which the trees had been erected was yellow under the white-hot sky. Arranged along the flat plain below was a long line of cars, each a fat-tired, all-terrain vehicle. Their varied colours contrasted with the white/tan/ochre of the ground on which they stood.
In the third vehicle, Maddy Hawthorn looked through eye filters at the liquefying trees and wondered, for perhaps the twentieth time in as many minutes, how much longer she would have to watch this. The ceremony was a quaint custom, but it interested her Sirian hosts more than her. In fact, she could admit to herself, it was actually pretty stupid.
A trickle of sweat down her face prompted her to ask the cars AI to kick the air-conditioning up a notch.
There was no denying she had found the forest of plastic trees attractive during the last few months. They were pleasant enough to walk under, if a little too garish in colour for her liking. A stream of water, now long dried-up, had flowed through them. Picnic tables had been set up, and a playground for children. The forest was an enjoyable place to spend an afternoon, to escape the madness of the crowded city of Uruk. Now the stream and the tables and playground were gone, and the actual trees themselves were melting.
This is seriously weird, she thought.
Having fun yet? asked Dorac beside her. He seemed way too comfortable, apparently not affected by the heat at all, although he was sipping on a cold beer he had fished out of the cars refrigerator. He didnt wear filters: unlike Maddy, who was Homo sapiens, his small Homo sirius eyes were genetically designed for living on this planet.
Maddy glanced sideways at the enormous man. When we came here six months ago you said I would hate Eridu, she grumbled. You were right.
Dorac Landa Elsilunda chuckled and sucked the rest of his beer down. Even after she had known him so long, Maddy never ceased to be amazed at Doracs size. His head brushed the roof of the car. The beer can was tiny in his dark brown, six-fingered hand; he only had five fingers on his left: the smallest one had been lost in a gunfight six months ago. It didnt seem to bother him much anymore.
Its an old custom, he explained. The trees are set up each autumn, up on that ridge. Theyre made of special thermoplastic that melts when the air temperature reaches seventy degrees Celsius. We know its a warmish sort of day when they collapse.
Summer, said Maddy.
Yes. The triumph of Sirius over our pathetic attempt to live here. Or some shit like that. Were supposed to watch it and be reminded of our inadequacy.
Maddy watched as the last tree turned into a pool of greenish-brown plastic and started to trickle down the slope of the hill. There was a sudden blare of horns from the other vehicles as the trees finished their liquid collapse, some sort of signal that the event was over, that the hottest moment of the year had arrived and now things would start to slowly cool until, in three months time, it was possible to stand on the open surface again without being burned to a crisp.
Hawthorn thinks our customs are strange, said a voice from the back seat. It sounded remarkably close to Maddys ear, although really it was just that the speaker had an over-loud voice, as dominant as everything else about her. Maddy twisted and looked at her: coal-black skin, long ears, black hair that fell in braids to her shoulders, a face pierced in five places with heavy jewellery. If Dorac was remarkable in size and appearance, his sister was truly astounding.
She hasnt been here long enough, Rani, said Dorac. Give her time.
Dorac Hera Rani Elsibala tapped her fingers against one knee, a sign, Maddy had come to learn, of growing impatience. Maddy said nothing, since she was only a Sape and therefore, apparently, not worthy of speaking to a Sirian female unless invited. And not once in the six months Maddy had been on Eridu had Hera Rani ever invited her to do anything at all.
Thats the question, isnt it Landa? said Hera Rani. How much longer will she be here?
Maddy shut her ears to the discussion, and stared back out at the fiery landscape. Dorac and his sister spent most of their waking hours arguing. It was a sign, Dorac had once explained to her, of their ongoing affection for each other. Unfortunately, what Dorac and Hera argued over most was Maddys presence. And Hera Rani seemed determined to argue in Inglish whenever she knew Maddy was listening, just so her points hit home.
Some of the cars had started up already and were moving away towards the underground city of Uruk. Dorac made no move towards starting their car, however, since he was now deep in a heated conversation—Sirians called it an itsu—with his sister.
Shes my guest, said Dorac. My guest. I  invited her.
From what youve said, she invited herself, continued Hera Rani, her voice becoming even more strident. Maddy wished the huge Sirian female would at least acknowledge that she was only centimetres away. After you fled—fled, Landa—from Lizard, you said she asked to come here with you. And youve given her a dagger. A family dagger! Landa, have you no sense of decency about you at all?
Maddy felt down the outside of her right thigh. Strapped there was the dagger Dorac had given her, the same one he had stabbed into Igil Hoos back on Lizard on that horrible day of the raid. Dorac had managed to convince his mother, the matriarch of their clan, that he deserved a new one—now that had been an itsu to remember—and had made Maddy a gift of his old blade. Why, she still wasnt certain. Hera Rani was just making it harder.
Could you please stop arguing? she asked.
The two Sirians looked at her.
Why? said Hera Rani.
Dorac just chuckled. Im sorry, Maddy.
In the silence that followed Dorac started the car and joined the line of vehicles on the one road that led to the city.
Its quiet so far, Dorac said, pointing towards where Uruk lay. He reached into the refrigerator for another beer. I would have expected some excitement by now.
A streak of light like a burning meteor passed across the pale sky behind the city. For a minute it blazed, then faded, leaving nothing more than a thin trail of ionised air.
There you go, chuckled Hera Rani. Hes arrived right on schedule. I guess youll have your wish for excitement after all.
Maddy grew more nervous as she remembered the pending visit of the Nuncio, Xu Chan. There had been little other news recently. Some protests had already taken place, before the man even arrived. Special Sirian police forces had been mobilised to try and keep the peace, and that was dividing the people already, that Sirians should be enforcing rules against their own kind. Other forces, Elite ones, had also arrived over the past few days as a bodyguard to the Nuncio. But now the man himself was here. What had consisted of stand-offs and chest-beating might well degenerate into outright violence as the people chose whose side they were on.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 2, 'Capitulo 2', 'C2 The trees were melting, dripping like candles under the incandescent sunlight, their branches twisting in the heat, bending down until they coalesced into molten pools at the roots. Their leaves vanished in sudden flashes of light and fire.
Midsummer noon on Eridu, the only inhabited world of the Sirius system; the reign of heat; the season of fire in a wilderness of barren stone. This was the time the people took shelter in their underground caverns, shut steel doors on the outside world and cooled off in subterranean lakes that had never felt the fiery wrath of their angry double star. This was the time the rocks glowed and the air became a white dazzle that seared the retina, when the scattered, miniscule oceans evaporated, leaving behind a parched, salty earth. This was the time the planet burned like a phoenix, became ashes that would eventually give rise to a new world when it had swung to the other end of its eccentric orbit around the uneasy giant-dwarf star combination of Utu and Anu.
The low range of hills on which the trees had been erected was yellow under the white-hot sky. Arranged along the flat plain below was a long line of cars, each a fat-tired, all-terrain vehicle. Their varied colours contrasted with the white/tan/ochre of the ground on which they stood.
In the third vehicle, Maddy Hawthorn looked through eye filters at the liquefying trees and wondered, for perhaps the twentieth time in as many minutes, how much longer she would have to watch this. The ceremony was a quaint custom, but it interested her Sirian hosts more than her. In fact, she could admit to herself, it was actually pretty stupid.
A trickle of sweat down her face prompted her to ask the cars AI to kick the air-conditioning up a notch.
There was no denying she had found the forest of plastic trees attractive during the last few months. They were pleasant enough to walk under, if a little too garish in colour for her liking. A stream of water, now long dried-up, had flowed through them. Picnic tables had been set up, and a playground for children. The forest was an enjoyable place to spend an afternoon, to escape the madness of the crowded city of Uruk. Now the stream and the tables and playground were gone, and the actual trees themselves were melting.
This is seriously weird, she thought.
Having fun yet? asked Dorac beside her. He seemed way too comfortable, apparently not affected by the heat at all, although he was sipping on a cold beer he had fished out of the cars refrigerator. He didnt wear filters: unlike Maddy, who was Homo sapiens, his small Homo sirius eyes were genetically designed for living on this planet.
Maddy glanced sideways at the enormous man. When we came here six months ago you said I would hate Eridu, she grumbled. You were right.
Dorac Landa Elsilunda chuckled and sucked the rest of his beer down. Even after she had known him so long, Maddy never ceased to be amazed at Doracs size. His head brushed the roof of the car. The beer can was tiny in his dark brown, six-fingered hand; he only had five fingers on his left: the smallest one had been lost in a gunfight six months ago. It didnt seem to bother him much anymore.
Its an old custom, he explained. The trees are set up each autumn, up on that ridge. Theyre made of special thermoplastic that melts when the air temperature reaches seventy degrees Celsius. We know its a warmish sort of day when they collapse.
Summer, said Maddy.
Yes. The triumph of Sirius over our pathetic attempt to live here. Or some shit like that. Were supposed to watch it and be reminded of our inadequacy.
Maddy watched as the last tree turned into a pool of greenish-brown plastic and started to trickle down the slope of the hill. There was a sudden blare of horns from the other vehicles as the trees finished their liquid collapse, some sort of signal that the event was over, that the hottest moment of the year had arrived and now things would start to slowly cool until, in three months time, it was possible to stand on the open surface again without being burned to a crisp.
Hawthorn thinks our customs are strange, said a voice from the back seat. It sounded remarkably close to Maddys ear, although really it was just that the speaker had an over-loud voice, as dominant as everything else about her. Maddy twisted and looked at her: coal-black skin, long ears, black hair that fell in braids to her shoulders, a face pierced in five places with heavy jewellery. If Dorac was remarkable in size and appearance, his sister was truly astounding.
She hasnt been here long enough, Rani, said Dorac. Give her time.
Dorac Hera Rani Elsibala tapped her fingers against one knee, a sign, Maddy had come to learn, of growing impatience. Maddy said nothing, since she was only a Sape and therefore, apparently, not worthy of speaking to a Sirian female unless invited. And not once in the six months Maddy had been on Eridu had Hera Rani ever invited her to do anything at all.
Thats the question, isnt it Landa? said Hera Rani. How much longer will she be here?
Maddy shut her ears to the discussion, and stared back out at the fiery landscape. Dorac and his sister spent most of their waking hours arguing. It was a sign, Dorac had once explained to her, of their ongoing affection for each other. Unfortunately, what Dorac and Hera argued over most was Maddys presence. And Hera Rani seemed determined to argue in Inglish whenever she knew Maddy was listening, just so her points hit home.
Some of the cars had started up already and were moving away towards the underground city of Uruk. Dorac made no move towards starting their car, however, since he was now deep in a heated conversation—Sirians called it an itsu—with his sister.
Shes my guest, said Dorac. My guest. I  invited her.
From what youve said, she invited herself, continued Hera Rani, her voice becoming even more strident. Maddy wished the huge Sirian female would at least acknowledge that she was only centimetres away. After you fled—fled, Landa—from Lizard, you said she asked to come here with you. And youve given her a dagger. A family dagger! Landa, have you no sense of decency about you at all?
Maddy felt down the outside of her right thigh. Strapped there was the dagger Dorac had given her, the same one he had stabbed into Igil Hoos back on Lizard on that horrible day of the raid. Dorac had managed to convince his mother, the matriarch of their clan, that he deserved a new one—now that had been an itsu to remember—and had made Maddy a gift of his old blade. Why, she still wasnt certain. Hera Rani was just making it harder.
Could you please stop arguing? she asked.
The two Sirians looked at her.
Why? said Hera Rani.
Dorac just chuckled. Im sorry, Maddy.
In the silence that followed Dorac started the car and joined the line of vehicles on the one road that led to the city.
Its quiet so far, Dorac said, pointing towards where Uruk lay. He reached into the refrigerator for another beer. I would have expected some excitement by now.
A streak of light like a burning meteor passed across the pale sky behind the city. For a minute it blazed, then faded, leaving nothing more than a thin trail of ionised air.
There you go, chuckled Hera Rani. Hes arrived right on schedule. I guess youll have your wish for excitement after all.
Maddy grew more nervous as she remembered the pending visit of the Nuncio, Xu Chan. There had been little other news recently. Some protests had already taken place, before the man even arrived. Special Sirian police forces had been mobilised to try and keep the peace, and that was dividing the people already, that Sirians should be enforcing rules against their own kind. Other forces, Elite ones, had also arrived over the past few days as a bodyguard to the Nuncio. But now the man himself was here. What had consisted of stand-offs and chest-beating might well degenerate into outright violence as the people chose whose side they were on.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 2, 'Capitulo 3', 'C3 The trees were melting, dripping like candles under the incandescent sunlight, their branches twisting in the heat, bending down until they coalesced into molten pools at the roots. Their leaves vanished in sudden flashes of light and fire.
Midsummer noon on Eridu, the only inhabited world of the Sirius system; the reign of heat; the season of fire in a wilderness of barren stone. This was the time the people took shelter in their underground caverns, shut steel doors on the outside world and cooled off in subterranean lakes that had never felt the fiery wrath of their angry double star. This was the time the rocks glowed and the air became a white dazzle that seared the retina, when the scattered, miniscule oceans evaporated, leaving behind a parched, salty earth. This was the time the planet burned like a phoenix, became ashes that would eventually give rise to a new world when it had swung to the other end of its eccentric orbit around the uneasy giant-dwarf star combination of Utu and Anu.
The low range of hills on which the trees had been erected was yellow under the white-hot sky. Arranged along the flat plain below was a long line of cars, each a fat-tired, all-terrain vehicle. Their varied colours contrasted with the white/tan/ochre of the ground on which they stood.
In the third vehicle, Maddy Hawthorn looked through eye filters at the liquefying trees and wondered, for perhaps the twentieth time in as many minutes, how much longer she would have to watch this. The ceremony was a quaint custom, but it interested her Sirian hosts more than her. In fact, she could admit to herself, it was actually pretty stupid.
A trickle of sweat down her face prompted her to ask the cars AI to kick the air-conditioning up a notch.
There was no denying she had found the forest of plastic trees attractive during the last few months. They were pleasant enough to walk under, if a little too garish in colour for her liking. A stream of water, now long dried-up, had flowed through them. Picnic tables had been set up, and a playground for children. The forest was an enjoyable place to spend an afternoon, to escape the madness of the crowded city of Uruk. Now the stream and the tables and playground were gone, and the actual trees themselves were melting.
This is seriously weird, she thought.
Having fun yet? asked Dorac beside her. He seemed way too comfortable, apparently not affected by the heat at all, although he was sipping on a cold beer he had fished out of the cars refrigerator. He didnt wear filters: unlike Maddy, who was Homo sapiens, his small Homo sirius eyes were genetically designed for living on this planet.
Maddy glanced sideways at the enormous man. When we came here six months ago you said I would hate Eridu, she grumbled. You were right.
Dorac Landa Elsilunda chuckled and sucked the rest of his beer down. Even after she had known him so long, Maddy never ceased to be amazed at Doracs size. His head brushed the roof of the car. The beer can was tiny in his dark brown, six-fingered hand; he only had five fingers on his left: the smallest one had been lost in a gunfight six months ago. It didnt seem to bother him much anymore.
Its an old custom, he explained. The trees are set up each autumn, up on that ridge. Theyre made of special thermoplastic that melts when the air temperature reaches seventy degrees Celsius. We know its a warmish sort of day when they collapse.
Summer, said Maddy.
Yes. The triumph of Sirius over our pathetic attempt to live here. Or some shit like that. Were supposed to watch it and be reminded of our inadequacy.
Maddy watched as the last tree turned into a pool of greenish-brown plastic and started to trickle down the slope of the hill. There was a sudden blare of horns from the other vehicles as the trees finished their liquid collapse, some sort of signal that the event was over, that the hottest moment of the year had arrived and now things would start to slowly cool until, in three months time, it was possible to stand on the open surface again without being burned to a crisp.
Hawthorn thinks our customs are strange, said a voice from the back seat. It sounded remarkably close to Maddys ear, although really it was just that the speaker had an over-loud voice, as dominant as everything else about her. Maddy twisted and looked at her: coal-black skin, long ears, black hair that fell in braids to her shoulders, a face pierced in five places with heavy jewellery. If Dorac was remarkable in size and appearance, his sister was truly astounding.
She hasnt been here long enough, Rani, said Dorac. Give her time.
Dorac Hera Rani Elsibala tapped her fingers against one knee, a sign, Maddy had come to learn, of growing impatience. Maddy said nothing, since she was only a Sape and therefore, apparently, not worthy of speaking to a Sirian female unless invited. And not once in the six months Maddy had been on Eridu had Hera Rani ever invited her to do anything at all.
Thats the question, isnt it Landa? said Hera Rani. How much longer will she be here?
Maddy shut her ears to the discussion, and stared back out at the fiery landscape. Dorac and his sister spent most of their waking hours arguing. It was a sign, Dorac had once explained to her, of their ongoing affection for each other. Unfortunately, what Dorac and Hera argued over most was Maddys presence. And Hera Rani seemed determined to argue in Inglish whenever she knew Maddy was listening, just so her points hit home.
Some of the cars had started up already and were moving away towards the underground city of Uruk. Dorac made no move towards starting their car, however, since he was now deep in a heated conversation—Sirians called it an itsu—with his sister.
Shes my guest, said Dorac. My guest. I  invited her.
From what youve said, she invited herself, continued Hera Rani, her voice becoming even more strident. Maddy wished the huge Sirian female would at least acknowledge that she was only centimetres away. After you fled—fled, Landa—from Lizard, you said she asked to come here with you. And youve given her a dagger. A family dagger! Landa, have you no sense of decency about you at all?
Maddy felt down the outside of her right thigh. Strapped there was the dagger Dorac had given her, the same one he had stabbed into Igil Hoos back on Lizard on that horrible day of the raid. Dorac had managed to convince his mother, the matriarch of their clan, that he deserved a new one—now that had been an itsu to remember—and had made Maddy a gift of his old blade. Why, she still wasnt certain. Hera Rani was just making it harder.
Could you please stop arguing? she asked.
The two Sirians looked at her.
Why? said Hera Rani.
Dorac just chuckled. Im sorry, Maddy.
In the silence that followed Dorac started the car and joined the line of vehicles on the one road that led to the city.
Its quiet so far, Dorac said, pointing towards where Uruk lay. He reached into the refrigerator for another beer. I would have expected some excitement by now.
A streak of light like a burning meteor passed across the pale sky behind the city. For a minute it blazed, then faded, leaving nothing more than a thin trail of ionised air.
There you go, chuckled Hera Rani. Hes arrived right on schedule. I guess youll have your wish for excitement after all.
Maddy grew more nervous as she remembered the pending visit of the Nuncio, Xu Chan. There had been little other news recently. Some protests had already taken place, before the man even arrived. Special Sirian police forces had been mobilised to try and keep the peace, and that was dividing the people already, that Sirians should be enforcing rules against their own kind. Other forces, Elite ones, had also arrived over the past few days as a bodyguard to the Nuncio. But now the man himself was here. What had consisted of stand-offs and chest-beating might well degenerate into outright violence as the people chose whose side they were on.');


-- LIBRO 3
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 3, 'Capitulo 1', 'C1 Nai estaba entrenando en una montaña a las afueras de su ciudad, después de haber perdido a su padre y a su hermano Ian entrenaba para poder defender a su madre y a sus pequeños hermanos
Pero su tranquilidad no duraría mucho, el cielo comenzó a tornarse negro, comenzaron a caer truenos y mucho viento, las nubes y el color negro comenzaron a concentrarse en un solo punto formando un circulo y al parecer cargaba demasiada energía y justo antes de que Nai siquiera pensara algo.......
Un poderoso rayo cargado cayo sobre el
~ En otra parte~
U
Una mujer de piel grisasea (anteriormente blanca), de cabello oscuro con una curiosa coleta y un peinado algo descuidado
Y un curioso tatuaje rojo, se encontraba peleando con un troll enorme el cual usaba una gran columna de roca como arma
La mujer peleaba ferozmente con una hacha de la cual pareciera que sale hielo, junto a un pequeño niño con un arco el cual apoyaba con flechas a distancia a la mujer contra el troll, a media pelea el ambiente se torno mas frío, las nubes comenzaron a formar un círculo negro del cual salían rayos en el cielo haciendo que el troll, la mujer y el niño voltearan a ver hacia arriba con confusión. Inmediatamente un rayo cayo fuertemente justamente encima del troll, matándolo al instante
Después de unos segundos la niebla comenzó a disiparse
Bía(Kratos): Niño! Atrás!
Atreus: Emm mamá...hay algo en la niebla
Bía: Solo es el troll, te lo dije niño, cierra tu corazón a eso..
Atreus: No mamá! Hablo de que hay alguien allí!
Bía(Kratos): Que?
Dentro de la niebla se lograba ver una silueta por encima del cuerpo del troll, levantándose lentamente
Bía saca su Hacha Leviathan y se coloca enfrente de su hijo
Bía(Kratos): Preparate niño, usa lo que te enseñe!
Atreus: Si señora! (Prepara su arco)
De la niebla comenzó a salir Nai, algo perdido y ajustando su vista entrecerrando sus ojos
Al recobrar al 100 su vista pudo ver a 2 personas, un niño con cicatrices en su rostro sosteniendo un arco y a una mujer a su lado de la cual no pudo despegar la vista, Bía tenia una complexión delgada y marcada gracias al ejercicio continuó pero lo que mas le sorprendió de la mujer fue su tatuaje
Un tatuaje de color rojo que atravesaba su ojo izquierdo y continuaba alrededor de su torso hasta terminar en su hombro. Sin mencionar que se quedo helado al ver una enorme cicatriz en su abdomen y otra en su ojo derecho
Bía(Kratos): (Levantando su hacha)
Quien eres?!
Nai no podía responder, estaba algo ocupado viendo la vestimenta de Bía, no entendía porque en lugar de usar una armadura completa o una camisa, solo usaba un peto que solo cubría su hombro derecho, su espalda y al mismo tiempo el amarre del peto cubria y apretaba sus pechos
Atreus: (Murmurando) Que tanto mira madre?...
Bía(Kratos): Ojos arriba!
Nai: Ah, l-lo siento, tu eres...?
Bía(Kratos): Yo pregunte primero
Nai: Dios que es esto!? Un mounstro?!
Atreus: Responde la pregunta!
Bía(Kratos): Niño!!
Nai comenzó a bajar de la espalda del cuerpo del troll pero al bajar, pequeños rayos en consecuencia de su aterrizaje, Bía al ver esto sus ojos se abrieron lo mas que pudieron y de inmediato se abalanzó sobre el chico de cabello blanco, agarrándolo del cuello y levantándolo, Bía media 1.70 así que no se le complico demasiado
Bía(Kratos): QUE—DIABLOS—ERES!?
Nai: Me llamo Nai—ARGH—un gusto....
Atreus: De donde vienes?
Nai:.......
Bía (Kratos): El chico te hizo una pregunta
Atreus: Ah..mamá, creo que no puede respirar..
Bía suelta a Nai haciendo que este comience a toser y a tomar aire
Nai: *Coff* Gracias *Coff* amigito
Bía(Kratos): El niño—
Nai: Si si ya lo escuche, vengo de México
Atreus y su madre solo podían verlo con extrañeza, Bía lo veía con un cierto odio y desconfianza ya que los rayos y la manera en que llego piensa que es una especie de Dios
Atreus: Es un reino? Tu tierra natal?
Nai: Que? No yo—  Ay no....
Nai de inmediato se da cuenta de la situación, no esta en su tiempo y lo mas probable, tampoco en su realidad
El joven comienza a alterarse y pone sus manos en su cabeza mientras maldice al aire y trata de pensar en que hará
Nai: Dios no...que haré? Mamá esta sola, quien diablos me trajo aquí!?......papá...Ian....necesitó su ayuda...
Bía(Kratos): Que tanto murmuras?
Atreus: Dijiste Mamá? Esta sola? Podemos ayudarte a volvió—
Bía(Kratos): Niño! Eso no es nuestro asunto, primero debe respondernos de donde es
Nai: Escuchen, no vengo de aquí, ni de ningún otro reino o mundo, no se que diablos hago aquí y tampoco porque llegue aquí
Bía al percatarse de su expresión desesperada y su comportamiento preocupado pudo descartar que fuera un dios
Bía(Kratos): Vámonos niño
Nai: Que?! No! Podrían ayudarme? Enserio no se donde estoy!
Bía(Kratos): No es nuestro problema
Atreus: Pero mamá!
Bía(Kratos): Dije que no!
Atreus: Pero papá...papá decía que ayudar a la gente es bueno y......quiero honrarlo mamá..
Bía miro fijamente a su hijo con seriedad aunque por dentro sentía una presión, un cariño hacia su hijo por esas palabras y una nostalgia que se convirtió en dolor al recordar a su difunto esposo
Después de unos segundos de silencio, Bía volteo para mirar fijamente a Nai
Bía(Kratos): Sabes pelear?
Atreus: Pelear?
Nai: S-Si claro, pero para que?
Bía (Kratos): Hmp...siguenos
Después de unos minutos de caminata y silencio incómodo, Atreus se acerca a su madre para hablarle sin que el chico nuevo los escuchara
Atreus: Mamá, pelear para que?
Bía(Kratos): Nuestro viaje sera peligroso niño, nos atacaran y nesecitamos defendernos
Atreus: Entonces tu también quieres honrar a—
Bía(Kratos): No te confundas niño, el servirá de carne de cañón..
Atreus: Oh...
Después de atravesar algunos arboles y una puerta de madera llegaron a una zona rica en arboles en la cual había una pequeña cabaña y junto a ella una pila de troncos quemándose
Bía se detiene un momento a contemplar la pila de troncos con un rostro serio pero con una notable tristeza, al igual que su madre, Atreus también se notaba triste
Nai quería saber de que viaje hablaban o que es lo que pasaba, pero no le parecía correcto hacerlo. Por suerte Atreus comenzó la conversión
Atreus: Mi papá murió.... Su-Su ultimo deseo fue que esparciéramos sus cenizas en lo mas alto de la montaña..... Este viaje.....es todo para nosotros
Nai solo pudo mirarlo con tristeza y nostalgia, el chico le recordaba a el cuando perdió a su padre también, quería abrazarlo sentía que de alguna manera se abrazaría asimismo pero solo pudo darle sus condolencias y tomarlo del hombro
Bía saco unca pequeña bolsa y comenzó a poner las cenizas de su esposo en la bolsa y a pesar de estar casi de espaldas, se podía notar que sus ojos estaban por desbordarse algunas lágrimas
Nai: Oye Atreus, que tal si entramos a la casa? Deberíamos dejar a tu madre a solas un poco
Atreus: Y me podrías contar mas de tu mundo? Sobre tus padres? quiero saber como honrar
Nai al ver la cara de administración del pequeños en un momento tan triste solo pudo sonreírle, le recordaba a su hermano
Nai: Claro que si amigo....
Atreus corrió dentro de la casa, Bía escuchó toda la conversación y no pudo evitar emocionarse por dentro al ver a su hijo feliz e intrigado otra vez pero naturalmente no lo expreso y se lo guardó para si misma
Termino de guardar las cenizas, se detuvo unos instantes para mirar la bolsa y darle un pequeño beso. Después de unos segundos volteo un poco la cabeza para dirigirse a Nai...
Bía(Kratos): Gracias.....
Nai se detuvo para mirar a Bía, sorprendido y algo halagado, pero de alguna manera entendía ese comportamiento y solo pudo sonreírle y acentir con la cabeza
Nai: Se que no que conoces, pero no debes hacerlo sola, no hablo del viaje, hablo de tu hijo....
Después de decir eso el chico entro a la casa sin mirar atras
Bía se quedo unos instantes en silenció para después de unos segundos pronunciar algo que ni ella esperaba...
Bía(Kratos): Así que....Nai uh?....');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 3, 'Capitulo 2', 'C2 Nai estaba entrenando en una montaña a las afueras de su ciudad, después de haber perdido a su padre y a su hermano Ian entrenaba para poder defender a su madre y a sus pequeños hermanos
Pero su tranquilidad no duraría mucho, el cielo comenzó a tornarse negro, comenzaron a caer truenos y mucho viento, las nubes y el color negro comenzaron a concentrarse en un solo punto formando un circulo y al parecer cargaba demasiada energía y justo antes de que Nai siquiera pensara algo.......
Un poderoso rayo cargado cayo sobre el
~ En otra parte~
U
Una mujer de piel grisasea (anteriormente blanca), de cabello oscuro con una curiosa coleta y un peinado algo descuidado
Y un curioso tatuaje rojo, se encontraba peleando con un troll enorme el cual usaba una gran columna de roca como arma
La mujer peleaba ferozmente con una hacha de la cual pareciera que sale hielo, junto a un pequeño niño con un arco el cual apoyaba con flechas a distancia a la mujer contra el troll, a media pelea el ambiente se torno mas frío, las nubes comenzaron a formar un círculo negro del cual salían rayos en el cielo haciendo que el troll, la mujer y el niño voltearan a ver hacia arriba con confusión. Inmediatamente un rayo cayo fuertemente justamente encima del troll, matándolo al instante
Después de unos segundos la niebla comenzó a disiparse
Bía(Kratos): Niño! Atrás!
Atreus: Emm mamá...hay algo en la niebla
Bía: Solo es el troll, te lo dije niño, cierra tu corazón a eso..
Atreus: No mamá! Hablo de que hay alguien allí!
Bía(Kratos): Que?
Dentro de la niebla se lograba ver una silueta por encima del cuerpo del troll, levantándose lentamente
Bía saca su Hacha Leviathan y se coloca enfrente de su hijo
Bía(Kratos): Preparate niño, usa lo que te enseñe!
Atreus: Si señora! (Prepara su arco)
De la niebla comenzó a salir Nai, algo perdido y ajustando su vista entrecerrando sus ojos
Al recobrar al 100 su vista pudo ver a 2 personas, un niño con cicatrices en su rostro sosteniendo un arco y a una mujer a su lado de la cual no pudo despegar la vista, Bía tenia una complexión delgada y marcada gracias al ejercicio continuó pero lo que mas le sorprendió de la mujer fue su tatuaje
Un tatuaje de color rojo que atravesaba su ojo izquierdo y continuaba alrededor de su torso hasta terminar en su hombro. Sin mencionar que se quedo helado al ver una enorme cicatriz en su abdomen y otra en su ojo derecho
Bía(Kratos): (Levantando su hacha)
Quien eres?!
Nai no podía responder, estaba algo ocupado viendo la vestimenta de Bía, no entendía porque en lugar de usar una armadura completa o una camisa, solo usaba un peto que solo cubría su hombro derecho, su espalda y al mismo tiempo el amarre del peto cubria y apretaba sus pechos
Atreus: (Murmurando) Que tanto mira madre?...
Bía(Kratos): Ojos arriba!
Nai: Ah, l-lo siento, tu eres...?
Bía(Kratos): Yo pregunte primero
Nai: Dios que es esto!? Un mounstro?!
Atreus: Responde la pregunta!
Bía(Kratos): Niño!!
Nai comenzó a bajar de la espalda del cuerpo del troll pero al bajar, pequeños rayos en consecuencia de su aterrizaje, Bía al ver esto sus ojos se abrieron lo mas que pudieron y de inmediato se abalanzó sobre el chico de cabello blanco, agarrándolo del cuello y levantándolo, Bía media 1.70 así que no se le complico demasiado
Bía(Kratos): QUE—DIABLOS—ERES!?
Nai: Me llamo Nai—ARGH—un gusto....
Atreus: De donde vienes?
Nai:.......
Bía (Kratos): El chico te hizo una pregunta
Atreus: Ah..mamá, creo que no puede respirar..
Bía suelta a Nai haciendo que este comience a toser y a tomar aire
Nai: *Coff* Gracias *Coff* amigito
Bía(Kratos): El niño—
Nai: Si si ya lo escuche, vengo de México
Atreus y su madre solo podían verlo con extrañeza, Bía lo veía con un cierto odio y desconfianza ya que los rayos y la manera en que llego piensa que es una especie de Dios
Atreus: Es un reino? Tu tierra natal?
Nai: Que? No yo—  Ay no....
Nai de inmediato se da cuenta de la situación, no esta en su tiempo y lo mas probable, tampoco en su realidad
El joven comienza a alterarse y pone sus manos en su cabeza mientras maldice al aire y trata de pensar en que hará
Nai: Dios no...que haré? Mamá esta sola, quien diablos me trajo aquí!?......papá...Ian....necesitó su ayuda...
Bía(Kratos): Que tanto murmuras?
Atreus: Dijiste Mamá? Esta sola? Podemos ayudarte a volvió—
Bía(Kratos): Niño! Eso no es nuestro asunto, primero debe respondernos de donde es
Nai: Escuchen, no vengo de aquí, ni de ningún otro reino o mundo, no se que diablos hago aquí y tampoco porque llegue aquí
Bía al percatarse de su expresión desesperada y su comportamiento preocupado pudo descartar que fuera un dios
Bía(Kratos): Vámonos niño
Nai: Que?! No! Podrían ayudarme? Enserio no se donde estoy!
Bía(Kratos): No es nuestro problema
Atreus: Pero mamá!
Bía(Kratos): Dije que no!
Atreus: Pero papá...papá decía que ayudar a la gente es bueno y......quiero honrarlo mamá..
Bía miro fijamente a su hijo con seriedad aunque por dentro sentía una presión, un cariño hacia su hijo por esas palabras y una nostalgia que se convirtió en dolor al recordar a su difunto esposo
Después de unos segundos de silencio, Bía volteo para mirar fijamente a Nai
Bía(Kratos): Sabes pelear?
Atreus: Pelear?
Nai: S-Si claro, pero para que?
Bía (Kratos): Hmp...siguenos
Después de unos minutos de caminata y silencio incómodo, Atreus se acerca a su madre para hablarle sin que el chico nuevo los escuchara
Atreus: Mamá, pelear para que?
Bía(Kratos): Nuestro viaje sera peligroso niño, nos atacaran y nesecitamos defendernos
Atreus: Entonces tu también quieres honrar a—
Bía(Kratos): No te confundas niño, el servirá de carne de cañón..
Atreus: Oh...
Después de atravesar algunos arboles y una puerta de madera llegaron a una zona rica en arboles en la cual había una pequeña cabaña y junto a ella una pila de troncos quemándose
Bía se detiene un momento a contemplar la pila de troncos con un rostro serio pero con una notable tristeza, al igual que su madre, Atreus también se notaba triste
Nai quería saber de que viaje hablaban o que es lo que pasaba, pero no le parecía correcto hacerlo. Por suerte Atreus comenzó la conversión
Atreus: Mi papá murió.... Su-Su ultimo deseo fue que esparciéramos sus cenizas en lo mas alto de la montaña..... Este viaje.....es todo para nosotros
Nai solo pudo mirarlo con tristeza y nostalgia, el chico le recordaba a el cuando perdió a su padre también, quería abrazarlo sentía que de alguna manera se abrazaría asimismo pero solo pudo darle sus condolencias y tomarlo del hombro
Bía saco unca pequeña bolsa y comenzó a poner las cenizas de su esposo en la bolsa y a pesar de estar casi de espaldas, se podía notar que sus ojos estaban por desbordarse algunas lágrimas
Nai: Oye Atreus, que tal si entramos a la casa? Deberíamos dejar a tu madre a solas un poco
Atreus: Y me podrías contar mas de tu mundo? Sobre tus padres? quiero saber como honrar
Nai al ver la cara de administración del pequeños en un momento tan triste solo pudo sonreírle, le recordaba a su hermano
Nai: Claro que si amigo....
Atreus corrió dentro de la casa, Bía escuchó toda la conversación y no pudo evitar emocionarse por dentro al ver a su hijo feliz e intrigado otra vez pero naturalmente no lo expreso y se lo guardó para si misma
Termino de guardar las cenizas, se detuvo unos instantes para mirar la bolsa y darle un pequeño beso. Después de unos segundos volteo un poco la cabeza para dirigirse a Nai...
Bía(Kratos): Gracias.....
Nai se detuvo para mirar a Bía, sorprendido y algo halagado, pero de alguna manera entendía ese comportamiento y solo pudo sonreírle y acentir con la cabeza
Nai: Se que no que conoces, pero no debes hacerlo sola, no hablo del viaje, hablo de tu hijo....
Después de decir eso el chico entro a la casa sin mirar atras
Bía se quedo unos instantes en silenció para después de unos segundos pronunciar algo que ni ella esperaba...
Bía(Kratos): Así que....Nai uh?....');

-- LIBRO 4
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 4, 'Capitulo 1', 'C1 ¿Q-Qué?
—¡No hay tiempo para perder, Jennifer! Te tienes que ir ahora, y por nada del mundo, hablar sobre mi. Paul ahora te sacará de aquí.
—Pero papá-
—No hay tiempo, cuando pueda, te buscaré —le dijo su padre, antes de que uno de sus custodios, tomaran a la jovencita de uno de sus brazos, y se la llevaran de allí.
—Rápido, Jennifer, la policía pronto llegará aquí —le dijo el tipo mientras iba corriendo con ella por los pasillos de su enorme casa.
—¿Pero qué fue lo que ocurrió? Porque de repente-
El custodio no la dejó continuar, la metió adentro de una camioneta que los esperaba afuera, y esta rápidamente arrancó. Jennifer observó que junto a ella, había lo que parecía una enorme jaula, cubierta con un toldo.
—Señorita Jennifer ¿Se encuentra bien?
—S-Sí ¿Tú sabes lo que está pasando, Oscar?
—No, pero me ordenaron llevarla hasta la casa de campo. Allí la estarán esperando para sacarla del país en el avión privado de su padre.
—¿Mi papá se metió en problemas?
—No lo sé.
La jovencita miró la jaula, y luego se debatió internamente si correr el toldo o no para ver qué había allí oculto... Sabía muy bien que su padre había hecho algo malo, de lo contrario, jamás la hubiesen sacado de su casa en medio de la madrugada.
—Oscar ¿Qué tienen aquí oculto?
—No se acerque, aunque está sedado, aún puede ser peligroso.
—¿Qué es? Es una jaula muy grande para ser un perro.
—Es... Es otra especie de animal salvaje —pronunció bajo.
Jeniffer frunció el ceño, e ignorando lo que el chófer había intentando hacerle creer, corrió un poco el toldo, observando desconcertada que era un muchacho el que estaba allí tendido en el suelo, inconsciente.
—¡Óscar! ¡Aquí hay un hombre!
—No es lo que cree, señorita, ese tipo de ahí-
—¡¿Por qué lo tienen encerrado?! —exclamó alarmada, al ver que estaba herido—. Necesita un médico, está sangrando.
—Le explicaré mejor cuando lleguemos a su casa, por favor, aléjese de él.
Jeniffer siguió observando al muchacho, y lo vio respirar con dificultad. Y fue estúpido, una acción instantánea, sin pensarlo siquiera por un segundo, tocó una de sus manos, que estaba cerrada en forma de puño, y lo escuchó gruñir.
Quitó la mano rápidamente, aterrada al escuchar aquello, y lo vio entre abrir los ojos, observando su extraño color verde.
—G-Gruñó —murmuró sin poder creerlo.
Ignoró las indicaciones que le habían dado, y de todos modos dejó su asiento en el avión, para ir hacia donde tenían al muchacho que gruñía. Él estaba viajando con ellos, y hasta el momento, a Jeniffer no le habían explicado porque gruñía.
Lo vio tendido en el suelo, dentro de su jaula, y se acercó a una distancia prudente. Al parecer, lo habían dormido una vez más.
—¿Puedes oírme? —pronunció en un tono bajo, observándolo—. ¿Puedes hacerlo? ¿O estás completamente sedado?
Esperó unos segundos, y al no recibir respuesta, se acercó un poco más.
—No sé cómo estás relacionado con mi padre, pero estoy segura, que tú tienes algo que ver con todo lo que está pasando.
Dió un par de pasos más cerca, y lo miró en silencio. Cabello pelirrojo ondulado, largo hasta los hombros, y bastante desaliñado. Piel clara, con pecas en varios sectores, y una barba un tanto desprolija, cubría gran parte de su rostro.
—Tú me gruñiste hoy ¿Verdad? Sé lo que oí, sé que fuiste tú, no pudo haber sido...
Dejó de hablar al escucharlo gruñir una vez más, y ver cómo la piel por encima de su nariz, se arrugaba un poco, entreabiendo los labios, mostrando sus colmillos.
—¿Cómo es posible que puedas gruñir? ¿Cómo es que tú puedes hacer eso?
Lo vio llevarse una mano al rostro, gruñendo por la luz que le molestaba en los ojos.
—¿Estás-?
—Señorita Jennifer, le dijimos que no podía entrar aquí, vamos —la interrumpió uno de los custodios que viajaba con ella, tomándola de la muñeca—. Debe salir de aquí.
—Pero no estaba haciendo nada malo, sólo quiero saber que es él.
—Si su padre nunca le habló al respecto, por algo fue —le dijo sacándola de la cabina, cerrando la puerta—. Por favor, aguarde en su asiento hasta que lleguemos.
La jovencita bufó molesta, y volvió a su asiento, mirando por la ventana. Odiaba que no quisieran contarle nada.
***
Y luego de más de diez horas de viaje, finalmente podrían bajar del avión. Jeniffer aún no tenía noticias de su padre, ni a dónde la estaban llevando, sólo que estaría segura.
—Venga conmigo.
—Paul ¿Cuánto tiempo debemos quedarnos aquí?
—El tiempo que su padre así lo disponga —le explicó mientras ambos bajaban por la escalera, hacia el exterior.
Jeniffer miró la jaula del muchacho pelirrojo, y luego a los custodios que estaban allí presentes. Pero... Lo que llamó más su atención al estar allí abajo, fueron los árboles, y las montañas.
—Paul ¿Dónde estamos?
—Es una isla.
—¿Q-Qué?
—Aquí nadie podrá hacerle daño, señorita Jeniffer. Y así será, siempre y cuando usted obedezca y se quede junto a nosotros. Es una isla que no está completamente explorada.
—¿Qué quieres decir con eso? ¿E-Existen nativos?
—Probablemente.
—Y si existen, deben ser unos salvajes —pronunció otro de sus custodios, tomando un arma—. Nada que un balazo no arregle.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 4, 'Capitulo 2', 'C2 ¿Q-Qué?
—¡No hay tiempo para perder, Jennifer! Te tienes que ir ahora, y por nada del mundo, hablar sobre mi. Paul ahora te sacará de aquí.
—Pero papá-
—No hay tiempo, cuando pueda, te buscaré —le dijo su padre, antes de que uno de sus custodios, tomaran a la jovencita de uno de sus brazos, y se la llevaran de allí.
—Rápido, Jennifer, la policía pronto llegará aquí —le dijo el tipo mientras iba corriendo con ella por los pasillos de su enorme casa.
—¿Pero qué fue lo que ocurrió? Porque de repente-
El custodio no la dejó continuar, la metió adentro de una camioneta que los esperaba afuera, y esta rápidamente arrancó. Jennifer observó que junto a ella, había lo que parecía una enorme jaula, cubierta con un toldo.
—Señorita Jennifer ¿Se encuentra bien?
—S-Sí ¿Tú sabes lo que está pasando, Oscar?
—No, pero me ordenaron llevarla hasta la casa de campo. Allí la estarán esperando para sacarla del país en el avión privado de su padre.
—¿Mi papá se metió en problemas?
—No lo sé.
La jovencita miró la jaula, y luego se debatió internamente si correr el toldo o no para ver qué había allí oculto... Sabía muy bien que su padre había hecho algo malo, de lo contrario, jamás la hubiesen sacado de su casa en medio de la madrugada.
—Oscar ¿Qué tienen aquí oculto?
—No se acerque, aunque está sedado, aún puede ser peligroso.
—¿Qué es? Es una jaula muy grande para ser un perro.
—Es... Es otra especie de animal salvaje —pronunció bajo.
Jeniffer frunció el ceño, e ignorando lo que el chófer había intentando hacerle creer, corrió un poco el toldo, observando desconcertada que era un muchacho el que estaba allí tendido en el suelo, inconsciente.
—¡Óscar! ¡Aquí hay un hombre!
—No es lo que cree, señorita, ese tipo de ahí-
—¡¿Por qué lo tienen encerrado?! —exclamó alarmada, al ver que estaba herido—. Necesita un médico, está sangrando.
—Le explicaré mejor cuando lleguemos a su casa, por favor, aléjese de él.
Jeniffer siguió observando al muchacho, y lo vio respirar con dificultad. Y fue estúpido, una acción instantánea, sin pensarlo siquiera por un segundo, tocó una de sus manos, que estaba cerrada en forma de puño, y lo escuchó gruñir.
Quitó la mano rápidamente, aterrada al escuchar aquello, y lo vio entre abrir los ojos, observando su extraño color verde.
—G-Gruñó —murmuró sin poder creerlo.
Ignoró las indicaciones que le habían dado, y de todos modos dejó su asiento en el avión, para ir hacia donde tenían al muchacho que gruñía. Él estaba viajando con ellos, y hasta el momento, a Jeniffer no le habían explicado porque gruñía.
Lo vio tendido en el suelo, dentro de su jaula, y se acercó a una distancia prudente. Al parecer, lo habían dormido una vez más.
—¿Puedes oírme? —pronunció en un tono bajo, observándolo—. ¿Puedes hacerlo? ¿O estás completamente sedado?
Esperó unos segundos, y al no recibir respuesta, se acercó un poco más.
—No sé cómo estás relacionado con mi padre, pero estoy segura, que tú tienes algo que ver con todo lo que está pasando.
Dió un par de pasos más cerca, y lo miró en silencio. Cabello pelirrojo ondulado, largo hasta los hombros, y bastante desaliñado. Piel clara, con pecas en varios sectores, y una barba un tanto desprolija, cubría gran parte de su rostro.
—Tú me gruñiste hoy ¿Verdad? Sé lo que oí, sé que fuiste tú, no pudo haber sido...
Dejó de hablar al escucharlo gruñir una vez más, y ver cómo la piel por encima de su nariz, se arrugaba un poco, entreabiendo los labios, mostrando sus colmillos.
—¿Cómo es posible que puedas gruñir? ¿Cómo es que tú puedes hacer eso?
Lo vio llevarse una mano al rostro, gruñendo por la luz que le molestaba en los ojos.
—¿Estás-?
—Señorita Jennifer, le dijimos que no podía entrar aquí, vamos —la interrumpió uno de los custodios que viajaba con ella, tomándola de la muñeca—. Debe salir de aquí.
—Pero no estaba haciendo nada malo, sólo quiero saber que es él.
—Si su padre nunca le habló al respecto, por algo fue —le dijo sacándola de la cabina, cerrando la puerta—. Por favor, aguarde en su asiento hasta que lleguemos.
La jovencita bufó molesta, y volvió a su asiento, mirando por la ventana. Odiaba que no quisieran contarle nada.
***
Y luego de más de diez horas de viaje, finalmente podrían bajar del avión. Jeniffer aún no tenía noticias de su padre, ni a dónde la estaban llevando, sólo que estaría segura.
—Venga conmigo.
—Paul ¿Cuánto tiempo debemos quedarnos aquí?
—El tiempo que su padre así lo disponga —le explicó mientras ambos bajaban por la escalera, hacia el exterior.
Jeniffer miró la jaula del muchacho pelirrojo, y luego a los custodios que estaban allí presentes. Pero... Lo que llamó más su atención al estar allí abajo, fueron los árboles, y las montañas.
—Paul ¿Dónde estamos?
—Es una isla.
—¿Q-Qué?
—Aquí nadie podrá hacerle daño, señorita Jeniffer. Y así será, siempre y cuando usted obedezca y se quede junto a nosotros. Es una isla que no está completamente explorada.
—¿Qué quieres decir con eso? ¿E-Existen nativos?
—Probablemente.
—Y si existen, deben ser unos salvajes —pronunció otro de sus custodios, tomando un arma—. Nada que un balazo no arregle.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 4, 'Capitulo 3', 'C3 ¿Q-Qué?
—¡No hay tiempo para perder, Jennifer! Te tienes que ir ahora, y por nada del mundo, hablar sobre mi. Paul ahora te sacará de aquí.
—Pero papá-
—No hay tiempo, cuando pueda, te buscaré —le dijo su padre, antes de que uno de sus custodios, tomaran a la jovencita de uno de sus brazos, y se la llevaran de allí.
—Rápido, Jennifer, la policía pronto llegará aquí —le dijo el tipo mientras iba corriendo con ella por los pasillos de su enorme casa.
—¿Pero qué fue lo que ocurrió? Porque de repente-
El custodio no la dejó continuar, la metió adentro de una camioneta que los esperaba afuera, y esta rápidamente arrancó. Jennifer observó que junto a ella, había lo que parecía una enorme jaula, cubierta con un toldo.
—Señorita Jennifer ¿Se encuentra bien?
—S-Sí ¿Tú sabes lo que está pasando, Oscar?
—No, pero me ordenaron llevarla hasta la casa de campo. Allí la estarán esperando para sacarla del país en el avión privado de su padre.
—¿Mi papá se metió en problemas?
—No lo sé.
La jovencita miró la jaula, y luego se debatió internamente si correr el toldo o no para ver qué había allí oculto... Sabía muy bien que su padre había hecho algo malo, de lo contrario, jamás la hubiesen sacado de su casa en medio de la madrugada.
—Oscar ¿Qué tienen aquí oculto?
—No se acerque, aunque está sedado, aún puede ser peligroso.
—¿Qué es? Es una jaula muy grande para ser un perro.
—Es... Es otra especie de animal salvaje —pronunció bajo.
Jeniffer frunció el ceño, e ignorando lo que el chófer había intentando hacerle creer, corrió un poco el toldo, observando desconcertada que era un muchacho el que estaba allí tendido en el suelo, inconsciente.
—¡Óscar! ¡Aquí hay un hombre!
—No es lo que cree, señorita, ese tipo de ahí-
—¡¿Por qué lo tienen encerrado?! —exclamó alarmada, al ver que estaba herido—. Necesita un médico, está sangrando.
—Le explicaré mejor cuando lleguemos a su casa, por favor, aléjese de él.
Jeniffer siguió observando al muchacho, y lo vio respirar con dificultad. Y fue estúpido, una acción instantánea, sin pensarlo siquiera por un segundo, tocó una de sus manos, que estaba cerrada en forma de puño, y lo escuchó gruñir.
Quitó la mano rápidamente, aterrada al escuchar aquello, y lo vio entre abrir los ojos, observando su extraño color verde.
—G-Gruñó —murmuró sin poder creerlo.
Ignoró las indicaciones que le habían dado, y de todos modos dejó su asiento en el avión, para ir hacia donde tenían al muchacho que gruñía. Él estaba viajando con ellos, y hasta el momento, a Jeniffer no le habían explicado porque gruñía.
Lo vio tendido en el suelo, dentro de su jaula, y se acercó a una distancia prudente. Al parecer, lo habían dormido una vez más.
—¿Puedes oírme? —pronunció en un tono bajo, observándolo—. ¿Puedes hacerlo? ¿O estás completamente sedado?
Esperó unos segundos, y al no recibir respuesta, se acercó un poco más.
—No sé cómo estás relacionado con mi padre, pero estoy segura, que tú tienes algo que ver con todo lo que está pasando.
Dió un par de pasos más cerca, y lo miró en silencio. Cabello pelirrojo ondulado, largo hasta los hombros, y bastante desaliñado. Piel clara, con pecas en varios sectores, y una barba un tanto desprolija, cubría gran parte de su rostro.
—Tú me gruñiste hoy ¿Verdad? Sé lo que oí, sé que fuiste tú, no pudo haber sido...
Dejó de hablar al escucharlo gruñir una vez más, y ver cómo la piel por encima de su nariz, se arrugaba un poco, entreabiendo los labios, mostrando sus colmillos.
—¿Cómo es posible que puedas gruñir? ¿Cómo es que tú puedes hacer eso?
Lo vio llevarse una mano al rostro, gruñendo por la luz que le molestaba en los ojos.
—¿Estás-?
—Señorita Jennifer, le dijimos que no podía entrar aquí, vamos —la interrumpió uno de los custodios que viajaba con ella, tomándola de la muñeca—. Debe salir de aquí.
—Pero no estaba haciendo nada malo, sólo quiero saber que es él.
—Si su padre nunca le habló al respecto, por algo fue —le dijo sacándola de la cabina, cerrando la puerta—. Por favor, aguarde en su asiento hasta que lleguemos.
La jovencita bufó molesta, y volvió a su asiento, mirando por la ventana. Odiaba que no quisieran contarle nada.
***
Y luego de más de diez horas de viaje, finalmente podrían bajar del avión. Jeniffer aún no tenía noticias de su padre, ni a dónde la estaban llevando, sólo que estaría segura.
—Venga conmigo.
—Paul ¿Cuánto tiempo debemos quedarnos aquí?
—El tiempo que su padre así lo disponga —le explicó mientras ambos bajaban por la escalera, hacia el exterior.
Jeniffer miró la jaula del muchacho pelirrojo, y luego a los custodios que estaban allí presentes. Pero... Lo que llamó más su atención al estar allí abajo, fueron los árboles, y las montañas.
—Paul ¿Dónde estamos?
—Es una isla.
—¿Q-Qué?
—Aquí nadie podrá hacerle daño, señorita Jeniffer. Y así será, siempre y cuando usted obedezca y se quede junto a nosotros. Es una isla que no está completamente explorada.
—¿Qué quieres decir con eso? ¿E-Existen nativos?
—Probablemente.
—Y si existen, deben ser unos salvajes —pronunció otro de sus custodios, tomando un arma—. Nada que un balazo no arregle.');

-- LIBRO 5
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 5, 'Capitulo 1', 'C1 ¿Dónde estoy??
Me e despertado en una habitación que no conozco lo único que recuerdo es......
Tiempo Presente:
Es hoy, es hoy por fin después de tiempo veré a Axel mi novio,
él y yo no nos hemos visto durante un largo tiempo puesto que él se fue de vacaciones a Francia y yo pues no tengo dinero para eso, pero eso no es un problema de echo yo me divertí vi películas en nextflix y aparte tenia snacks eso fue lo mejor ya que a mi encanta comer. Hoy por fin veré a mis amigos y a mi novio estoy tan feliz de verlo después de tanto tiempo, para ser honestos él es mi primer amor,mi primer novio.
Hoy será un año increíble ahora sin más que contar voy a vestirme me pondré un mallon negro y un top de encaje negro me llega un poco arriba del ombligo, mi pelo suelto y una camisa negra de botones desabrochados para que quede como un suéter y mi cabello suelto negro es lacio, me pondré unas botas de tacón y un poco de maquillaje en los ojos la verdad me pongo ropa negra debido a lo pálida que estoy, siempre ha sido un problema estar blanca, y vaya que si el sol te suele quemar más de lo normal.
En eso que voy bajando me encuentro a la esposa de mi padre Sophia una arpía que solo está con papá por su dinero a decir verdad mi padre no es adinerado como para que Sophia se haya casado con el, al contrario a y ni hablar de Sophi que es 10 años mayor que yo aproximadamente tiene 26 años de edad es rubia con ojos azules y es muy bella pero cuando abre la boca te empieza a caer mal.
-Hola papá.—Le doy un beso en la mejilla.
-Hija cómo estás?? Lista para tu primer día de escuela??
-Ja, lista no lo creo acaso no la ves, esta toda provocativa.
-Enserio no me había dado cuenta de ello, solo me visto y si me gusta me lo pongo así de simple.—Tomó una manzana y la muerdo.
-Si te das cuenta que vas a una escuela no???
-Y si te das cuenta que la ropa es libre en la escuela no??
-Ya basta dejen de discutir parecen niñas de 5 años.
-Tú hija empezó.
-¡TÚ EMPEZASTE!
En ese momento mi padre se levanta de la silla y se va, supongo que al trabajo en eso que me doy vuelta veo a Sophia con una sonrisa y vaya que da miedo.
-¿Qué tanto sonríes Sophi??
-Eso ya lo verás después, con permiso Kate.
Y en eso sale del comedor, sin duda será un año difícil bien en eso que salgo y pido un taxi ya que mi padre se a ido, le marco a mi mejor amigo Daniel.
-KATE.
-¡Daniel me aturdes no grites!
—O perdona Kate es que estoy muy feliz de escucharte, ¿vendrás a la fiesta??
—Por supuesto, no me la perdería por nada.
—Eso es todo esa es la intención te quiero Kate nos vemos bye.
Dicho esto me cuelga y en eso llego a la escuela, hubiera sido más fácil que mi padre me hubiera traído como todas las mañanas. En eso que voy entrando voy al casillero y saco mi mochila me doy la vuelta hasta pero escucho una voz muy conocida a mis espaldas...
—¡Kate amor!
—AXEL
Voy corriendo hacia él y me abalanzó sobre el, en ese momento me carga y mis piernas se enredan en su cintura.
—Eres tú, eres tu.—Lo lleno de besos en la cara.
-Kate si soy yo tranquila.—En eso me baja y sigue agarrando me la cintura. Le doy un beso tierno en la comisura de los labios y él me roba un beso.
-Vaya que extrañaba besar esa boquita.—dice pegando su frente a la mía.
—O cállate.—lo vuelvo a besar pero este es un beso diferente como de bienvenida y deseo.
—Vaya Kate si que tenías ganas de verme.—me toca la espalda baja con sus manos y yo pongo mis manos en su pecho.
—Y vaya que si.—Le guiñó el ojo.
En eso nos agarramos de las manos y entramos a clases, después de clases me encuentro con Daniel y me platica lo de la fiesta del viernes.
-Bien Daniel nos vemos.
—Vale Kate.—me da un beso en la mejilla.
-Nos estaremos viendo.
-Créeme eso ya lo sé, por cierto responde los mensajes.
Me doy la vuelta sin si quiera contestarle y tomo un taxi, me voy a casa.
Llegando a la casa fui directo a mi habitación y empecé a hablar por chat con Dani;
Dani : hola
Kate: hola
Dani: ¿Entonces el viernes?
Kate: El viernes ¡si!
Dani: A las 8:00
Kate: Está bien pediré permiso.
Dani: Bien nos vemos .
Kate: Bye
Dejo el teléfono en el escritorio de mi habitación y empiezo a hacer la tarea.
Después de terminar la tarea tocan mi habitación.
—Adelante.
—Kate tu padre quiere verte.
—Enserio Sophie no pudiste inventar algo mejor.
—Créeme que si querría hacerte la vida imposible ya lo habría echo, puedo seducir a tu padre y hacer lo que quiera con el.
Ella enserio estaba agotando toda mi paciencia.
—Dile que ya bajo.
—Por supuesto, por cierto si yo fuera tú no haría planes el viernes.
Antes de poder reclamarle sale de la habitación dejándome con la palabra en la boca; sea lo que sea que ella haya querido decir me a despertado mi curiosidad.
Bajo las escaleras y entro a la oficina de mi padre el cual está recargado en esa silla negra revisando unos papeles, me ve y deja los papeles dándome una señal para que me siente.
-Y bien Padre??
Me siento y pongo mis manos arriba del escritorio:
—Hija ¿cómo te fue en la escuela??
—Pues...
—Escucha, quiero que sepas que el viernes va a venir...
Esto no cuadra porque pasa esto cuando ya tengo planes, resulta que mi padre me cuenta que va a invitar a su jefe a cenar a la casa.
—Pero ¿¡QUÉ TE PASA PAPÁ!??
—De que hablas hija solo te comento para que ya estés preparada.
—Preparada ¿para que?? Yo no voy a verlo tengo planes.—me cruzo de brazos, y mi padre se empieza a reír moviendo la cabeza diciendo no.
—Tú no harás planes el viernes, mi jefe vendrá lo atenderé y haremos parecer que soy el padre perfecto y tú eres la hija perfecta y Sophia tú madre.
—Te volviste loco ¿no?
—No lo creo hija.
—Papá escucha yo tengo planes el viernes una fiesta y Sophia se ve más joven que tú, obviamente tú jefe no se va a creer que ella es mi madre.
—Quizás no, pero si le digo que es tu madrastra si.
—¡ES QUE ESTÁS LOCO!
—Pero Kate no grites solo te platico de mis planes.
—Exacto son tus planes, por lo tanto yo no debo estar incluida.
Y sin más que decir me levanto del asiento y salgo de la oficina golpeando la puerta. Estoy tan frustrada y tan enojada quien se cree que es él, para cambiarme los planes yo no le haré caso yo voy a ir a esa fiesta y voy a divertirme mucho con mi amigo y novio.
Agarro mi cel y le mando un mensaje a Dani;
Kate: ¿Dani??
Dani: Kate cómo estás ¿qué ocurre??
Kate: Mi padre no me
dejo ir Dani.
Dani: Hablas enserio pero será la mejor fiesta.
Kate: O ¡si! créeme nos veremos ahí.
Dani: No dices ¿que tu padre no te deja??
Kate: Si no me deja y ¿que??
voy a escaparme.
Dani: Wow hablas de ¿verdad??
Kate: Si será increíble,será
mi primera ves.
Dani: Pero qué chica, Kate
tú me sorprendes y yo que creía que era el chico malo .
Kate: Pues creíste mal iré
y vendré antes de que
mi padre se de cuenta.
Dani: Esa es mi chica .
Kate: Sigue soñando Dani.
Bien la fiesta ya es mañana tengo que alistarme y ponerme linda pero antes tengo que planear bien mi escape mi padre me habla para cenar pero estoy tan concentrada en que me voy a poner y como voy a escapar que ni siquiera me di cuenta que mi padre ya había entrado a mi habitación pero que le pasa.
—¿Qué quieres??
—Te traje tu cena.—correcto es fruta con yogurt tal y como me gusta pero estoy enojada con él no, así que mi respuesta es...
—No padre no tengo hambre.
—Bien entonces hablemos de lo de hoy en la tarde.
—Exactamente de ¿que quieres hablar?
—Hija se que estás enojada pero yo ya había hablado con Arturo sobre esto sabes.
—Sobre ¿mi??
—Por supuesto que no, sobre la cena.
—Y ¿por qué tengo que estar presente yo??
—Y porque no estarlo, mira si mi jefe me ve a mi, y luego te ve a ti y a Sophia no dudará en subirme de puesto.
—Es ¿que todo lo haces por avaricia?? Si quiera puedes pensar en mi, en cómo me siento.
Dicho esto agarro la ropa que tengo y la guardo después de todo si encontré el vestido y bueno sobre mi padre ¿enserio pueden existir hombres tan avariciosos?
—Escucha hija solo te trato de convencer para que no te enojaras porque de igual forma vas a estar en la cena ahora si me disculpas llevo prisa.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 5, 'Capitulo 2', 'C2 ¿Dónde estoy??
Me e despertado en una habitación que no conozco lo único que recuerdo es......
Tiempo Presente:
Es hoy, es hoy por fin después de tiempo veré a Axel mi novio,
él y yo no nos hemos visto durante un largo tiempo puesto que él se fue de vacaciones a Francia y yo pues no tengo dinero para eso, pero eso no es un problema de echo yo me divertí vi películas en nextflix y aparte tenia snacks eso fue lo mejor ya que a mi encanta comer. Hoy por fin veré a mis amigos y a mi novio estoy tan feliz de verlo después de tanto tiempo, para ser honestos él es mi primer amor,mi primer novio.
Hoy será un año increíble ahora sin más que contar voy a vestirme me pondré un mallon negro y un top de encaje negro me llega un poco arriba del ombligo, mi pelo suelto y una camisa negra de botones desabrochados para que quede como un suéter y mi cabello suelto negro es lacio, me pondré unas botas de tacón y un poco de maquillaje en los ojos la verdad me pongo ropa negra debido a lo pálida que estoy, siempre ha sido un problema estar blanca, y vaya que si el sol te suele quemar más de lo normal.
En eso que voy bajando me encuentro a la esposa de mi padre Sophia una arpía que solo está con papá por su dinero a decir verdad mi padre no es adinerado como para que Sophia se haya casado con el, al contrario a y ni hablar de Sophi que es 10 años mayor que yo aproximadamente tiene 26 años de edad es rubia con ojos azules y es muy bella pero cuando abre la boca te empieza a caer mal.
-Hola papá.—Le doy un beso en la mejilla.
-Hija cómo estás?? Lista para tu primer día de escuela??
-Ja, lista no lo creo acaso no la ves, esta toda provocativa.
-Enserio no me había dado cuenta de ello, solo me visto y si me gusta me lo pongo así de simple.—Tomó una manzana y la muerdo.
-Si te das cuenta que vas a una escuela no???
-Y si te das cuenta que la ropa es libre en la escuela no??
-Ya basta dejen de discutir parecen niñas de 5 años.
-Tú hija empezó.
-¡TÚ EMPEZASTE!
En ese momento mi padre se levanta de la silla y se va, supongo que al trabajo en eso que me doy vuelta veo a Sophia con una sonrisa y vaya que da miedo.
-¿Qué tanto sonríes Sophi??
-Eso ya lo verás después, con permiso Kate.
Y en eso sale del comedor, sin duda será un año difícil bien en eso que salgo y pido un taxi ya que mi padre se a ido, le marco a mi mejor amigo Daniel.
-KATE.
-¡Daniel me aturdes no grites!
—O perdona Kate es que estoy muy feliz de escucharte, ¿vendrás a la fiesta??
—Por supuesto, no me la perdería por nada.
—Eso es todo esa es la intención te quiero Kate nos vemos bye.
Dicho esto me cuelga y en eso llego a la escuela, hubiera sido más fácil que mi padre me hubiera traído como todas las mañanas. En eso que voy entrando voy al casillero y saco mi mochila me doy la vuelta hasta pero escucho una voz muy conocida a mis espaldas...
—¡Kate amor!
—AXEL
Voy corriendo hacia él y me abalanzó sobre el, en ese momento me carga y mis piernas se enredan en su cintura.
—Eres tú, eres tu.—Lo lleno de besos en la cara.
-Kate si soy yo tranquila.—En eso me baja y sigue agarrando me la cintura. Le doy un beso tierno en la comisura de los labios y él me roba un beso.
-Vaya que extrañaba besar esa boquita.—dice pegando su frente a la mía.
—O cállate.—lo vuelvo a besar pero este es un beso diferente como de bienvenida y deseo.
—Vaya Kate si que tenías ganas de verme.—me toca la espalda baja con sus manos y yo pongo mis manos en su pecho.
—Y vaya que si.—Le guiñó el ojo.
En eso nos agarramos de las manos y entramos a clases, después de clases me encuentro con Daniel y me platica lo de la fiesta del viernes.
-Bien Daniel nos vemos.
—Vale Kate.—me da un beso en la mejilla.
-Nos estaremos viendo.
-Créeme eso ya lo sé, por cierto responde los mensajes.
Me doy la vuelta sin si quiera contestarle y tomo un taxi, me voy a casa.
Llegando a la casa fui directo a mi habitación y empecé a hablar por chat con Dani;
Dani : hola
Kate: hola
Dani: ¿Entonces el viernes?
Kate: El viernes ¡si!
Dani: A las 8:00
Kate: Está bien pediré permiso.
Dani: Bien nos vemos .
Kate: Bye
Dejo el teléfono en el escritorio de mi habitación y empiezo a hacer la tarea.
Después de terminar la tarea tocan mi habitación.
—Adelante.
—Kate tu padre quiere verte.
—Enserio Sophie no pudiste inventar algo mejor.
—Créeme que si querría hacerte la vida imposible ya lo habría echo, puedo seducir a tu padre y hacer lo que quiera con el.
Ella enserio estaba agotando toda mi paciencia.
—Dile que ya bajo.
—Por supuesto, por cierto si yo fuera tú no haría planes el viernes.
Antes de poder reclamarle sale de la habitación dejándome con la palabra en la boca; sea lo que sea que ella haya querido decir me a despertado mi curiosidad.
Bajo las escaleras y entro a la oficina de mi padre el cual está recargado en esa silla negra revisando unos papeles, me ve y deja los papeles dándome una señal para que me siente.
-Y bien Padre??
Me siento y pongo mis manos arriba del escritorio:
—Hija ¿cómo te fue en la escuela??
—Pues...
—Escucha, quiero que sepas que el viernes va a venir...
Esto no cuadra porque pasa esto cuando ya tengo planes, resulta que mi padre me cuenta que va a invitar a su jefe a cenar a la casa.
—Pero ¿¡QUÉ TE PASA PAPÁ!??
—De que hablas hija solo te comento para que ya estés preparada.
—Preparada ¿para que?? Yo no voy a verlo tengo planes.—me cruzo de brazos, y mi padre se empieza a reír moviendo la cabeza diciendo no.
—Tú no harás planes el viernes, mi jefe vendrá lo atenderé y haremos parecer que soy el padre perfecto y tú eres la hija perfecta y Sophia tú madre.
—Te volviste loco ¿no?
—No lo creo hija.
—Papá escucha yo tengo planes el viernes una fiesta y Sophia se ve más joven que tú, obviamente tú jefe no se va a creer que ella es mi madre.
—Quizás no, pero si le digo que es tu madrastra si.
—¡ES QUE ESTÁS LOCO!
—Pero Kate no grites solo te platico de mis planes.
—Exacto son tus planes, por lo tanto yo no debo estar incluida.
Y sin más que decir me levanto del asiento y salgo de la oficina golpeando la puerta. Estoy tan frustrada y tan enojada quien se cree que es él, para cambiarme los planes yo no le haré caso yo voy a ir a esa fiesta y voy a divertirme mucho con mi amigo y novio.
Agarro mi cel y le mando un mensaje a Dani;
Kate: ¿Dani??
Dani: Kate cómo estás ¿qué ocurre??
Kate: Mi padre no me
dejo ir Dani.
Dani: Hablas enserio pero será la mejor fiesta.
Kate: O ¡si! créeme nos veremos ahí.
Dani: No dices ¿que tu padre no te deja??
Kate: Si no me deja y ¿que??
voy a escaparme.
Dani: Wow hablas de ¿verdad??
Kate: Si será increíble,será
mi primera ves.
Dani: Pero qué chica, Kate
tú me sorprendes y yo que creía que era el chico malo .
Kate: Pues creíste mal iré
y vendré antes de que
mi padre se de cuenta.
Dani: Esa es mi chica .
Kate: Sigue soñando Dani.
Bien la fiesta ya es mañana tengo que alistarme y ponerme linda pero antes tengo que planear bien mi escape mi padre me habla para cenar pero estoy tan concentrada en que me voy a poner y como voy a escapar que ni siquiera me di cuenta que mi padre ya había entrado a mi habitación pero que le pasa.
—¿Qué quieres??
—Te traje tu cena.—correcto es fruta con yogurt tal y como me gusta pero estoy enojada con él no, así que mi respuesta es...
—No padre no tengo hambre.
—Bien entonces hablemos de lo de hoy en la tarde.
—Exactamente de ¿que quieres hablar?
—Hija se que estás enojada pero yo ya había hablado con Arturo sobre esto sabes.
—Sobre ¿mi??
—Por supuesto que no, sobre la cena.
—Y ¿por qué tengo que estar presente yo??
—Y porque no estarlo, mira si mi jefe me ve a mi, y luego te ve a ti y a Sophia no dudará en subirme de puesto.
—Es ¿que todo lo haces por avaricia?? Si quiera puedes pensar en mi, en cómo me siento.
Dicho esto agarro la ropa que tengo y la guardo después de todo si encontré el vestido y bueno sobre mi padre ¿enserio pueden existir hombres tan avariciosos?
—Escucha hija solo te trato de convencer para que no te enojaras porque de igual forma vas a estar en la cena ahora si me disculpas llevo prisa.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 5, 'Capitulo 3', 'C3 ¿Dónde estoy??
Me e despertado en una habitación que no conozco lo único que recuerdo es......
Tiempo Presente:
Es hoy, es hoy por fin después de tiempo veré a Axel mi novio,
él y yo no nos hemos visto durante un largo tiempo puesto que él se fue de vacaciones a Francia y yo pues no tengo dinero para eso, pero eso no es un problema de echo yo me divertí vi películas en nextflix y aparte tenia snacks eso fue lo mejor ya que a mi encanta comer. Hoy por fin veré a mis amigos y a mi novio estoy tan feliz de verlo después de tanto tiempo, para ser honestos él es mi primer amor,mi primer novio.
Hoy será un año increíble ahora sin más que contar voy a vestirme me pondré un mallon negro y un top de encaje negro me llega un poco arriba del ombligo, mi pelo suelto y una camisa negra de botones desabrochados para que quede como un suéter y mi cabello suelto negro es lacio, me pondré unas botas de tacón y un poco de maquillaje en los ojos la verdad me pongo ropa negra debido a lo pálida que estoy, siempre ha sido un problema estar blanca, y vaya que si el sol te suele quemar más de lo normal.
En eso que voy bajando me encuentro a la esposa de mi padre Sophia una arpía que solo está con papá por su dinero a decir verdad mi padre no es adinerado como para que Sophia se haya casado con el, al contrario a y ni hablar de Sophi que es 10 años mayor que yo aproximadamente tiene 26 años de edad es rubia con ojos azules y es muy bella pero cuando abre la boca te empieza a caer mal.
-Hola papá.—Le doy un beso en la mejilla.
-Hija cómo estás?? Lista para tu primer día de escuela??
-Ja, lista no lo creo acaso no la ves, esta toda provocativa.
-Enserio no me había dado cuenta de ello, solo me visto y si me gusta me lo pongo así de simple.—Tomó una manzana y la muerdo.
-Si te das cuenta que vas a una escuela no???
-Y si te das cuenta que la ropa es libre en la escuela no??
-Ya basta dejen de discutir parecen niñas de 5 años.
-Tú hija empezó.
-¡TÚ EMPEZASTE!
En ese momento mi padre se levanta de la silla y se va, supongo que al trabajo en eso que me doy vuelta veo a Sophia con una sonrisa y vaya que da miedo.
-¿Qué tanto sonríes Sophi??
-Eso ya lo verás después, con permiso Kate.
Y en eso sale del comedor, sin duda será un año difícil bien en eso que salgo y pido un taxi ya que mi padre se a ido, le marco a mi mejor amigo Daniel.
-KATE.
-¡Daniel me aturdes no grites!
—O perdona Kate es que estoy muy feliz de escucharte, ¿vendrás a la fiesta??
—Por supuesto, no me la perdería por nada.
—Eso es todo esa es la intención te quiero Kate nos vemos bye.
Dicho esto me cuelga y en eso llego a la escuela, hubiera sido más fácil que mi padre me hubiera traído como todas las mañanas. En eso que voy entrando voy al casillero y saco mi mochila me doy la vuelta hasta pero escucho una voz muy conocida a mis espaldas...
—¡Kate amor!
—AXEL
Voy corriendo hacia él y me abalanzó sobre el, en ese momento me carga y mis piernas se enredan en su cintura.
—Eres tú, eres tu.—Lo lleno de besos en la cara.
-Kate si soy yo tranquila.—En eso me baja y sigue agarrando me la cintura. Le doy un beso tierno en la comisura de los labios y él me roba un beso.
-Vaya que extrañaba besar esa boquita.—dice pegando su frente a la mía.
—O cállate.—lo vuelvo a besar pero este es un beso diferente como de bienvenida y deseo.
—Vaya Kate si que tenías ganas de verme.—me toca la espalda baja con sus manos y yo pongo mis manos en su pecho.
—Y vaya que si.—Le guiñó el ojo.
En eso nos agarramos de las manos y entramos a clases, después de clases me encuentro con Daniel y me platica lo de la fiesta del viernes.
-Bien Daniel nos vemos.
—Vale Kate.—me da un beso en la mejilla.
-Nos estaremos viendo.
-Créeme eso ya lo sé, por cierto responde los mensajes.
Me doy la vuelta sin si quiera contestarle y tomo un taxi, me voy a casa.
Llegando a la casa fui directo a mi habitación y empecé a hablar por chat con Dani;
Dani : hola
Kate: hola
Dani: ¿Entonces el viernes?
Kate: El viernes ¡si!
Dani: A las 8:00
Kate: Está bien pediré permiso.
Dani: Bien nos vemos .
Kate: Bye
Dejo el teléfono en el escritorio de mi habitación y empiezo a hacer la tarea.
Después de terminar la tarea tocan mi habitación.
—Adelante.
—Kate tu padre quiere verte.
—Enserio Sophie no pudiste inventar algo mejor.
—Créeme que si querría hacerte la vida imposible ya lo habría echo, puedo seducir a tu padre y hacer lo que quiera con el.
Ella enserio estaba agotando toda mi paciencia.
—Dile que ya bajo.
—Por supuesto, por cierto si yo fuera tú no haría planes el viernes.
Antes de poder reclamarle sale de la habitación dejándome con la palabra en la boca; sea lo que sea que ella haya querido decir me a despertado mi curiosidad.
Bajo las escaleras y entro a la oficina de mi padre el cual está recargado en esa silla negra revisando unos papeles, me ve y deja los papeles dándome una señal para que me siente.
-Y bien Padre??
Me siento y pongo mis manos arriba del escritorio:
—Hija ¿cómo te fue en la escuela??
—Pues...
—Escucha, quiero que sepas que el viernes va a venir...
Esto no cuadra porque pasa esto cuando ya tengo planes, resulta que mi padre me cuenta que va a invitar a su jefe a cenar a la casa.
—Pero ¿¡QUÉ TE PASA PAPÁ!??
—De que hablas hija solo te comento para que ya estés preparada.
—Preparada ¿para que?? Yo no voy a verlo tengo planes.—me cruzo de brazos, y mi padre se empieza a reír moviendo la cabeza diciendo no.
—Tú no harás planes el viernes, mi jefe vendrá lo atenderé y haremos parecer que soy el padre perfecto y tú eres la hija perfecta y Sophia tú madre.
—Te volviste loco ¿no?
—No lo creo hija.
—Papá escucha yo tengo planes el viernes una fiesta y Sophia se ve más joven que tú, obviamente tú jefe no se va a creer que ella es mi madre.
—Quizás no, pero si le digo que es tu madrastra si.
—¡ES QUE ESTÁS LOCO!
—Pero Kate no grites solo te platico de mis planes.
—Exacto son tus planes, por lo tanto yo no debo estar incluida.
Y sin más que decir me levanto del asiento y salgo de la oficina golpeando la puerta. Estoy tan frustrada y tan enojada quien se cree que es él, para cambiarme los planes yo no le haré caso yo voy a ir a esa fiesta y voy a divertirme mucho con mi amigo y novio.
Agarro mi cel y le mando un mensaje a Dani;
Kate: ¿Dani??
Dani: Kate cómo estás ¿qué ocurre??
Kate: Mi padre no me
dejo ir Dani.
Dani: Hablas enserio pero será la mejor fiesta.
Kate: O ¡si! créeme nos veremos ahí.
Dani: No dices ¿que tu padre no te deja??
Kate: Si no me deja y ¿que??
voy a escaparme.
Dani: Wow hablas de ¿verdad??
Kate: Si será increíble,será
mi primera ves.
Dani: Pero qué chica, Kate
tú me sorprendes y yo que creía que era el chico malo .
Kate: Pues creíste mal iré
y vendré antes de que
mi padre se de cuenta.
Dani: Esa es mi chica .
Kate: Sigue soñando Dani.
Bien la fiesta ya es mañana tengo que alistarme y ponerme linda pero antes tengo que planear bien mi escape mi padre me habla para cenar pero estoy tan concentrada en que me voy a poner y como voy a escapar que ni siquiera me di cuenta que mi padre ya había entrado a mi habitación pero que le pasa.
—¿Qué quieres??
—Te traje tu cena.—correcto es fruta con yogurt tal y como me gusta pero estoy enojada con él no, así que mi respuesta es...
—No padre no tengo hambre.
—Bien entonces hablemos de lo de hoy en la tarde.
—Exactamente de ¿que quieres hablar?
—Hija se que estás enojada pero yo ya había hablado con Arturo sobre esto sabes.
—Sobre ¿mi??
—Por supuesto que no, sobre la cena.
—Y ¿por qué tengo que estar presente yo??
—Y porque no estarlo, mira si mi jefe me ve a mi, y luego te ve a ti y a Sophia no dudará en subirme de puesto.
—Es ¿que todo lo haces por avaricia?? Si quiera puedes pensar en mi, en cómo me siento.
Dicho esto agarro la ropa que tengo y la guardo después de todo si encontré el vestido y bueno sobre mi padre ¿enserio pueden existir hombres tan avariciosos?
—Escucha hija solo te trato de convencer para que no te enojaras porque de igual forma vas a estar en la cena ahora si me disculpas llevo prisa.');

-- LIBRO 6
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 6, 'Capitulo 1', 'C1 El malhumorado y dramático Xian Silver no tiene nada en común con la impulsiva e histérica Preswen Ellis.
O tal vez sí.
Por casualidad o por manía del destino, estas dos personas terminan atascadas entre el séptimo y octavo piso de un edificio. Contando los minutos a reloj mientras esperan que alguien los rescate, una rápida enemistad se forma entre ellos.
Cuando alguien los auxilia y logran volver a tierra firme, algo realmente extraño sucede: Brooke, novia de Xian, y Wells, novio de Preswen, envían a sus respectivas parejas el mismo mensaje al mismo tiempo.
Atando cabos sueltos, los recientes enemigos llegan a una conclusión: Brooke y Wells son infieles. Como si el chiste cósmico no hubiera dado gracia, aquí está la cereza del pastel: son amantes hace meses.
Así nace el plan Brells Quimmers.
Con el objetivo de desenmascarar a los desleales y dejarlos totalmente expuestos, revelando todos los secretos que han estado ocultando, Xian y Preswen se unen en una aventura de espionaje de principiantes para juntar todas las pruebas de la infidelidad.
¿Y qué mejor sitio para idear un plan que el lugar donde todo comenzó?
El elevador de Central Park.
?????????????????
Dicho todo esto, ¡comencemos! ¿Listos para desenmascarar a los infieles?
Tengo teléfono nuevo.
Tenía teléfono nuevo, mejor dicho.
Un brusco movimiento sacude el elevador. El móvil se zafa de mis dedos y oigo el momento exacto en que la pantalla se agrieta al hacer contacto con el piso. En otra ocasión sentiría cada centavo de dólar que gasté en él golpearme en los ojos, pero la sensación es usurpada por una de pánico cuando otra sacudida me hace tropezar.
—¡Terremoto! —advierto cubriendo mi cabeza con los brazos.
Se detiene de golpe. Tal vez no fue un terremoto. Ni siquiera sé si Nueva York es una zona de movimientos sísmicos, pero Google me lo dirá si sobrevivo a esto.
Colapso contra alguien que se esconde en el fondo de la caja metálica y, acto seguido, mi trasero saluda el suelo. El hombre, quien me podría haber atrapado y ahorrado la caída junto con el dolor de coxis, ni siquiera me tiende una mano cuando compartimos una mirada.
Arqueo una ceja para provocar una reacción de su parte, pero no obtengo respuesta.
Me pongo en posición vertical otra vez con los huesos todavía aturdidos. Él, muy despreocupado, cruza un tobillo sobre el otro, se recarga en la barandilla y chequea su para nada fracturado teléfono. Aún masajeando mis posaderas me inclino para recoger mi propio móvil. Entonces, como si ya no fuera suficiente el hecho de que se comportó como un maleducado al no ayudarme, se empieza a reír.
Hago el ejercicio de respiración que me enseñó la psicóloga. Me doy cuenta que no apacigua mi enojo.
—¿Por qué te ríes de las desgracias ajenas, pedazo de imbécil impertinente? —suelto.
Su risa cesa. Aprieta los delgadísimos labios en una línea inexpresiva. Si fuéramos amigos le recomendaría a dónde ir por algo de botox. Su mandíbula salpicada de incipiente barba pelirroja se tensa y sus ojos se muestran flemáticos. Ladea la cabeza y un mechón cubre el ceño que se formó entre sus cejas.
—¿Disculpa?
¿Tiene el descaro de indignarse? La cólera hierve en mi sangre como el agua en el fuego lista para preparar el té. Estoy preparada para agasajarlo con una taza llena de lecciones por reírse a costa del mal día que tienen los demás.
—Casi tuve que vender medio hígado para pagar esto. —Levanto el teléfono hasta pegarlo a su nariz—. Al menos ten la consideración de tratar de encubrir ese sentido del humor tan oscuro tuyo, ¡infeliz!
—Tienes suerte, el hígado se regenera.
No contesto. Cuando te encuentras con una persona grosera solo tienes dos opciones: ignorarla, como intento hacer en este momento, o partirle 206 huesos del cuerpo con un martillo de educación que, dado que estoy encerrada entre el séptimo y octavo piso de un edificio, no poseo.
La segunda opción me gusta más, pero en la vida a veces hay que conformarse.
Por milagro, suerte o azar, mi teléfono sigue andando. Sin embargo, no hay señal. Mi madre diría que Dios te da pero también te quita.
Toco los botones del tablero y pido auxilio.
—¡Estoy atrapada! ¡¿Alguien puede ayudarme?! —Golpeo las puertas.
—¿Qué hay de mí? Yo también estoy atrapado.
—Tú eres parte del paisaje.
—Soy un ser humano. —Se cruza de brazos—. Respiro, igual que tú. Quiero salir de aquí, más que tú.
—Te robas el poco oxígeno que tenemos —corrijo.
Me alejo, pero no hay mucho espacio que ocupar aquí. Me deslizo contra una de las paredes y me quito los tacones. Estoy exhausta. Ni siquiera es mediodía y ya deseo llegar a casa, poner Netflix y tratar de adivinar vía olfato qué hará Wells de cenar. Espero que sea pasta con salsa y pequeñas albóndigas que se deshagan en mi paladar cuando mis incisivos se claven en la jugosa carne de...
—Soy Xian.
Mi fantasía gastronómica se cae a pedazos. Lo observo en silencio y me digo que si vamos a estar atrapados por un largo rato, es necesario que intentemos coexistir de la forma más civilizada posible. Si me ahogo con mi propia lengua me gustaría que hiciera el intento de salvarme. Es una cuestión de supervivencia.
—Preswen.
Le tiendo una mano desde donde estoy, demasiado fatigada como para ponerme de pie otra vez. Es como cuando encuentro esa posición cómoda en la cama y recuerdo que no me lavé los dientes.
En este caso ignoraré la higiene bucal.
—¿Qué clase de nombre es Preswen? —Se burla.
—¿Qué clase de nombre es Xian?
—Un nombre original.
—Preswen también es original.
—Originalmente feo.
Me vale un frijol la coexistencia ahora.
—Tus habilidades sociales apestan, ¿cómo pretendes caerle bien a los demás con una actitud tan despectiva? No puedes ir por ahí diciendo cosas ofensivas.
—No me importa caerle bien a la gente, Pretzel.
—Preswen —corrijo.
—Como quieras, me conformo con ser tolerable para mi madre, mi novia y mi gato. No me interesa cómo me ve el resto.
Se deja caer frente a mí y estira sus piernas kilométricas. Observo sus zapatos lustrados, los caquis, el jersey a cuadros sin arrugas y las solapas de la camisa blanca que lleva debajo. Tiene un aspecto urbano y distinguido, y me pregunto si trabajará en las oficinas de este edificio. La torre Obsidiana, conocida así por su particular color, es una de las más nuevas de Nueva York. No tardó en volverse icónica por su altura y extraña arquitectura cilíndrica intercalada con decenas de pisos en forma de rombos. En las oficinas de la cima está la junta directiva de D-Walls Ediciones, la editorial que estoy intentando que me publique.
Tal vez podría sacar provecho de esta calamitosa situación. Después de todo, él se rió a mi costa. No me sentiré mal por esto.
—Así que... ¿Trabajas aquí? —Tamborileo los dedos contra mi muslo.
—¿Por qué quieres saberlo? —desconfía, sin ser ningún tonto.
—Solo intento hacer algo de conversación. Eso hace la gente normal cuando se ve obligada a estar recluida en un elevador con un extraño.
—No lo intentes. Teniendo en cuenta que los teléfonos no tienen señal, hay dos cosas para hacer aquí dentro: hablar contigo o contar los segundos en la espera de que nos saquen —explica echando un vistazo a su reloj—. Prefiero la segunda opción, sin ofender.
—Me estás ofendiendo.
-Supongo que es bueno que no importe.
—Eres grosero.
—¿Y? —Enarca una ceja con indiferencia.
Me pongo de pie y acerco a las puertas otra vez. Me echo la cartera al hombro y sostengo los tacones con una mano mientras con la otra golpeo el metal.
« Sáquenme de aquí, sáquenme antes de que aplaste su cráneo contra el piso ».
—Deja de intentarlo, Pretzel.
—Es Preswen, me llamo Preswen —digo exasperada—. ¿Por qué insistes en llamarme como un producto de panadería?
Se encoge de hombros.
—Tal vez tengo hambre.
—Solo procura no recurrir al canibalismo tras la primera hora de encierro.
« No lo golpees, no le hables, piensa en Wells semidesnudo cocinando pasta con ese delantal que le regalaste para su cumpleaños. Piensa en la botella de vino que está esperando en casa ».
Pasta. Wells en delantal. Alcohol. Pasta. Wells en delantal. Alcohol.
—Creo que no tendremos que recurrir al canibalismo después de todo —anuncia Xian cuando las luces del techo parpadean.
Alguien ha puesto la caja de hojalata en funcionamiento. Comenzamos a descender.
El pelirrojo me da un empujón con la cadera para que le haga lugar frente a las puertas. Lo miro con los ojos entrecerrados y cargados de desdén antes de tomarlo sin permiso del hombro para hacer equilibrio y ponerme los zapatos.
—Oficialmente fueron los diez minutos más largos de mi existencia —susurra.
Las puertas se abren y salimos disparados, incapaces de estar un segundo más dentro de la pequeña habitación platinada con el otro. Sin embargo, no es la idea más inteligente ya que no vemos al hombre de mantenimiento que nos ha rescatado, mucho menos a sus herramientas esparcidas en el mármol.
Xian y yo tropezamos y rodamos por el piso. No es hasta que somos una maraña de brazos, piernas y cabezas que me percato que mi teléfono ha abandonado mis dedos por segunda vez en el día. Me incorporo sobre un brazo, clavando mi codo entre los omóplatos del grosero. Esto lo lleva a apretar los dientes para reprimir un gruñido mientras alcanzo mi móvil.
—¡Lo siento, lo siento!
—No te preocupes, puedes pagar mi factura médica —dice sin aliento.
—No te hablaba a ti, le hablaba al teléfono.
Alcanzo el celular y observo la pantalla, la cual, extrañamente, no tiene rastro de fractura alguna. Al instante llega un mensaje.
 Oops! This image does not follow our content guidelines. To continue publishing, please remove it or upload a different image.
Wells no pone corazones.
—No sabía que tenías novio, supongo que los milagros existen —comenta leyendo un mensaje que acaba de llegar al que reconozco como mi celular. La pantalla agrietada es una reciente característica—. Milagros algo defectuosos, porque te ha dejado plantada.
—Sabes de la existencia del karma, ¿verdad?
Fija los ojos en el móvil que sostengo y yo imito la acción, leyendo las líneas del mensaje que acabo de recibir y que se vislumbra entre sus dedos
 Oops! This image does not follow our content guidelines. To continue publishing, please remove it or upload a different image.
—¿Qué...? —comienza.
—¿...diablos? —termino.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 6, 'Capitulo 2', 'C2 El malhumorado y dramático Xian Silver no tiene nada en común con la impulsiva e histérica Preswen Ellis.
O tal vez sí.
Por casualidad o por manía del destino, estas dos personas terminan atascadas entre el séptimo y octavo piso de un edificio. Contando los minutos a reloj mientras esperan que alguien los rescate, una rápida enemistad se forma entre ellos.
Cuando alguien los auxilia y logran volver a tierra firme, algo realmente extraño sucede: Brooke, novia de Xian, y Wells, novio de Preswen, envían a sus respectivas parejas el mismo mensaje al mismo tiempo.
Atando cabos sueltos, los recientes enemigos llegan a una conclusión: Brooke y Wells son infieles. Como si el chiste cósmico no hubiera dado gracia, aquí está la cereza del pastel: son amantes hace meses.
Así nace el plan Brells Quimmers.
Con el objetivo de desenmascarar a los desleales y dejarlos totalmente expuestos, revelando todos los secretos que han estado ocultando, Xian y Preswen se unen en una aventura de espionaje de principiantes para juntar todas las pruebas de la infidelidad.
¿Y qué mejor sitio para idear un plan que el lugar donde todo comenzó?
El elevador de Central Park.
?????????????????
Dicho todo esto, ¡comencemos! ¿Listos para desenmascarar a los infieles?
Tengo teléfono nuevo.
Tenía teléfono nuevo, mejor dicho.
Un brusco movimiento sacude el elevador. El móvil se zafa de mis dedos y oigo el momento exacto en que la pantalla se agrieta al hacer contacto con el piso. En otra ocasión sentiría cada centavo de dólar que gasté en él golpearme en los ojos, pero la sensación es usurpada por una de pánico cuando otra sacudida me hace tropezar.
—¡Terremoto! —advierto cubriendo mi cabeza con los brazos.
Se detiene de golpe. Tal vez no fue un terremoto. Ni siquiera sé si Nueva York es una zona de movimientos sísmicos, pero Google me lo dirá si sobrevivo a esto.
Colapso contra alguien que se esconde en el fondo de la caja metálica y, acto seguido, mi trasero saluda el suelo. El hombre, quien me podría haber atrapado y ahorrado la caída junto con el dolor de coxis, ni siquiera me tiende una mano cuando compartimos una mirada.
Arqueo una ceja para provocar una reacción de su parte, pero no obtengo respuesta.
Me pongo en posición vertical otra vez con los huesos todavía aturdidos. Él, muy despreocupado, cruza un tobillo sobre el otro, se recarga en la barandilla y chequea su para nada fracturado teléfono. Aún masajeando mis posaderas me inclino para recoger mi propio móvil. Entonces, como si ya no fuera suficiente el hecho de que se comportó como un maleducado al no ayudarme, se empieza a reír.
Hago el ejercicio de respiración que me enseñó la psicóloga. Me doy cuenta que no apacigua mi enojo.
—¿Por qué te ríes de las desgracias ajenas, pedazo de imbécil impertinente? —suelto.
Su risa cesa. Aprieta los delgadísimos labios en una línea inexpresiva. Si fuéramos amigos le recomendaría a dónde ir por algo de botox. Su mandíbula salpicada de incipiente barba pelirroja se tensa y sus ojos se muestran flemáticos. Ladea la cabeza y un mechón cubre el ceño que se formó entre sus cejas.
—¿Disculpa?
¿Tiene el descaro de indignarse? La cólera hierve en mi sangre como el agua en el fuego lista para preparar el té. Estoy preparada para agasajarlo con una taza llena de lecciones por reírse a costa del mal día que tienen los demás.
—Casi tuve que vender medio hígado para pagar esto. —Levanto el teléfono hasta pegarlo a su nariz—. Al menos ten la consideración de tratar de encubrir ese sentido del humor tan oscuro tuyo, ¡infeliz!
—Tienes suerte, el hígado se regenera.
No contesto. Cuando te encuentras con una persona grosera solo tienes dos opciones: ignorarla, como intento hacer en este momento, o partirle 206 huesos del cuerpo con un martillo de educación que, dado que estoy encerrada entre el séptimo y octavo piso de un edificio, no poseo.
La segunda opción me gusta más, pero en la vida a veces hay que conformarse.
Por milagro, suerte o azar, mi teléfono sigue andando. Sin embargo, no hay señal. Mi madre diría que Dios te da pero también te quita.
Toco los botones del tablero y pido auxilio.
—¡Estoy atrapada! ¡¿Alguien puede ayudarme?! —Golpeo las puertas.
—¿Qué hay de mí? Yo también estoy atrapado.
—Tú eres parte del paisaje.
—Soy un ser humano. —Se cruza de brazos—. Respiro, igual que tú. Quiero salir de aquí, más que tú.
—Te robas el poco oxígeno que tenemos —corrijo.
Me alejo, pero no hay mucho espacio que ocupar aquí. Me deslizo contra una de las paredes y me quito los tacones. Estoy exhausta. Ni siquiera es mediodía y ya deseo llegar a casa, poner Netflix y tratar de adivinar vía olfato qué hará Wells de cenar. Espero que sea pasta con salsa y pequeñas albóndigas que se deshagan en mi paladar cuando mis incisivos se claven en la jugosa carne de...
—Soy Xian.
Mi fantasía gastronómica se cae a pedazos. Lo observo en silencio y me digo que si vamos a estar atrapados por un largo rato, es necesario que intentemos coexistir de la forma más civilizada posible. Si me ahogo con mi propia lengua me gustaría que hiciera el intento de salvarme. Es una cuestión de supervivencia.
—Preswen.
Le tiendo una mano desde donde estoy, demasiado fatigada como para ponerme de pie otra vez. Es como cuando encuentro esa posición cómoda en la cama y recuerdo que no me lavé los dientes.
En este caso ignoraré la higiene bucal.
—¿Qué clase de nombre es Preswen? —Se burla.
—¿Qué clase de nombre es Xian?
—Un nombre original.
—Preswen también es original.
—Originalmente feo.
Me vale un frijol la coexistencia ahora.
—Tus habilidades sociales apestan, ¿cómo pretendes caerle bien a los demás con una actitud tan despectiva? No puedes ir por ahí diciendo cosas ofensivas.
—No me importa caerle bien a la gente, Pretzel.
—Preswen —corrijo.
—Como quieras, me conformo con ser tolerable para mi madre, mi novia y mi gato. No me interesa cómo me ve el resto.
Se deja caer frente a mí y estira sus piernas kilométricas. Observo sus zapatos lustrados, los caquis, el jersey a cuadros sin arrugas y las solapas de la camisa blanca que lleva debajo. Tiene un aspecto urbano y distinguido, y me pregunto si trabajará en las oficinas de este edificio. La torre Obsidiana, conocida así por su particular color, es una de las más nuevas de Nueva York. No tardó en volverse icónica por su altura y extraña arquitectura cilíndrica intercalada con decenas de pisos en forma de rombos. En las oficinas de la cima está la junta directiva de D-Walls Ediciones, la editorial que estoy intentando que me publique.
Tal vez podría sacar provecho de esta calamitosa situación. Después de todo, él se rió a mi costa. No me sentiré mal por esto.
—Así que... ¿Trabajas aquí? —Tamborileo los dedos contra mi muslo.
—¿Por qué quieres saberlo? —desconfía, sin ser ningún tonto.
—Solo intento hacer algo de conversación. Eso hace la gente normal cuando se ve obligada a estar recluida en un elevador con un extraño.
—No lo intentes. Teniendo en cuenta que los teléfonos no tienen señal, hay dos cosas para hacer aquí dentro: hablar contigo o contar los segundos en la espera de que nos saquen —explica echando un vistazo a su reloj—. Prefiero la segunda opción, sin ofender.
—Me estás ofendiendo.
-Supongo que es bueno que no importe.
—Eres grosero.
—¿Y? —Enarca una ceja con indiferencia.
Me pongo de pie y acerco a las puertas otra vez. Me echo la cartera al hombro y sostengo los tacones con una mano mientras con la otra golpeo el metal.
« Sáquenme de aquí, sáquenme antes de que aplaste su cráneo contra el piso ».
—Deja de intentarlo, Pretzel.
—Es Preswen, me llamo Preswen —digo exasperada—. ¿Por qué insistes en llamarme como un producto de panadería?
Se encoge de hombros.
—Tal vez tengo hambre.
—Solo procura no recurrir al canibalismo tras la primera hora de encierro.
« No lo golpees, no le hables, piensa en Wells semidesnudo cocinando pasta con ese delantal que le regalaste para su cumpleaños. Piensa en la botella de vino que está esperando en casa ».
Pasta. Wells en delantal. Alcohol. Pasta. Wells en delantal. Alcohol.
—Creo que no tendremos que recurrir al canibalismo después de todo —anuncia Xian cuando las luces del techo parpadean.
Alguien ha puesto la caja de hojalata en funcionamiento. Comenzamos a descender.
El pelirrojo me da un empujón con la cadera para que le haga lugar frente a las puertas. Lo miro con los ojos entrecerrados y cargados de desdén antes de tomarlo sin permiso del hombro para hacer equilibrio y ponerme los zapatos.
—Oficialmente fueron los diez minutos más largos de mi existencia —susurra.
Las puertas se abren y salimos disparados, incapaces de estar un segundo más dentro de la pequeña habitación platinada con el otro. Sin embargo, no es la idea más inteligente ya que no vemos al hombre de mantenimiento que nos ha rescatado, mucho menos a sus herramientas esparcidas en el mármol.
Xian y yo tropezamos y rodamos por el piso. No es hasta que somos una maraña de brazos, piernas y cabezas que me percato que mi teléfono ha abandonado mis dedos por segunda vez en el día. Me incorporo sobre un brazo, clavando mi codo entre los omóplatos del grosero. Esto lo lleva a apretar los dientes para reprimir un gruñido mientras alcanzo mi móvil.
—¡Lo siento, lo siento!
—No te preocupes, puedes pagar mi factura médica —dice sin aliento.
—No te hablaba a ti, le hablaba al teléfono.
Alcanzo el celular y observo la pantalla, la cual, extrañamente, no tiene rastro de fractura alguna. Al instante llega un mensaje.
 Oops! This image does not follow our content guidelines. To continue publishing, please remove it or upload a different image.
Wells no pone corazones.
—No sabía que tenías novio, supongo que los milagros existen —comenta leyendo un mensaje que acaba de llegar al que reconozco como mi celular. La pantalla agrietada es una reciente característica—. Milagros algo defectuosos, porque te ha dejado plantada.
—Sabes de la existencia del karma, ¿verdad?
Fija los ojos en el móvil que sostengo y yo imito la acción, leyendo las líneas del mensaje que acabo de recibir y que se vislumbra entre sus dedos
 Oops! This image does not follow our content guidelines. To continue publishing, please remove it or upload a different image.
—¿Qué...? —comienza.
—¿...diablos? —termino.');

-- LIBRO 7
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 7, 'Capitulo 1', 'C1 —Joder, esto está petado —protestó Martín al entrar en El Ariel.
En efecto, había tanta gente en el oscuro bar que a pesar de sus pequeñas dimensiones llegar al fondo, donde estaban los baños, podía ser una tarea complicada. Era lo habitual en El Ariel. Si ibas por la calle con ganas de orinar El Ariel no era una buena opción.
Los fines de semana el bar solía estar a rebosar de gente. De almas con ganas de comerse el mundo, que solo podían permitirse un par de copas. Hambrientos de historias de amor que caducaban al amanecer, de exaltadas declaraciones de amistad, de esa euforia que duraba un estribillo; hambrientos también de conflicto, de drama, de cualquier cosa que les hiciera sentir vivos. La música acallaba sus problemas, sus inhibiciones se ahogaban en alcohol y la oscuridad se tragaba sus complejos. Una oscuridad que muchos aprovechaban para perderse en otros labios y cometer deliciosos errores.
Las paredes tenían tantas capas de pintura que te podías rascar la espalda frotándote con las irregularidades y estaban vestidas con carteles de los grupos favoritos de los dueños, entre ellos Lamb of God, The Alan Parsons Project, The Mars Volta o Gojira. Resultaba irónico que, aunque sonaran grupo similares, los de los carteles rara vez se pincharan en El Ariel. Había pegatinas de todo tipo por las paredes, la barra y los baños. Del techo colgaba una enorme tela que rezaba "Ariel", resto de alguna campaña de publicidad del famoso detergente. En realidad, el bar se llamaba Alameda, pero todo el mundo se refería a él como El Ariel, por aquel antiguo trapo. Era un tugurio donde nadie miraba al suelo por temor a lo que podían encontrar ahí abajo. Olía a aire acondicionado sucio, tabaco y sudor. Sonaba Machine Head.
—Qué va, está bien. —Iker se quitó la sudadera.  
—Acabamos de entrar y ya me estoy asando —dijo Martín saludando hacia el fondo del garito.
—Que no, está perfecto —dijo Iker.
—Es todo ese pelo —dijo Martín, señalando la fosca melena y la descuidada barba negra de Iker—, te protege de las inclemencias meteorológicas.
—Deberías probarlo —dijo Iker—, y quitarte ese peinado de jugador del Atleti.
—Se llama Pompadour y a Paula le gusta.
Iker le miró con preocupación. Le había visto quitarse los piercings, deshacerse de sus camisetas de grupos hardcore y vender su guitarra en internet, pero seguía sin acostumbrarse a verle mutar por aquella chica
—Lo que tú digas. Vamos a por una copa. Hay que celebrar, tío. —Le dio una palmada en la espalda.
A Martín le habían tocado en un sorteo seis entradas para un concierto de Metallica en Bilbao. Estaba en paro así que solo habría podido permitirse comprar una si hubiese dejado de comer durante medio mes. Lo sabía porque había hecho cuentas y se lo había planteado. Le gustaba comer, pero Metallica le gustaba aún más. Haber ganado ese sorteo no solo le permitiría cumplir el sueño de ver a uno de sus grupos favoritos, sino que podría llevarse a su pareja y sus amigos con él. Ese era el verdadero lujo y quería celebrarlo por todo lo alto
Fueron a la barra donde Sami se afanaba en servir copas. Les saludó con un gesto de la cabeza, pero tuvieron que esperar a que acabara de servir al resto de clientes para que les atendiera.
—¿Qué os pongo? —les preguntó Sami mientras llenaba de hielos tres vasos a la vez.
—Roncola —dijeron Martín e Iker a la vez.
—Un vodka con naranja, Sami —pidió una voz a sus espaldas.
—A Hugo no le sirvas —Martín señaló al chico que acababa de hablar—, que ha llegado tarde.
—No me habéis esperado, cabrones —les reprochó Hugo.
—Te hemos estado esperando quince minutos en el metro —gruñó Iker.
—He llegado a y dieciséis y ya no estabais. —Hugo alargó la mano para coger la copa que Sami acababa de dejar en la barra para él—. Eh, Sami ¿te has enterado de que nos vamos a ver a Metallica?
—¿No estaban agotadas las entradas? —preguntó Sami mientras les cobraba.
—Martín ha ganado un concurso en Twitter —dijo Hugo— y le han dado seis.
Martín le dio un codazo disimulado.
—Enhorabuena, Mart —Sami le guiñó un ojo—. Oye, hay que celebrar. Venga, que os invito. ¿De qué queréis el chupito?
Tras tomarse el chupito se fueron los tres a su esquina, cerca de la máquina de tabaco.
—Nos ha invitado para que la invitemos a ella —advirtió Iker.
Martín se dirigió a Hugo
—No cuentes cuántas entradas son, tío. Que la peña se acopla.
—¿No os molaría que se viniera Sami?
Martín e Iker se miraron. Sami era una diosa tatuada, con piercings, rastas rosas y un cuerpo de infarto. Además, era simpática y se manejaba bien con los pesados. Rezumaba tal seguridad que no parecía diez sino cien años mayor que ellos. Estaba demasiado bien y eso les intimidaba.
—¿Estáis saliendo o qué? —Martín trató de indagar
—¿Quienes? —preguntó Hugo.
—Sami y tú.
—¿Que dices? —Hugo se rio—. Solo nos liamos en Halloween.
—Y en el cumpleaños de Nuria —puntualizó Iker.
—Y en el cumpleaños de Nuria —dijo Hugo —pero que no os montéis pelis, yo paso de salir con nadie. Al principio muy bien pero luego son todas unas locas. Por cierto, ¿se viene tu piba?
—Sí. —Martín respondió algo contrariado. No estaba seguro de por qué, pero eso le había ofendido.
—¿Conduce? —preguntó Hugo.
—No. ¿Por?
—Joder, pues sigo sin puntos en el carnet —dijo Hugo— y paso de movidas. Además, a mi furgo siempre la paran.
La pintura desgastada, los arañazos y las abolladuras en la carrocería del vehículo llamaban a menudo la atención de la policía
Martín e Iker se miraron preocupados. Ninguna de las personas a las que Martín había invitado al concierto podía conducir, y este se celebraba al día siguiente así que tenían poco tiempo encontrar a un conductor. Cualquier otro medio de transporte era demasiado caro.
—Ahora vengo. —Hugo se dirigió al fondo del garito, donde una chica rubia le estaba saludando
A diferencia de Martín, Hugo no había cambiado por una chica, lo había hecho por todas. Años atrás reemplazó las camisetas de grupos por prendas lisas lo suficientemente oscuras para no desentonar en un bar como aquel y lo suficientemente caras para ir después a una discoteca y ligarse a cualquier chica, fuesen cuales fuesen sus gustos musicales. Cambió los porros por batidos de proteínas y las partidas al Call of Duty por horas en el gimnasio. En las entrevistas de trabajo afirmaba que le gustaba cocinar y el senderismo, pero pasear por la calle buscando un cajero no es senderismo y preparar café no se considera cocinar. Se salió con la suya, era el único en su grupo de amigos con un trabajo que no estaba mal pagado, algo complicado en Madrid
—El que pasa de pibas —dijo Martín haciéndole burla.
—Oye, ¿qué vamos a hacer con lo del coche? —preguntó Iker.
—Se lo decimos al Pintxo —sugirió Martín.
El Pintxo era uno de sus pocos amigos que conducía y además podía estar interesado en ir a un concierto de Metallica. El tráfico de Madrid, la dificultad para aparcar, la comodidad del transporte público y lo caro que resultaba mantener un coche hacían que la mayoría de sus amigos aún no condujera
—Se va con los de su grupo.
Una chica se acercó por detrás de ellos y les abrazó con todo el cuerpo, con ímpetu, colgándose de sus hombros y dejando caer su peso sobre ellos. Aunque era pequeña, Martín estuvo a punto de tirar la copa por lo repentino de aquel gesto.
—¡Hey! Me ha contado Sami que os vais a Metallica —dijo la chica—. Enhorabuena, Martín. Qué puta coña tenéis, qué envidia.
—Gracias, Be. —Martín la saludó dándole dos besos
—Decidle a Lars Ulrich de mi parte que es un capullo —dijo Bea.
—Le diré que eres su mayor fan —bromeó Iker mientras se saludaban.
—Ya era hora de que te saliera bien algo. —Bea puso la mano en el hombro de Martín—. Me alegro un montón
Le dio un abrazo más breve pero igual de cariñoso que el anterior. Esta vez Martín estaba sobre aviso y pudo salvar el contenido de su copa.
—Oye, me salgo a fumar que estas están fuera. —Bea señaló la salida—. Luego me contáis
De camino a la puerta Bea saludó a otro chico dándole una palmada en el brazo y poniéndose de puntillas para darle un par de besos amistosos. Los dos llevaban la misma camiseta con el texto "No me mires las tetas" y lo parecían estar comentando entre risas. Los dos tenían también pantalones ajustados, un brazo tatuado y el pelo castaño recogido en un descuidado moño. Se diferenciaban en que Bea no llevaba barba y el chico le sacaba una cabeza.
—Be conduce —informó Martín.
—¿Estás loco? —dijo Iker—. No la líes, que ya sabes lo que pasa luego.
Había sufrido demasiadas veces los encontronazos entre Bea y Hugo. Los malos gestos, las indirectas y las discusiones. Tenían formas muy distintas de entender la vida, no se soportaban y ninguno de los dos quería disimularlo o dejarlo estar, así que convertían cualquier fiesta en una batalla campal. Hacía meses que Iker se había cansado de aguantar sus dramas
—¿Tú no la echas de menos? Antes se venía siempre, y desde que volvió Hugo no aparece.
—Claro que la echo de menos, pero es ella la que ha dejado de venirse —puntualizó Iker—. No es buena idea, si ya me pone tenso que estén los dos en un mismo local imagina en una furgo.
—¿Pero qué van a hacer? —dijo Martín— ¿Matarse? Es la oportunidad perfecta para que se tranquilicen las cosas. —Ladeó la cabeza—. No van a estar de repente de acuerdo... en nada... nunca. Pero los dos son adultos y pueden aguantarse un par de días.
—Si Hugo va, Be no viene ni de coña —dijo Iker.
—Son Metallica, tío.
—Y si va... va a ser un infierno de viaje.
Martín siguió dándole vueltas a la idea. Por un lado, juntar a Hugo y a Bea siempre acababa en desastre. Por otro lado, a los dos les encantaba Metallica, eran dos de sus mejores amigos y a le apetecía compartir el concierto con ambos. Además, uno tenía un vehículo y la otra podía conducirlo, todo encajaba. Solo tenía que lograr que no se mataran el uno al otro.
Continuara..');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 7, 'Capitulo 2', 'C2 —Joder, esto está petado —protestó Martín al entrar en El Ariel.
En efecto, había tanta gente en el oscuro bar que a pesar de sus pequeñas dimensiones llegar al fondo, donde estaban los baños, podía ser una tarea complicada. Era lo habitual en El Ariel. Si ibas por la calle con ganas de orinar El Ariel no era una buena opción.
Los fines de semana el bar solía estar a rebosar de gente. De almas con ganas de comerse el mundo, que solo podían permitirse un par de copas. Hambrientos de historias de amor que caducaban al amanecer, de exaltadas declaraciones de amistad, de esa euforia que duraba un estribillo; hambrientos también de conflicto, de drama, de cualquier cosa que les hiciera sentir vivos. La música acallaba sus problemas, sus inhibiciones se ahogaban en alcohol y la oscuridad se tragaba sus complejos. Una oscuridad que muchos aprovechaban para perderse en otros labios y cometer deliciosos errores.
Las paredes tenían tantas capas de pintura que te podías rascar la espalda frotándote con las irregularidades y estaban vestidas con carteles de los grupos favoritos de los dueños, entre ellos Lamb of God, The Alan Parsons Project, The Mars Volta o Gojira. Resultaba irónico que, aunque sonaran grupo similares, los de los carteles rara vez se pincharan en El Ariel. Había pegatinas de todo tipo por las paredes, la barra y los baños. Del techo colgaba una enorme tela que rezaba "Ariel", resto de alguna campaña de publicidad del famoso detergente. En realidad, el bar se llamaba Alameda, pero todo el mundo se refería a él como El Ariel, por aquel antiguo trapo. Era un tugurio donde nadie miraba al suelo por temor a lo que podían encontrar ahí abajo. Olía a aire acondicionado sucio, tabaco y sudor. Sonaba Machine Head.
—Qué va, está bien. —Iker se quitó la sudadera.  
—Acabamos de entrar y ya me estoy asando —dijo Martín saludando hacia el fondo del garito.
—Que no, está perfecto —dijo Iker.
—Es todo ese pelo —dijo Martín, señalando la fosca melena y la descuidada barba negra de Iker—, te protege de las inclemencias meteorológicas.
—Deberías probarlo —dijo Iker—, y quitarte ese peinado de jugador del Atleti.
—Se llama Pompadour y a Paula le gusta.
Iker le miró con preocupación. Le había visto quitarse los piercings, deshacerse de sus camisetas de grupos hardcore y vender su guitarra en internet, pero seguía sin acostumbrarse a verle mutar por aquella chica
—Lo que tú digas. Vamos a por una copa. Hay que celebrar, tío. —Le dio una palmada en la espalda.
A Martín le habían tocado en un sorteo seis entradas para un concierto de Metallica en Bilbao. Estaba en paro así que solo habría podido permitirse comprar una si hubiese dejado de comer durante medio mes. Lo sabía porque había hecho cuentas y se lo había planteado. Le gustaba comer, pero Metallica le gustaba aún más. Haber ganado ese sorteo no solo le permitiría cumplir el sueño de ver a uno de sus grupos favoritos, sino que podría llevarse a su pareja y sus amigos con él. Ese era el verdadero lujo y quería celebrarlo por todo lo alto
Fueron a la barra donde Sami se afanaba en servir copas. Les saludó con un gesto de la cabeza, pero tuvieron que esperar a que acabara de servir al resto de clientes para que les atendiera.
—¿Qué os pongo? —les preguntó Sami mientras llenaba de hielos tres vasos a la vez.
—Roncola —dijeron Martín e Iker a la vez.
—Un vodka con naranja, Sami —pidió una voz a sus espaldas.
—A Hugo no le sirvas —Martín señaló al chico que acababa de hablar—, que ha llegado tarde.
—No me habéis esperado, cabrones —les reprochó Hugo.
—Te hemos estado esperando quince minutos en el metro —gruñó Iker.
—He llegado a y dieciséis y ya no estabais. —Hugo alargó la mano para coger la copa que Sami acababa de dejar en la barra para él—. Eh, Sami ¿te has enterado de que nos vamos a ver a Metallica?
—¿No estaban agotadas las entradas? —preguntó Sami mientras les cobraba.
—Martín ha ganado un concurso en Twitter —dijo Hugo— y le han dado seis.
Martín le dio un codazo disimulado.
—Enhorabuena, Mart —Sami le guiñó un ojo—. Oye, hay que celebrar. Venga, que os invito. ¿De qué queréis el chupito?
Tras tomarse el chupito se fueron los tres a su esquina, cerca de la máquina de tabaco.
—Nos ha invitado para que la invitemos a ella —advirtió Iker.
Martín se dirigió a Hugo
—No cuentes cuántas entradas son, tío. Que la peña se acopla.
—¿No os molaría que se viniera Sami?
Martín e Iker se miraron. Sami era una diosa tatuada, con piercings, rastas rosas y un cuerpo de infarto. Además, era simpática y se manejaba bien con los pesados. Rezumaba tal seguridad que no parecía diez sino cien años mayor que ellos. Estaba demasiado bien y eso les intimidaba.
—¿Estáis saliendo o qué? —Martín trató de indagar
—¿Quienes? —preguntó Hugo.
—Sami y tú.
—¿Que dices? —Hugo se rio—. Solo nos liamos en Halloween.
—Y en el cumpleaños de Nuria —puntualizó Iker.
—Y en el cumpleaños de Nuria —dijo Hugo —pero que no os montéis pelis, yo paso de salir con nadie. Al principio muy bien pero luego son todas unas locas. Por cierto, ¿se viene tu piba?
—Sí. —Martín respondió algo contrariado. No estaba seguro de por qué, pero eso le había ofendido.
—¿Conduce? —preguntó Hugo.
—No. ¿Por?
—Joder, pues sigo sin puntos en el carnet —dijo Hugo— y paso de movidas. Además, a mi furgo siempre la paran.
La pintura desgastada, los arañazos y las abolladuras en la carrocería del vehículo llamaban a menudo la atención de la policía
Martín e Iker se miraron preocupados. Ninguna de las personas a las que Martín había invitado al concierto podía conducir, y este se celebraba al día siguiente así que tenían poco tiempo encontrar a un conductor. Cualquier otro medio de transporte era demasiado caro.
—Ahora vengo. —Hugo se dirigió al fondo del garito, donde una chica rubia le estaba saludando
A diferencia de Martín, Hugo no había cambiado por una chica, lo había hecho por todas. Años atrás reemplazó las camisetas de grupos por prendas lisas lo suficientemente oscuras para no desentonar en un bar como aquel y lo suficientemente caras para ir después a una discoteca y ligarse a cualquier chica, fuesen cuales fuesen sus gustos musicales. Cambió los porros por batidos de proteínas y las partidas al Call of Duty por horas en el gimnasio. En las entrevistas de trabajo afirmaba que le gustaba cocinar y el senderismo, pero pasear por la calle buscando un cajero no es senderismo y preparar café no se considera cocinar. Se salió con la suya, era el único en su grupo de amigos con un trabajo que no estaba mal pagado, algo complicado en Madrid
—El que pasa de pibas —dijo Martín haciéndole burla.
—Oye, ¿qué vamos a hacer con lo del coche? —preguntó Iker.
—Se lo decimos al Pintxo —sugirió Martín.
El Pintxo era uno de sus pocos amigos que conducía y además podía estar interesado en ir a un concierto de Metallica. El tráfico de Madrid, la dificultad para aparcar, la comodidad del transporte público y lo caro que resultaba mantener un coche hacían que la mayoría de sus amigos aún no condujera
—Se va con los de su grupo.
Una chica se acercó por detrás de ellos y les abrazó con todo el cuerpo, con ímpetu, colgándose de sus hombros y dejando caer su peso sobre ellos. Aunque era pequeña, Martín estuvo a punto de tirar la copa por lo repentino de aquel gesto.
—¡Hey! Me ha contado Sami que os vais a Metallica —dijo la chica—. Enhorabuena, Martín. Qué puta coña tenéis, qué envidia.
—Gracias, Be. —Martín la saludó dándole dos besos
—Decidle a Lars Ulrich de mi parte que es un capullo —dijo Bea.
—Le diré que eres su mayor fan —bromeó Iker mientras se saludaban.
—Ya era hora de que te saliera bien algo. —Bea puso la mano en el hombro de Martín—. Me alegro un montón
Le dio un abrazo más breve pero igual de cariñoso que el anterior. Esta vez Martín estaba sobre aviso y pudo salvar el contenido de su copa.
—Oye, me salgo a fumar que estas están fuera. —Bea señaló la salida—. Luego me contáis
De camino a la puerta Bea saludó a otro chico dándole una palmada en el brazo y poniéndose de puntillas para darle un par de besos amistosos. Los dos llevaban la misma camiseta con el texto "No me mires las tetas" y lo parecían estar comentando entre risas. Los dos tenían también pantalones ajustados, un brazo tatuado y el pelo castaño recogido en un descuidado moño. Se diferenciaban en que Bea no llevaba barba y el chico le sacaba una cabeza.
—Be conduce —informó Martín.
—¿Estás loco? —dijo Iker—. No la líes, que ya sabes lo que pasa luego.
Había sufrido demasiadas veces los encontronazos entre Bea y Hugo. Los malos gestos, las indirectas y las discusiones. Tenían formas muy distintas de entender la vida, no se soportaban y ninguno de los dos quería disimularlo o dejarlo estar, así que convertían cualquier fiesta en una batalla campal. Hacía meses que Iker se había cansado de aguantar sus dramas
—¿Tú no la echas de menos? Antes se venía siempre, y desde que volvió Hugo no aparece.
—Claro que la echo de menos, pero es ella la que ha dejado de venirse —puntualizó Iker—. No es buena idea, si ya me pone tenso que estén los dos en un mismo local imagina en una furgo.
—¿Pero qué van a hacer? —dijo Martín— ¿Matarse? Es la oportunidad perfecta para que se tranquilicen las cosas. —Ladeó la cabeza—. No van a estar de repente de acuerdo... en nada... nunca. Pero los dos son adultos y pueden aguantarse un par de días.
—Si Hugo va, Be no viene ni de coña —dijo Iker.
—Son Metallica, tío.
—Y si va... va a ser un infierno de viaje.
Martín siguió dándole vueltas a la idea. Por un lado, juntar a Hugo y a Bea siempre acababa en desastre. Por otro lado, a los dos les encantaba Metallica, eran dos de sus mejores amigos y a le apetecía compartir el concierto con ambos. Además, uno tenía un vehículo y la otra podía conducirlo, todo encajaba. Solo tenía que lograr que no se mataran el uno al otro.
Continuara..');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 7, 'Capitulo 3', 'C3 —Joder, esto está petado —protestó Martín al entrar en El Ariel.
En efecto, había tanta gente en el oscuro bar que a pesar de sus pequeñas dimensiones llegar al fondo, donde estaban los baños, podía ser una tarea complicada. Era lo habitual en El Ariel. Si ibas por la calle con ganas de orinar El Ariel no era una buena opción.
Los fines de semana el bar solía estar a rebosar de gente. De almas con ganas de comerse el mundo, que solo podían permitirse un par de copas. Hambrientos de historias de amor que caducaban al amanecer, de exaltadas declaraciones de amistad, de esa euforia que duraba un estribillo; hambrientos también de conflicto, de drama, de cualquier cosa que les hiciera sentir vivos. La música acallaba sus problemas, sus inhibiciones se ahogaban en alcohol y la oscuridad se tragaba sus complejos. Una oscuridad que muchos aprovechaban para perderse en otros labios y cometer deliciosos errores.
Las paredes tenían tantas capas de pintura que te podías rascar la espalda frotándote con las irregularidades y estaban vestidas con carteles de los grupos favoritos de los dueños, entre ellos Lamb of God, The Alan Parsons Project, The Mars Volta o Gojira. Resultaba irónico que, aunque sonaran grupo similares, los de los carteles rara vez se pincharan en El Ariel. Había pegatinas de todo tipo por las paredes, la barra y los baños. Del techo colgaba una enorme tela que rezaba "Ariel", resto de alguna campaña de publicidad del famoso detergente. En realidad, el bar se llamaba Alameda, pero todo el mundo se refería a él como El Ariel, por aquel antiguo trapo. Era un tugurio donde nadie miraba al suelo por temor a lo que podían encontrar ahí abajo. Olía a aire acondicionado sucio, tabaco y sudor. Sonaba Machine Head.
—Qué va, está bien. —Iker se quitó la sudadera.  
—Acabamos de entrar y ya me estoy asando —dijo Martín saludando hacia el fondo del garito.
—Que no, está perfecto —dijo Iker.
—Es todo ese pelo —dijo Martín, señalando la fosca melena y la descuidada barba negra de Iker—, te protege de las inclemencias meteorológicas.
—Deberías probarlo —dijo Iker—, y quitarte ese peinado de jugador del Atleti.
—Se llama Pompadour y a Paula le gusta.
Iker le miró con preocupación. Le había visto quitarse los piercings, deshacerse de sus camisetas de grupos hardcore y vender su guitarra en internet, pero seguía sin acostumbrarse a verle mutar por aquella chica
—Lo que tú digas. Vamos a por una copa. Hay que celebrar, tío. —Le dio una palmada en la espalda.
A Martín le habían tocado en un sorteo seis entradas para un concierto de Metallica en Bilbao. Estaba en paro así que solo habría podido permitirse comprar una si hubiese dejado de comer durante medio mes. Lo sabía porque había hecho cuentas y se lo había planteado. Le gustaba comer, pero Metallica le gustaba aún más. Haber ganado ese sorteo no solo le permitiría cumplir el sueño de ver a uno de sus grupos favoritos, sino que podría llevarse a su pareja y sus amigos con él. Ese era el verdadero lujo y quería celebrarlo por todo lo alto
Fueron a la barra donde Sami se afanaba en servir copas. Les saludó con un gesto de la cabeza, pero tuvieron que esperar a que acabara de servir al resto de clientes para que les atendiera.
—¿Qué os pongo? —les preguntó Sami mientras llenaba de hielos tres vasos a la vez.
—Roncola —dijeron Martín e Iker a la vez.
—Un vodka con naranja, Sami —pidió una voz a sus espaldas.
—A Hugo no le sirvas —Martín señaló al chico que acababa de hablar—, que ha llegado tarde.
—No me habéis esperado, cabrones —les reprochó Hugo.
—Te hemos estado esperando quince minutos en el metro —gruñó Iker.
—He llegado a y dieciséis y ya no estabais. —Hugo alargó la mano para coger la copa que Sami acababa de dejar en la barra para él—. Eh, Sami ¿te has enterado de que nos vamos a ver a Metallica?
—¿No estaban agotadas las entradas? —preguntó Sami mientras les cobraba.
—Martín ha ganado un concurso en Twitter —dijo Hugo— y le han dado seis.
Martín le dio un codazo disimulado.
—Enhorabuena, Mart —Sami le guiñó un ojo—. Oye, hay que celebrar. Venga, que os invito. ¿De qué queréis el chupito?
Tras tomarse el chupito se fueron los tres a su esquina, cerca de la máquina de tabaco.
—Nos ha invitado para que la invitemos a ella —advirtió Iker.
Martín se dirigió a Hugo
—No cuentes cuántas entradas son, tío. Que la peña se acopla.
—¿No os molaría que se viniera Sami?
Martín e Iker se miraron. Sami era una diosa tatuada, con piercings, rastas rosas y un cuerpo de infarto. Además, era simpática y se manejaba bien con los pesados. Rezumaba tal seguridad que no parecía diez sino cien años mayor que ellos. Estaba demasiado bien y eso les intimidaba.
—¿Estáis saliendo o qué? —Martín trató de indagar
—¿Quienes? —preguntó Hugo.
—Sami y tú.
—¿Que dices? —Hugo se rio—. Solo nos liamos en Halloween.
—Y en el cumpleaños de Nuria —puntualizó Iker.
—Y en el cumpleaños de Nuria —dijo Hugo —pero que no os montéis pelis, yo paso de salir con nadie. Al principio muy bien pero luego son todas unas locas. Por cierto, ¿se viene tu piba?
—Sí. —Martín respondió algo contrariado. No estaba seguro de por qué, pero eso le había ofendido.
—¿Conduce? —preguntó Hugo.
—No. ¿Por?
—Joder, pues sigo sin puntos en el carnet —dijo Hugo— y paso de movidas. Además, a mi furgo siempre la paran.
La pintura desgastada, los arañazos y las abolladuras en la carrocería del vehículo llamaban a menudo la atención de la policía
Martín e Iker se miraron preocupados. Ninguna de las personas a las que Martín había invitado al concierto podía conducir, y este se celebraba al día siguiente así que tenían poco tiempo encontrar a un conductor. Cualquier otro medio de transporte era demasiado caro.
—Ahora vengo. —Hugo se dirigió al fondo del garito, donde una chica rubia le estaba saludando
A diferencia de Martín, Hugo no había cambiado por una chica, lo había hecho por todas. Años atrás reemplazó las camisetas de grupos por prendas lisas lo suficientemente oscuras para no desentonar en un bar como aquel y lo suficientemente caras para ir después a una discoteca y ligarse a cualquier chica, fuesen cuales fuesen sus gustos musicales. Cambió los porros por batidos de proteínas y las partidas al Call of Duty por horas en el gimnasio. En las entrevistas de trabajo afirmaba que le gustaba cocinar y el senderismo, pero pasear por la calle buscando un cajero no es senderismo y preparar café no se considera cocinar. Se salió con la suya, era el único en su grupo de amigos con un trabajo que no estaba mal pagado, algo complicado en Madrid
—El que pasa de pibas —dijo Martín haciéndole burla.
—Oye, ¿qué vamos a hacer con lo del coche? —preguntó Iker.
—Se lo decimos al Pintxo —sugirió Martín.
El Pintxo era uno de sus pocos amigos que conducía y además podía estar interesado en ir a un concierto de Metallica. El tráfico de Madrid, la dificultad para aparcar, la comodidad del transporte público y lo caro que resultaba mantener un coche hacían que la mayoría de sus amigos aún no condujera
—Se va con los de su grupo.
Una chica se acercó por detrás de ellos y les abrazó con todo el cuerpo, con ímpetu, colgándose de sus hombros y dejando caer su peso sobre ellos. Aunque era pequeña, Martín estuvo a punto de tirar la copa por lo repentino de aquel gesto.
—¡Hey! Me ha contado Sami que os vais a Metallica —dijo la chica—. Enhorabuena, Martín. Qué puta coña tenéis, qué envidia.
—Gracias, Be. —Martín la saludó dándole dos besos
—Decidle a Lars Ulrich de mi parte que es un capullo —dijo Bea.
—Le diré que eres su mayor fan —bromeó Iker mientras se saludaban.
—Ya era hora de que te saliera bien algo. —Bea puso la mano en el hombro de Martín—. Me alegro un montón
Le dio un abrazo más breve pero igual de cariñoso que el anterior. Esta vez Martín estaba sobre aviso y pudo salvar el contenido de su copa.
—Oye, me salgo a fumar que estas están fuera. —Bea señaló la salida—. Luego me contáis
De camino a la puerta Bea saludó a otro chico dándole una palmada en el brazo y poniéndose de puntillas para darle un par de besos amistosos. Los dos llevaban la misma camiseta con el texto "No me mires las tetas" y lo parecían estar comentando entre risas. Los dos tenían también pantalones ajustados, un brazo tatuado y el pelo castaño recogido en un descuidado moño. Se diferenciaban en que Bea no llevaba barba y el chico le sacaba una cabeza.
—Be conduce —informó Martín.
—¿Estás loco? —dijo Iker—. No la líes, que ya sabes lo que pasa luego.
Había sufrido demasiadas veces los encontronazos entre Bea y Hugo. Los malos gestos, las indirectas y las discusiones. Tenían formas muy distintas de entender la vida, no se soportaban y ninguno de los dos quería disimularlo o dejarlo estar, así que convertían cualquier fiesta en una batalla campal. Hacía meses que Iker se había cansado de aguantar sus dramas
—¿Tú no la echas de menos? Antes se venía siempre, y desde que volvió Hugo no aparece.
—Claro que la echo de menos, pero es ella la que ha dejado de venirse —puntualizó Iker—. No es buena idea, si ya me pone tenso que estén los dos en un mismo local imagina en una furgo.
—¿Pero qué van a hacer? —dijo Martín— ¿Matarse? Es la oportunidad perfecta para que se tranquilicen las cosas. —Ladeó la cabeza—. No van a estar de repente de acuerdo... en nada... nunca. Pero los dos son adultos y pueden aguantarse un par de días.
—Si Hugo va, Be no viene ni de coña —dijo Iker.
—Son Metallica, tío.
—Y si va... va a ser un infierno de viaje.
Martín siguió dándole vueltas a la idea. Por un lado, juntar a Hugo y a Bea siempre acababa en desastre. Por otro lado, a los dos les encantaba Metallica, eran dos de sus mejores amigos y a le apetecía compartir el concierto con ambos. Además, uno tenía un vehículo y la otra podía conducirlo, todo encajaba. Solo tenía que lograr que no se mataran el uno al otro.
Continuara..');

-- LIBRO 8
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 8, 'Capitulo 1', 'C1 Me sentía completamente como una mierda. Me dolían todos los músculos del cuerpo,hasta algunos que no creía llegar a poder sentir dolor.
Llevaba doce horas limpiando habitaciones de moteles. Menos mal que hoy sería mi último día de trabajo.
Ya estaba cansada de estar limpiando. Y no eran habitaciones normales, sino de un motel. En todo lo que llevaba trabajando, me había encontrado todo tipo de guarrerías que prefiero guardarme para mí misma en algún rincón apartado de mi cerebro.
Lo bueno de salir del trabajo por la noche era que Rose ya estaría durmiendo.
Y sí, con mis veinticinco era madre de una niña preciosa.
Mi pequeña Rose. Tenía tres años. Y se parecía...a su padre. Su pelo era rubio y rizado,aunque gracias a dios, sus ojos eran igual que los míos—verdes—.
Llevaba tres años siendo una madre soltera. Y me las apañé para salir adelante. Cuando tuve a Rose empecé a trabajar en todo tipo de trabajos. De cajera,de dependienta,cuidadora de niños....todo para que mi pequeña tuviera su respectiva cuna, pañales,ropa.
Mis padres adoptivos. Merry y Rob. Fueron unas de las personas que me ayudaron en el proceso. Incluso quisieron darme una cantidad generosa de dinero pero me negué. Nunca abusaría de sus confianzas.
Finalmente, me convencieron de que viviese con ellos hasta que tuviera el dinero necesario para comprar una casa, así que accedí.
Tres malditos años trabajando habían hecho sus frutos. Dentro de dos días mi hija y yo nos mudaremos a San Francisco.
Encontré un casa en venta que se adaptaba a nuestras necesidades. Estaba cerca del colegio y sobre todo, cerca de mi nuevo trabajo.
Hace un par de semanas me dije a mi misma que si dentro de un par de días no encontraba algún trabajo en San Francisco, no compraría la casa.
Y la oferta llegó días después. Un taller para coches. No un taller común. Era uno de los locales más grandes y famosos donde la mayoría de coches eran de lujo.
Dios, estaba entusiasmada. Por todo, mi nueva casa, nuevo trabajo. Y sobre todo nueva vida.
Lo único por lo que me sentiría mal era por dejar a mis padres adoptivos. Los amaba y ellos a mí y a mi hija. Les prometí ir a visitarlos cuando tuviera vacaciones y eso haría.
No tardé en llegar a la casa situada en un barrio común y tranquilo. Casi toda mi adolescencia me la pasé en esta casa. Sonreí recordando los buenos momentos mientras bajaba de mi Volvo XC40 blanco. Trabajé duro para poder comprarlo y no me arrepentía, esta máquina de cuatro ruedas era parte de mi familia.
Agarré las bolsas de los asientos traseros y me encaminé hacia el porche. La luz del salón estaba encendida por lo que supuse que Merry o Rob estaban despiertos.
En efecto, al entrar. Rob se encontraba sentado en el sofá viendo lo que parecía un partido de fútbol americano.
—hey Rob-me desplomé a su lado
—Amelia-saludó sin apartar la vista del partido
—¿quién va ganando?-empecé a sacarme las zapatillas que usaba en el trabajo
—Green Bay Packers-murmuró—Merry te ha dejado la cena en el horno,cámbiate antes-dejó de mirar por unos segundos la televisión—apestas a lejía
—oh gracias-rodé los ojos divertida
—de nada, anda ve-seguía mirando la televisión
Negué con la cabeza mientras me dirigía a la cocina. Rob era un hombre fantástico. De él fue quién aprendí todo lo que sabía en esta vida. Él y su esposa me ayudaron en muchos aspectos. Y estaría agradecida de por vida. Les debía demasiado.
Al abrir el horno, un olor a patatas y carne inundó mis fosas nasales. Dios mío me moría de hambre.
Hice caso a Rob ya que el olor de lejía me había llegado también. Al subir las escaleras,me encaminé hacia el cuarto que había sido mío desde hace años.
No pude no soltar una pequeña sonrisa al ver a mi florecilla dormida con los brazos y las piernas extendidas. Su sueño solía ser pesado, pero eso no le impedía darte patadas si te tumbabas a su lado.
Lo sabía de primera mano. Esta niña era un peligro. No me sorprendería que de mayor llegase a ser una gran futbolista.
Sonreí débilmente. Me dolía separarme de Merry y Rob. Pero ya era hora de crear una nueva vida para mí y para mi hija.
Le besé la frente y me dispuse a cambiar mi traje de limpieza por un pantalón ancho y una camiseta.
Necesitaba una ducha pero era demasiado tarde, además de que estaba muy cansada y hambrienta.
No tardé en bajar las escaleras e ir a por aquel plato de patatas y carne.
Merry apareció en la cocina cuando estaba casi por terminar el plato.
—querida, no te escuché llegar-me sonrió
—creí que estabas dormida-le sonreí a aquella hermosa mujer
—y lo estaba, pero vine a por el testarudo de tu padre,dios, vive del fútbol
—y de los coches-añadí
—así es-nos reímos—¿te ha gustado la cena?
—me encantó-aseguré—Rose y yo extrañaremos tu comida
Aún no sabía cómo sobreviviríamos sin Merry. Se podría decir que sólo sabía hacer huevos y sopa.
—te llamaré para enseñarte algunas recetas-bebió del vaso de agua que se había llenado hace unos segundos
—gracias Merry-agradecí—¿Dios mío, estás llorando?
La mujer que consideraba mi madre me miró con aquellos ojos vidriosos.
—pues claro que voy a llorar, ya no escucharé a Rose gritar por toda la casa .Ni te veré a ti,mi niña.
—Mamá-pocas veces la llamaba así porque aún me dolía llamar a alguien por aquella palabra, pero supuse que en esta ocasión era necesario llamarla por aquella palabra—ya hablamos de esto, podéis venir a visitarnos cuando queráis y lo mismo haremos nosotros en vacaciones-me levanté del taburete para envolverla con mis brazos.
—prométeme que llamarás aunque sea dos veces a la semana
—lo prometo-besé su cabeza
Lo haría aunque no me lo pidiese. Eran mi familia y los amaba
*************************************************
Ya habían pasado tres días desde que nos mudamos a San Francisco. Los dos días antes de ponernos en marcha, me la pasé en casa de Merry y Rob.
Merry volvió a llorar después de abrazar a mi hija. Rob, era un viejo testarudo pero sus ojos también se volvieron vidriosos. Aunque su excusa no fue creíble:
"me entró algo en el ojo" .
Después de despedirnos nos pusimos en marcha. Y luego de cinco horas de Santa Bárbara hasta San Francisco, logramos llegar a nuestro destino.
Ya había terminado todos los trámites con el antiguo dueño de la casa. Me dio las llaves hace un par de semanas. Después de eso, compré varios muebles y contraté a un camión para que los llevase.
La casa estaba situada en un barrio lleno de casas casi iguales. La nuestra, era de color blanco y de dos pisos. Era grande, además tenía un jardín delantero y trasero.
El antiguo dueño me había asegurado que había sido reformada hace menos de un año. Y se notaba, la casa olía a pintura y los pocos muebles que había aún seguían nuevos y sin estrenar.
Los dos días que llevamos, habíamos estado desmontando y limpiando. O mejor dicho yo. Rose se dedicó a correr por la casa hasta que estuvo lo demasiado cansada para quedarse dormida en algún rincón.
La noche anterior. Llegué a encontrarla dormida con un montón de peluches alrededor. Si no llegase a ser por su rubio cabello y su vestido rosa,la habría confundido con algún peluche.
Mi pequeña empezaría mañana el colegio y yo el trabajo. Estaba entusiasmada y algo aterrada. ¿Y si no les gustaba como trabajaba?
Eso era imposible, aprendí del mejor.
Rob me enseñó todo lo que sabía de coches.
Está orgulloso de mí-me recordé
');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 8, 'Capitulo 2', 'C2 Me sentía completamente como una mierda. Me dolían todos los músculos del cuerpo,hasta algunos que no creía llegar a poder sentir dolor.
Llevaba doce horas limpiando habitaciones de moteles. Menos mal que hoy sería mi último día de trabajo.
Ya estaba cansada de estar limpiando. Y no eran habitaciones normales, sino de un motel. En todo lo que llevaba trabajando, me había encontrado todo tipo de guarrerías que prefiero guardarme para mí misma en algún rincón apartado de mi cerebro.
Lo bueno de salir del trabajo por la noche era que Rose ya estaría durmiendo.
Y sí, con mis veinticinco era madre de una niña preciosa.
Mi pequeña Rose. Tenía tres años. Y se parecía...a su padre. Su pelo era rubio y rizado,aunque gracias a dios, sus ojos eran igual que los míos—verdes—.
Llevaba tres años siendo una madre soltera. Y me las apañé para salir adelante. Cuando tuve a Rose empecé a trabajar en todo tipo de trabajos. De cajera,de dependienta,cuidadora de niños....todo para que mi pequeña tuviera su respectiva cuna, pañales,ropa.
Mis padres adoptivos. Merry y Rob. Fueron unas de las personas que me ayudaron en el proceso. Incluso quisieron darme una cantidad generosa de dinero pero me negué. Nunca abusaría de sus confianzas.
Finalmente, me convencieron de que viviese con ellos hasta que tuviera el dinero necesario para comprar una casa, así que accedí.
Tres malditos años trabajando habían hecho sus frutos. Dentro de dos días mi hija y yo nos mudaremos a San Francisco.
Encontré un casa en venta que se adaptaba a nuestras necesidades. Estaba cerca del colegio y sobre todo, cerca de mi nuevo trabajo.
Hace un par de semanas me dije a mi misma que si dentro de un par de días no encontraba algún trabajo en San Francisco, no compraría la casa.
Y la oferta llegó días después. Un taller para coches. No un taller común. Era uno de los locales más grandes y famosos donde la mayoría de coches eran de lujo.
Dios, estaba entusiasmada. Por todo, mi nueva casa, nuevo trabajo. Y sobre todo nueva vida.
Lo único por lo que me sentiría mal era por dejar a mis padres adoptivos. Los amaba y ellos a mí y a mi hija. Les prometí ir a visitarlos cuando tuviera vacaciones y eso haría.
No tardé en llegar a la casa situada en un barrio común y tranquilo. Casi toda mi adolescencia me la pasé en esta casa. Sonreí recordando los buenos momentos mientras bajaba de mi Volvo XC40 blanco. Trabajé duro para poder comprarlo y no me arrepentía, esta máquina de cuatro ruedas era parte de mi familia.
Agarré las bolsas de los asientos traseros y me encaminé hacia el porche. La luz del salón estaba encendida por lo que supuse que Merry o Rob estaban despiertos.
En efecto, al entrar. Rob se encontraba sentado en el sofá viendo lo que parecía un partido de fútbol americano.
—hey Rob-me desplomé a su lado
—Amelia-saludó sin apartar la vista del partido
—¿quién va ganando?-empecé a sacarme las zapatillas que usaba en el trabajo
—Green Bay Packers-murmuró—Merry te ha dejado la cena en el horno,cámbiate antes-dejó de mirar por unos segundos la televisión—apestas a lejía
—oh gracias-rodé los ojos divertida
—de nada, anda ve-seguía mirando la televisión
Negué con la cabeza mientras me dirigía a la cocina. Rob era un hombre fantástico. De él fue quién aprendí todo lo que sabía en esta vida. Él y su esposa me ayudaron en muchos aspectos. Y estaría agradecida de por vida. Les debía demasiado.
Al abrir el horno, un olor a patatas y carne inundó mis fosas nasales. Dios mío me moría de hambre.
Hice caso a Rob ya que el olor de lejía me había llegado también. Al subir las escaleras,me encaminé hacia el cuarto que había sido mío desde hace años.
No pude no soltar una pequeña sonrisa al ver a mi florecilla dormida con los brazos y las piernas extendidas. Su sueño solía ser pesado, pero eso no le impedía darte patadas si te tumbabas a su lado.
Lo sabía de primera mano. Esta niña era un peligro. No me sorprendería que de mayor llegase a ser una gran futbolista.
Sonreí débilmente. Me dolía separarme de Merry y Rob. Pero ya era hora de crear una nueva vida para mí y para mi hija.
Le besé la frente y me dispuse a cambiar mi traje de limpieza por un pantalón ancho y una camiseta.
Necesitaba una ducha pero era demasiado tarde, además de que estaba muy cansada y hambrienta.
No tardé en bajar las escaleras e ir a por aquel plato de patatas y carne.
Merry apareció en la cocina cuando estaba casi por terminar el plato.
—querida, no te escuché llegar-me sonrió
—creí que estabas dormida-le sonreí a aquella hermosa mujer
—y lo estaba, pero vine a por el testarudo de tu padre,dios, vive del fútbol
—y de los coches-añadí
—así es-nos reímos—¿te ha gustado la cena?
—me encantó-aseguré—Rose y yo extrañaremos tu comida
Aún no sabía cómo sobreviviríamos sin Merry. Se podría decir que sólo sabía hacer huevos y sopa.
—te llamaré para enseñarte algunas recetas-bebió del vaso de agua que se había llenado hace unos segundos
—gracias Merry-agradecí—¿Dios mío, estás llorando?
La mujer que consideraba mi madre me miró con aquellos ojos vidriosos.
—pues claro que voy a llorar, ya no escucharé a Rose gritar por toda la casa .Ni te veré a ti,mi niña.
—Mamá-pocas veces la llamaba así porque aún me dolía llamar a alguien por aquella palabra, pero supuse que en esta ocasión era necesario llamarla por aquella palabra—ya hablamos de esto, podéis venir a visitarnos cuando queráis y lo mismo haremos nosotros en vacaciones-me levanté del taburete para envolverla con mis brazos.
—prométeme que llamarás aunque sea dos veces a la semana
—lo prometo-besé su cabeza
Lo haría aunque no me lo pidiese. Eran mi familia y los amaba
*************************************************
Ya habían pasado tres días desde que nos mudamos a San Francisco. Los dos días antes de ponernos en marcha, me la pasé en casa de Merry y Rob.
Merry volvió a llorar después de abrazar a mi hija. Rob, era un viejo testarudo pero sus ojos también se volvieron vidriosos. Aunque su excusa no fue creíble:
"me entró algo en el ojo" .
Después de despedirnos nos pusimos en marcha. Y luego de cinco horas de Santa Bárbara hasta San Francisco, logramos llegar a nuestro destino.
Ya había terminado todos los trámites con el antiguo dueño de la casa. Me dio las llaves hace un par de semanas. Después de eso, compré varios muebles y contraté a un camión para que los llevase.
La casa estaba situada en un barrio lleno de casas casi iguales. La nuestra, era de color blanco y de dos pisos. Era grande, además tenía un jardín delantero y trasero.
El antiguo dueño me había asegurado que había sido reformada hace menos de un año. Y se notaba, la casa olía a pintura y los pocos muebles que había aún seguían nuevos y sin estrenar.
Los dos días que llevamos, habíamos estado desmontando y limpiando. O mejor dicho yo. Rose se dedicó a correr por la casa hasta que estuvo lo demasiado cansada para quedarse dormida en algún rincón.
La noche anterior. Llegué a encontrarla dormida con un montón de peluches alrededor. Si no llegase a ser por su rubio cabello y su vestido rosa,la habría confundido con algún peluche.
Mi pequeña empezaría mañana el colegio y yo el trabajo. Estaba entusiasmada y algo aterrada. ¿Y si no les gustaba como trabajaba?
Eso era imposible, aprendí del mejor.
Rob me enseñó todo lo que sabía de coches.
Está orgulloso de mí-me recordé
');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 8, 'Capitulo 3', 'C3 Me sentía completamente como una mierda. Me dolían todos los músculos del cuerpo,hasta algunos que no creía llegar a poder sentir dolor.
Llevaba doce horas limpiando habitaciones de moteles. Menos mal que hoy sería mi último día de trabajo.
Ya estaba cansada de estar limpiando. Y no eran habitaciones normales, sino de un motel. En todo lo que llevaba trabajando, me había encontrado todo tipo de guarrerías que prefiero guardarme para mí misma en algún rincón apartado de mi cerebro.
Lo bueno de salir del trabajo por la noche era que Rose ya estaría durmiendo.
Y sí, con mis veinticinco era madre de una niña preciosa.
Mi pequeña Rose. Tenía tres años. Y se parecía...a su padre. Su pelo era rubio y rizado,aunque gracias a dios, sus ojos eran igual que los míos—verdes—.
Llevaba tres años siendo una madre soltera. Y me las apañé para salir adelante. Cuando tuve a Rose empecé a trabajar en todo tipo de trabajos. De cajera,de dependienta,cuidadora de niños....todo para que mi pequeña tuviera su respectiva cuna, pañales,ropa.
Mis padres adoptivos. Merry y Rob. Fueron unas de las personas que me ayudaron en el proceso. Incluso quisieron darme una cantidad generosa de dinero pero me negué. Nunca abusaría de sus confianzas.
Finalmente, me convencieron de que viviese con ellos hasta que tuviera el dinero necesario para comprar una casa, así que accedí.
Tres malditos años trabajando habían hecho sus frutos. Dentro de dos días mi hija y yo nos mudaremos a San Francisco.
Encontré un casa en venta que se adaptaba a nuestras necesidades. Estaba cerca del colegio y sobre todo, cerca de mi nuevo trabajo.
Hace un par de semanas me dije a mi misma que si dentro de un par de días no encontraba algún trabajo en San Francisco, no compraría la casa.
Y la oferta llegó días después. Un taller para coches. No un taller común. Era uno de los locales más grandes y famosos donde la mayoría de coches eran de lujo.
Dios, estaba entusiasmada. Por todo, mi nueva casa, nuevo trabajo. Y sobre todo nueva vida.
Lo único por lo que me sentiría mal era por dejar a mis padres adoptivos. Los amaba y ellos a mí y a mi hija. Les prometí ir a visitarlos cuando tuviera vacaciones y eso haría.
No tardé en llegar a la casa situada en un barrio común y tranquilo. Casi toda mi adolescencia me la pasé en esta casa. Sonreí recordando los buenos momentos mientras bajaba de mi Volvo XC40 blanco. Trabajé duro para poder comprarlo y no me arrepentía, esta máquina de cuatro ruedas era parte de mi familia.
Agarré las bolsas de los asientos traseros y me encaminé hacia el porche. La luz del salón estaba encendida por lo que supuse que Merry o Rob estaban despiertos.
En efecto, al entrar. Rob se encontraba sentado en el sofá viendo lo que parecía un partido de fútbol americano.
—hey Rob-me desplomé a su lado
—Amelia-saludó sin apartar la vista del partido
—¿quién va ganando?-empecé a sacarme las zapatillas que usaba en el trabajo
—Green Bay Packers-murmuró—Merry te ha dejado la cena en el horno,cámbiate antes-dejó de mirar por unos segundos la televisión—apestas a lejía
—oh gracias-rodé los ojos divertida
—de nada, anda ve-seguía mirando la televisión
Negué con la cabeza mientras me dirigía a la cocina. Rob era un hombre fantástico. De él fue quién aprendí todo lo que sabía en esta vida. Él y su esposa me ayudaron en muchos aspectos. Y estaría agradecida de por vida. Les debía demasiado.
Al abrir el horno, un olor a patatas y carne inundó mis fosas nasales. Dios mío me moría de hambre.
Hice caso a Rob ya que el olor de lejía me había llegado también. Al subir las escaleras,me encaminé hacia el cuarto que había sido mío desde hace años.
No pude no soltar una pequeña sonrisa al ver a mi florecilla dormida con los brazos y las piernas extendidas. Su sueño solía ser pesado, pero eso no le impedía darte patadas si te tumbabas a su lado.
Lo sabía de primera mano. Esta niña era un peligro. No me sorprendería que de mayor llegase a ser una gran futbolista.
Sonreí débilmente. Me dolía separarme de Merry y Rob. Pero ya era hora de crear una nueva vida para mí y para mi hija.
Le besé la frente y me dispuse a cambiar mi traje de limpieza por un pantalón ancho y una camiseta.
Necesitaba una ducha pero era demasiado tarde, además de que estaba muy cansada y hambrienta.
No tardé en bajar las escaleras e ir a por aquel plato de patatas y carne.
Merry apareció en la cocina cuando estaba casi por terminar el plato.
—querida, no te escuché llegar-me sonrió
—creí que estabas dormida-le sonreí a aquella hermosa mujer
—y lo estaba, pero vine a por el testarudo de tu padre,dios, vive del fútbol
—y de los coches-añadí
—así es-nos reímos—¿te ha gustado la cena?
—me encantó-aseguré—Rose y yo extrañaremos tu comida
Aún no sabía cómo sobreviviríamos sin Merry. Se podría decir que sólo sabía hacer huevos y sopa.
—te llamaré para enseñarte algunas recetas-bebió del vaso de agua que se había llenado hace unos segundos
—gracias Merry-agradecí—¿Dios mío, estás llorando?
La mujer que consideraba mi madre me miró con aquellos ojos vidriosos.
—pues claro que voy a llorar, ya no escucharé a Rose gritar por toda la casa .Ni te veré a ti,mi niña.
—Mamá-pocas veces la llamaba así porque aún me dolía llamar a alguien por aquella palabra, pero supuse que en esta ocasión era necesario llamarla por aquella palabra—ya hablamos de esto, podéis venir a visitarnos cuando queráis y lo mismo haremos nosotros en vacaciones-me levanté del taburete para envolverla con mis brazos.
—prométeme que llamarás aunque sea dos veces a la semana
—lo prometo-besé su cabeza
Lo haría aunque no me lo pidiese. Eran mi familia y los amaba
*************************************************
Ya habían pasado tres días desde que nos mudamos a San Francisco. Los dos días antes de ponernos en marcha, me la pasé en casa de Merry y Rob.
Merry volvió a llorar después de abrazar a mi hija. Rob, era un viejo testarudo pero sus ojos también se volvieron vidriosos. Aunque su excusa no fue creíble:
"me entró algo en el ojo" .
Después de despedirnos nos pusimos en marcha. Y luego de cinco horas de Santa Bárbara hasta San Francisco, logramos llegar a nuestro destino.
Ya había terminado todos los trámites con el antiguo dueño de la casa. Me dio las llaves hace un par de semanas. Después de eso, compré varios muebles y contraté a un camión para que los llevase.
La casa estaba situada en un barrio lleno de casas casi iguales. La nuestra, era de color blanco y de dos pisos. Era grande, además tenía un jardín delantero y trasero.
El antiguo dueño me había asegurado que había sido reformada hace menos de un año. Y se notaba, la casa olía a pintura y los pocos muebles que había aún seguían nuevos y sin estrenar.
Los dos días que llevamos, habíamos estado desmontando y limpiando. O mejor dicho yo. Rose se dedicó a correr por la casa hasta que estuvo lo demasiado cansada para quedarse dormida en algún rincón.
La noche anterior. Llegué a encontrarla dormida con un montón de peluches alrededor. Si no llegase a ser por su rubio cabello y su vestido rosa,la habría confundido con algún peluche.
Mi pequeña empezaría mañana el colegio y yo el trabajo. Estaba entusiasmada y algo aterrada. ¿Y si no les gustaba como trabajaba?
Eso era imposible, aprendí del mejor.
Rob me enseñó todo lo que sabía de coches.
Está orgulloso de mí-me recordé
');


-- LIBRO 9
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 9, 'Capitulo 1', 'C1 Hola mi nombre es Alex Ortega tengo 20 años soy de Perú provengo de una familia normal, no somos pobres ni tampoco ricos, vivo en Lima con mi familia con mi madre, padre y mi hermano menor de 10 años, hace una semana termine la universidad,  hoy vamos a una fiesta un colega de mi padre por las 5 de la tarde.
Pov: Alex
Ya eran como de las 10 de la noche y ya era hora de irnos a casa porque estábamos cansados y mañana tengo la graduación  y tenia que despertar temprano para ir a la universidad. Estamos mi padre conduciendo el auto hacia la casa pero 2 ladrones se nos acercaron con pistola.
Ladrón 1: Bájense de auto ahora (exigiendo)
La familia bajo del auto.
Ladrón 2: pónganse contra la  pared.
La familia se puso contra la pared.
Padre: Porfavor no nos haga nada (preocupado).
Hermano menor: Mamá, hermano tengo miedo (asustado).
Ladrón 1: Dame toda tus pertenencia.
La familia les da su pertenencia a los 2 ladrones .
Madre: Ya les dimos todo Porfavor déjanos ir (asustada).
Ladrón 2: CALLATE (Gritando).
Alex: Deja en paz a mi madre (Gritando).
Alex se abalanzó hacia el ladrón 2 que se atrevió a gritarle a su madre dándole un puñetazo en la cara haciendo que se caiga al suelto, el otro ladrón ve esto y estaba a punto de dispararle pero se le arrebato la pistola dándole con la parte de la empañadura en la cabeza dejándolo inconsciente.
 Ladrón 2: Muere (Gritando).
El ladrón 2 le disparo dándole en el pecho cayendo al piso desangrando.
Padre: NO lo pagaras (Gritando).
Dándole un puñetazo haciendo que se caiga al suelo.
En eso ven que a lo cerca hay carros de policía acercándose donde están la familia y los ladrones.
Madre: Porfavor aguanta un poco ya llame a la ambulancia (Desesperada).
Hermano menor: Hermano Porfavor no te puedes morir (Llorando).
Padre: Hijo (triste).
Alex: Porfavor no se pongan tristes por mi perdida díganle a mis amigos que losiento por no ir a la fiesta de promoción, espero que sigan adelante sin mi los veré halla arriba en el cielo cuídense (llorando). 
Así Alex Ortega muere pero muere protegiendo a su familia.
Pov: Alex
Desperté en un lugar lleno de nubes como el cielo y veo al frente una persona mirándome como si estuviera ansiando mi llegada.
Oops! This image does not follow our content guidelines. To continue publishing, please remove it or upload a different image.
??: Hola hijo mío.
Alex: Quien eres tu? (Preguntando).
??: Te responderé a tus preguntas (Tranquilo).
Dios: Me conoces de muchas maneras pero todos me conoces como Dios.
Alex: QUE ERES DIOS (Sorprendido).
Dios: Sabes porque estas aquí no?
Alex: Si he muerto por eso estoy aquí para que me juzgues si voy al cielo o al infierno (Tranquilo).
Dios: A decir verdad no es la razón por la que estas aquí.
Dios: Te traje aquí para que puedas reencarnar y vivir una buena vida (Tranquilo).
 Alex: Podre ir de nuevo a mi mundo? (Pregunto)
Dios: No podrás ir a tu mundo porque las reglas del mundo dicen que no puedes reencarnar en tu mismo mundo para evitar un problema en el cielo (Tranquilo).
Alex: Ya veo (Triste)
Dios: Te mandare a un mundo de tu elección con 3 deseos dependiendo del mundo que vayas.
Alex: Me dejarías pensarlo unos minutos.
Dios: Tomate el tiempo que desees.
Paso unos 20 minutos para que Alex decida que pedirá.
Alex: Dios ya lo decidí (decidido).
Dios: Entonces que deseas Tranquilo)
Alex: Mis deseos son:
1.- Quiero ir al mundo de Pokémon del anime.
2.-Quiero la apariencia del personaje de blanco y negro.
 Oops! This image does not follow our content guidelines. To continue publishing, please remove it or upload a different image.
3.- Quiero tener todo el conocimiento Pokémon
4.- Cuando tenga 8 años poder tener a un gible vario color 
Esos son mis deseos
Dios: Tus deseos están al alcance de mi poder y cuando tengas 8 años tendras una lujo Ball para que lo atrapes.
Alex: Gracias por cumplir con mis deseos ese fue el sueño de mi hermano menor en ir a ese mundo.
Dios: Bueno cruza ese portal y podrás ir a ese mundo.
 Oops! This image does not follow our content guidelines. To continue publishing, please remove it or upload a different image.
Alex: Gracias por todo
Dios: Antes que te vayas, te diré que renacerás en ese mundo como un bebe para no tener problemas con tu identidad si te investigan.
Alex: Gracias por darme el aviso Dios ya me iré.
Alex: Y si mis padres llegan asta aquí diles que los amo  y también a mi hermano.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 9, 'Capitulo 2', 'C2 Hola mi nombre es Alex Ortega tengo 20 años soy de Perú provengo de una familia normal, no somos pobres ni tampoco ricos, vivo en Lima con mi familia con mi madre, padre y mi hermano menor de 10 años, hace una semana termine la universidad,  hoy vamos a una fiesta un colega de mi padre por las 5 de la tarde.
Pov: Alex
Ya eran como de las 10 de la noche y ya era hora de irnos a casa porque estábamos cansados y mañana tengo la graduación  y tenia que despertar temprano para ir a la universidad. Estamos mi padre conduciendo el auto hacia la casa pero 2 ladrones se nos acercaron con pistola.
Ladrón 1: Bájense de auto ahora (exigiendo)
La familia bajo del auto.
Ladrón 2: pónganse contra la  pared.
La familia se puso contra la pared.
Padre: Porfavor no nos haga nada (preocupado).
Hermano menor: Mamá, hermano tengo miedo (asustado).
Ladrón 1: Dame toda tus pertenencia.
La familia les da su pertenencia a los 2 ladrones .
Madre: Ya les dimos todo Porfavor déjanos ir (asustada).
Ladrón 2: CALLATE (Gritando).
Alex: Deja en paz a mi madre (Gritando).
Alex se abalanzó hacia el ladrón 2 que se atrevió a gritarle a su madre dándole un puñetazo en la cara haciendo que se caiga al suelto, el otro ladrón ve esto y estaba a punto de dispararle pero se le arrebato la pistola dándole con la parte de la empañadura en la cabeza dejándolo inconsciente.
 Ladrón 2: Muere (Gritando).
El ladrón 2 le disparo dándole en el pecho cayendo al piso desangrando.
Padre: NO lo pagaras (Gritando).
Dándole un puñetazo haciendo que se caiga al suelo.
En eso ven que a lo cerca hay carros de policía acercándose donde están la familia y los ladrones.
Madre: Porfavor aguanta un poco ya llame a la ambulancia (Desesperada).
Hermano menor: Hermano Porfavor no te puedes morir (Llorando).
Padre: Hijo (triste).
Alex: Porfavor no se pongan tristes por mi perdida díganle a mis amigos que losiento por no ir a la fiesta de promoción, espero que sigan adelante sin mi los veré halla arriba en el cielo cuídense (llorando). 
Así Alex Ortega muere pero muere protegiendo a su familia.
Pov: Alex
Desperté en un lugar lleno de nubes como el cielo y veo al frente una persona mirándome como si estuviera ansiando mi llegada.
Oops! This image does not follow our content guidelines. To continue publishing, please remove it or upload a different image.
??: Hola hijo mío.
Alex: Quien eres tu? (Preguntando).
??: Te responderé a tus preguntas (Tranquilo).
Dios: Me conoces de muchas maneras pero todos me conoces como Dios.
Alex: QUE ERES DIOS (Sorprendido).
Dios: Sabes porque estas aquí no?
Alex: Si he muerto por eso estoy aquí para que me juzgues si voy al cielo o al infierno (Tranquilo).
Dios: A decir verdad no es la razón por la que estas aquí.
Dios: Te traje aquí para que puedas reencarnar y vivir una buena vida (Tranquilo).
 Alex: Podre ir de nuevo a mi mundo? (Pregunto)
Dios: No podrás ir a tu mundo porque las reglas del mundo dicen que no puedes reencarnar en tu mismo mundo para evitar un problema en el cielo (Tranquilo).
Alex: Ya veo (Triste)
Dios: Te mandare a un mundo de tu elección con 3 deseos dependiendo del mundo que vayas.
Alex: Me dejarías pensarlo unos minutos.
Dios: Tomate el tiempo que desees.
Paso unos 20 minutos para que Alex decida que pedirá.
Alex: Dios ya lo decidí (decidido).
Dios: Entonces que deseas Tranquilo)
Alex: Mis deseos son:
1.- Quiero ir al mundo de Pokémon del anime.
2.-Quiero la apariencia del personaje de blanco y negro.
 Oops! This image does not follow our content guidelines. To continue publishing, please remove it or upload a different image.
3.- Quiero tener todo el conocimiento Pokémon
4.- Cuando tenga 8 años poder tener a un gible vario color 
Esos son mis deseos
Dios: Tus deseos están al alcance de mi poder y cuando tengas 8 años tendras una lujo Ball para que lo atrapes.
Alex: Gracias por cumplir con mis deseos ese fue el sueño de mi hermano menor en ir a ese mundo.
Dios: Bueno cruza ese portal y podrás ir a ese mundo.
 Oops! This image does not follow our content guidelines. To continue publishing, please remove it or upload a different image.
Alex: Gracias por todo
Dios: Antes que te vayas, te diré que renacerás en ese mundo como un bebe para no tener problemas con tu identidad si te investigan.
Alex: Gracias por darme el aviso Dios ya me iré.
Alex: Y si mis padres llegan asta aquí diles que los amo  y también a mi hermano.');

-- LIBRO 10
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 10, 'Capitulo 1', 'C1 — No deberías cubrirte, ya te he visto.— en sus labios se dibuja una sonrisa siniestra.
Camina hacia mí, este se deshace de su camisa y continúa acercándose, siento como mi respiración con cada paso que da se corta, si continúa así moriré en esta playa desierta.
— Creo que deberíamos volver.— aclaro mi garganta.
— Ya no disimules las ganas que me tienes, debo decirte que son las mismas que te tengo.— me toma por el cuello, siento como mi coño palpita, esto no está bien, no debería estar sintiendo esto.
— Esto no está bien general.— su respiración roza mis labios.
— No vuelvas a decirme general, porque terminaré dándote tan duro que no sentirás tu coño por al menos una semana.— aprieta aún más su agarre, debería quejarme; sin embargo, me excita.
— Pues fóllame, dame duro y sin piedad, descarga todo el deseo que sientes por mí, lo necesito.— sin pensarlo me abalanzo y beso sus labios.
Aprieta más mi cuello para pegarme hacia él, siento como mis senos rozan con el bello de su torso, mis pezones se erizan, mi coño se humedece y sus labios me devoran con deseo.
Sus manos magrean mis glúteos con descaro, descienden por todo mi cuerpo, mis manos se pasean por toda su espalda, su piel es suave, el solo tocarlo es adictivo. Él es el deseo andante, el pecado, la tentación, provoca en mí emociones atrevidas, las cuales me hacen actuar sin pensar.
— ¡Ah, delicioso!— muerde mis labios y desciende a besar mi cuello.
Mis manos corren hacia sus pantalones, muero por ver lo que esconde la tela, caemos sobre la arena. No me importa si esta se pega a mi piel por culpa del agua que se mantiene en mi piel, sus manos pasean por mi cabello, me besa, disfruta de mis labios como nunca.
— Me estás volviendo loco.— besa mi cuello, muerde y saborea mi piel.
Volvemos a unir nuestros labios, enredo mis piernas en su cintura, con mis manos saco su erección de su ropa interior y masajeo con mis manos, deseo estimularlo antes de introducirlo dentro de mí.
La noche nos sorprende en el aeropuerto de base paramilitar, la misión en Irak fue un tanto complicada, estar al mando de todo un equipo es estresante hasta cierto punto. Los chicos ya han abordado el avión, en total somos quince, tres coroneles, un teniente y demás soldados.
Me encuentro antes de abordar el avión pasando lista y cerciorándome de que todo esté en orden, duraremos veinte horas volando, sin escala, por eso debemos preparar todo, para evitar posibles inconvenientes.
— Coronel Mansour, estamos más que agradecidos por su intervención en la misión.— el General Kazem agradece con un poco de tristeza.
— Yo, al igual que ustedes, también me siento agradecida por tomarme en cuenta al igual que a mi equipo, mi general.— hago el saludo correspondiente.
— Espero verla pronto por estos lados.— extiende la mano.
— Espero lo mismo mi general, pero que no sea por cuestiones de trabajo.— estrecho mi mano con la suya.
— Buen viaje.— se despide, hago lo mismo y subo al avión.
Con la mirada voy contando y pasando lista, todo esto para asegurarme de que todos estén completos.
— ¿Todos están presente?— hago una pausa con el bolígrafo en mano antes de colocar el último cotejo.
— ¡Sí, mi coronel!— gritan todos juntos.
— ¡Por fin vamos a casa!— Vanessa cae en el asiento que se encuentra a mi lado, se deshace de la gorra que lleva puesta y la deja en la pequeña mesa reclinable que tiene el asiento que se encuentra frente a ella.
— Fue difícil, pero lo logramos.— Jacob toma asiento frente a nosotras.
— Así es.— digo cansada.
— Lo primero que haré desde que llegue es meterme a un bar de mala muerte, follar y celebrar que salí con vida de esta misión.— Jacob y yo negamos, Vanessa nunca va a cambiar.
— Lo primero que haré es darme un buen baño con agua caliente y dormir hasta que mi cuerpo no quiera más.— suena bien el plan de Jacob.
— Yo comeré una deliciosa hamburguesa, tanta comida enlatada durante dos meses es asqueante.— tomo una botella de agua que se encuentra frente a mí y doy un sorbo.
— ¿Solo eso harás Sariah?— pregunta Vanessa horrorizada.
— ¿Qué?— cuestiono con una ceja alzada.— Respeto tus gustos, haz lo mismo con el mío.
— La diferencia querida, es que mis gustos si son buenos, en cambio, los tuyos son raros.— Jacob ríe.
— Sabes que eso de follar con el primero que se me atraviese no es lo mío, soy casada, no lo olvides.— alzo mi mano mostrando mi anillo.
— ¡Puf pamplinas!— resopla con fastidio.— Que seas casada no implica que no puedas disfrutar de la buena vida.
— ¿A eso le llamas buena vida Vanessa?— Jacob la mira mientras abre una bolsa de patatas fritas.
— Sí, Jacob, es buena vida, follas sin compromiso, la pasas bien y no le rindes cuentas a nadie.— le roba una patata a Jacob y la lleva a su boca.
— Como también puedes pescar una enfermedad de transmisión sexual, exponerte ante cualquier enemigo, ni sigo enumerando cosas porque no termino hoy.— dejo la botella de agua donde estaba anteriormente.
— Estoy totalmente de acuerdo con Sariah.— Jacob chupa sus dedos para quitar rastros de grasa y sal.
— Lo primero es que siempre uso protección y lo segundo no ando con una identificación real, siempre miento sobre mi nombre.— rueda los ojos.
— Sigue pensando que un condón te cuidará.— él la mira y niega con desaprobación.
— Mira quien me aconseja, te has acostado con media base.— niega molesta.
— Porque me he acostado con media base es que te lo digo, al menos antes de tener sexo con ellas me aseguro de que no tengan ningún tipo de enfermedad.— miro a Vanessa pidiéndole que se calle, no ganará una discusión con Jacob.
— Da igual, cada quien hará lo que le haga feliz cuando lleguemos a Rusia.— con esto cierro la conversación, me acomodo y recuesto mi cabeza para descansar.
Bajamos todos del avión, después de veinte horas de vuelo el aterrizaje fue éxitoso, los soldados se colocan en fila y orden, todos sostienen sus mochilas y demás equipajes. Jacob, Vanessa y yo nos colocamos al frente de las tres filas que han formado.
— Mis felicitaciones para todos ustedes, la misión fue todo un éxito.— los felicito como merecen, la verdad es que un buen equipo.
— Acompañando lo que dice mi compañera la coronel Mansour, debo decir que valió la pena todo el esfuerzo que han sostenido todos estos meses, para ser su segunda misión dieron lo mejor de ustedes.— Vanessa hace el saludo militar y ellos le responden.
— Sin nada más que agregar mis soldados, les deseo feliz resto del día y nos volvemos a ver el viernes.— Jacob los despide.
Estos se retiran de la pista de viaje, ya es un poco tarde, el sol se ha metido, llegamos a eso de las siete de la tarde. Jacob se despide y se retira, se encuentra cansado al igual que nosotras, lo más seguro es que vaya a su departamento y tome cerveza hasta quedarse dormido, no lo dudo de que así sea.
— Ahora sí.— Vanessa camina a mi lado.— Me vas a decir que te sucede.
— No es nada, es el cansancio, el viaje, la misión, todo.— observo los edificios que se encuentran al fondo, estos son los dormitorios y tienen pocas luces encendidas.
— Ah no querida, a mí no me mientes, los veinte años que llevamos de amistad no son de lujo.— se detiene y cruza los brazos.
— Creo que estoy embarazada.— suelto sin más, ya no le pienso dar más vueltas al asunto.
— ¿Qué?— se acerca hacia mí.— ¿Estás bromeando cierto?
— Que más quisiera yo que todo esto fuera una broma.— paso por mi otro hombro la mochila, para así tenerla en la espalda por completa.
— ¡Pero esto es una buena noticia!— nos acercamos a unas bancas que se encuentran frente al edificio dos, es al que voy a llevar los documentos de la misión.
— Lo va a ser para mis padres, hermanos, pero no para Ivan.— pienso en la reacción que podrá tomar cuando se entere.
— Pero si tienen seis años de matrimonio.— niega.
— No importa el tiempo que llevamos de casados, simplemente no le interesa ser padre.— recuerdo todas las veces que ha dicho que no quiere traer un niño a este mundo, que no es su sueño.
— ¿Y a ti te interesa ser madre?— su pregunta choca, porque ni siquiera sé que responder.
— No lo sé, no es mi sueño realmente, si he llegado a plantearme la posibilidad, pero no ahora, no ahora que comienzo mi carrera como coronel.— suelto un suspiro, mi mirada se detiene en el cielo estrellado.
— ¿Quieres abortar?— niego al instante.
— No sería capaz, esa criatura no tiene la culpa de nada.
— ¿Entonces?
— Afrontar lo que venga como la guerrera que soy.— nos levantamos y continuamos caminando.
— ¿Te llevo a casa?— preciona el botón de abrir de su camioneta, esta enciende las luces y emite un sonido leve.
— Me iré más tarde, debo organizar varios papeles y dejar todo en orden antes de mi descanso.— asiente.
— Cuídate, te amo tonta.— tira un beso al aire, luego mira a todos lados para asegurarse de que nadie vió su lado cursi.
— Nunca vas a cambiar.— niego riendo.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 10, 'Capitulo 2', 'C2 — No deberías cubrirte, ya te he visto.— en sus labios se dibuja una sonrisa siniestra.
Camina hacia mí, este se deshace de su camisa y continúa acercándose, siento como mi respiración con cada paso que da se corta, si continúa así moriré en esta playa desierta.
— Creo que deberíamos volver.— aclaro mi garganta.
— Ya no disimules las ganas que me tienes, debo decirte que son las mismas que te tengo.— me toma por el cuello, siento como mi coño palpita, esto no está bien, no debería estar sintiendo esto.
— Esto no está bien general.— su respiración roza mis labios.
— No vuelvas a decirme general, porque terminaré dándote tan duro que no sentirás tu coño por al menos una semana.— aprieta aún más su agarre, debería quejarme; sin embargo, me excita.
— Pues fóllame, dame duro y sin piedad, descarga todo el deseo que sientes por mí, lo necesito.— sin pensarlo me abalanzo y beso sus labios.
Aprieta más mi cuello para pegarme hacia él, siento como mis senos rozan con el bello de su torso, mis pezones se erizan, mi coño se humedece y sus labios me devoran con deseo.
Sus manos magrean mis glúteos con descaro, descienden por todo mi cuerpo, mis manos se pasean por toda su espalda, su piel es suave, el solo tocarlo es adictivo. Él es el deseo andante, el pecado, la tentación, provoca en mí emociones atrevidas, las cuales me hacen actuar sin pensar.
— ¡Ah, delicioso!— muerde mis labios y desciende a besar mi cuello.
Mis manos corren hacia sus pantalones, muero por ver lo que esconde la tela, caemos sobre la arena. No me importa si esta se pega a mi piel por culpa del agua que se mantiene en mi piel, sus manos pasean por mi cabello, me besa, disfruta de mis labios como nunca.
— Me estás volviendo loco.— besa mi cuello, muerde y saborea mi piel.
Volvemos a unir nuestros labios, enredo mis piernas en su cintura, con mis manos saco su erección de su ropa interior y masajeo con mis manos, deseo estimularlo antes de introducirlo dentro de mí.
La noche nos sorprende en el aeropuerto de base paramilitar, la misión en Irak fue un tanto complicada, estar al mando de todo un equipo es estresante hasta cierto punto. Los chicos ya han abordado el avión, en total somos quince, tres coroneles, un teniente y demás soldados.
Me encuentro antes de abordar el avión pasando lista y cerciorándome de que todo esté en orden, duraremos veinte horas volando, sin escala, por eso debemos preparar todo, para evitar posibles inconvenientes.
— Coronel Mansour, estamos más que agradecidos por su intervención en la misión.— el General Kazem agradece con un poco de tristeza.
— Yo, al igual que ustedes, también me siento agradecida por tomarme en cuenta al igual que a mi equipo, mi general.— hago el saludo correspondiente.
— Espero verla pronto por estos lados.— extiende la mano.
— Espero lo mismo mi general, pero que no sea por cuestiones de trabajo.— estrecho mi mano con la suya.
— Buen viaje.— se despide, hago lo mismo y subo al avión.
Con la mirada voy contando y pasando lista, todo esto para asegurarme de que todos estén completos.
— ¿Todos están presente?— hago una pausa con el bolígrafo en mano antes de colocar el último cotejo.
— ¡Sí, mi coronel!— gritan todos juntos.
— ¡Por fin vamos a casa!— Vanessa cae en el asiento que se encuentra a mi lado, se deshace de la gorra que lleva puesta y la deja en la pequeña mesa reclinable que tiene el asiento que se encuentra frente a ella.
— Fue difícil, pero lo logramos.— Jacob toma asiento frente a nosotras.
— Así es.— digo cansada.
— Lo primero que haré desde que llegue es meterme a un bar de mala muerte, follar y celebrar que salí con vida de esta misión.— Jacob y yo negamos, Vanessa nunca va a cambiar.
— Lo primero que haré es darme un buen baño con agua caliente y dormir hasta que mi cuerpo no quiera más.— suena bien el plan de Jacob.
— Yo comeré una deliciosa hamburguesa, tanta comida enlatada durante dos meses es asqueante.— tomo una botella de agua que se encuentra frente a mí y doy un sorbo.
— ¿Solo eso harás Sariah?— pregunta Vanessa horrorizada.
— ¿Qué?— cuestiono con una ceja alzada.— Respeto tus gustos, haz lo mismo con el mío.
— La diferencia querida, es que mis gustos si son buenos, en cambio, los tuyos son raros.— Jacob ríe.
— Sabes que eso de follar con el primero que se me atraviese no es lo mío, soy casada, no lo olvides.— alzo mi mano mostrando mi anillo.
— ¡Puf pamplinas!— resopla con fastidio.— Que seas casada no implica que no puedas disfrutar de la buena vida.
— ¿A eso le llamas buena vida Vanessa?— Jacob la mira mientras abre una bolsa de patatas fritas.
— Sí, Jacob, es buena vida, follas sin compromiso, la pasas bien y no le rindes cuentas a nadie.— le roba una patata a Jacob y la lleva a su boca.
— Como también puedes pescar una enfermedad de transmisión sexual, exponerte ante cualquier enemigo, ni sigo enumerando cosas porque no termino hoy.— dejo la botella de agua donde estaba anteriormente.
— Estoy totalmente de acuerdo con Sariah.— Jacob chupa sus dedos para quitar rastros de grasa y sal.
— Lo primero es que siempre uso protección y lo segundo no ando con una identificación real, siempre miento sobre mi nombre.— rueda los ojos.
— Sigue pensando que un condón te cuidará.— él la mira y niega con desaprobación.
— Mira quien me aconseja, te has acostado con media base.— niega molesta.
— Porque me he acostado con media base es que te lo digo, al menos antes de tener sexo con ellas me aseguro de que no tengan ningún tipo de enfermedad.— miro a Vanessa pidiéndole que se calle, no ganará una discusión con Jacob.
— Da igual, cada quien hará lo que le haga feliz cuando lleguemos a Rusia.— con esto cierro la conversación, me acomodo y recuesto mi cabeza para descansar.
Bajamos todos del avión, después de veinte horas de vuelo el aterrizaje fue éxitoso, los soldados se colocan en fila y orden, todos sostienen sus mochilas y demás equipajes. Jacob, Vanessa y yo nos colocamos al frente de las tres filas que han formado.
— Mis felicitaciones para todos ustedes, la misión fue todo un éxito.— los felicito como merecen, la verdad es que un buen equipo.
— Acompañando lo que dice mi compañera la coronel Mansour, debo decir que valió la pena todo el esfuerzo que han sostenido todos estos meses, para ser su segunda misión dieron lo mejor de ustedes.— Vanessa hace el saludo militar y ellos le responden.
— Sin nada más que agregar mis soldados, les deseo feliz resto del día y nos volvemos a ver el viernes.— Jacob los despide.
Estos se retiran de la pista de viaje, ya es un poco tarde, el sol se ha metido, llegamos a eso de las siete de la tarde. Jacob se despide y se retira, se encuentra cansado al igual que nosotras, lo más seguro es que vaya a su departamento y tome cerveza hasta quedarse dormido, no lo dudo de que así sea.
— Ahora sí.— Vanessa camina a mi lado.— Me vas a decir que te sucede.
— No es nada, es el cansancio, el viaje, la misión, todo.— observo los edificios que se encuentran al fondo, estos son los dormitorios y tienen pocas luces encendidas.
— Ah no querida, a mí no me mientes, los veinte años que llevamos de amistad no son de lujo.— se detiene y cruza los brazos.
— Creo que estoy embarazada.— suelto sin más, ya no le pienso dar más vueltas al asunto.
— ¿Qué?— se acerca hacia mí.— ¿Estás bromeando cierto?
— Que más quisiera yo que todo esto fuera una broma.— paso por mi otro hombro la mochila, para así tenerla en la espalda por completa.
— ¡Pero esto es una buena noticia!— nos acercamos a unas bancas que se encuentran frente al edificio dos, es al que voy a llevar los documentos de la misión.
— Lo va a ser para mis padres, hermanos, pero no para Ivan.— pienso en la reacción que podrá tomar cuando se entere.
— Pero si tienen seis años de matrimonio.— niega.
— No importa el tiempo que llevamos de casados, simplemente no le interesa ser padre.— recuerdo todas las veces que ha dicho que no quiere traer un niño a este mundo, que no es su sueño.
— ¿Y a ti te interesa ser madre?— su pregunta choca, porque ni siquiera sé que responder.
— No lo sé, no es mi sueño realmente, si he llegado a plantearme la posibilidad, pero no ahora, no ahora que comienzo mi carrera como coronel.— suelto un suspiro, mi mirada se detiene en el cielo estrellado.
— ¿Quieres abortar?— niego al instante.
— No sería capaz, esa criatura no tiene la culpa de nada.
— ¿Entonces?
— Afrontar lo que venga como la guerrera que soy.— nos levantamos y continuamos caminando.
— ¿Te llevo a casa?— preciona el botón de abrir de su camioneta, esta enciende las luces y emite un sonido leve.
— Me iré más tarde, debo organizar varios papeles y dejar todo en orden antes de mi descanso.— asiente.
— Cuídate, te amo tonta.— tira un beso al aire, luego mira a todos lados para asegurarse de que nadie vió su lado cursi.
— Nunca vas a cambiar.— niego riendo.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 10, 'Capitulo 3', 'C3 — No deberías cubrirte, ya te he visto.— en sus labios se dibuja una sonrisa siniestra.
Camina hacia mí, este se deshace de su camisa y continúa acercándose, siento como mi respiración con cada paso que da se corta, si continúa así moriré en esta playa desierta.
— Creo que deberíamos volver.— aclaro mi garganta.
— Ya no disimules las ganas que me tienes, debo decirte que son las mismas que te tengo.— me toma por el cuello, siento como mi coño palpita, esto no está bien, no debería estar sintiendo esto.
— Esto no está bien general.— su respiración roza mis labios.
— No vuelvas a decirme general, porque terminaré dándote tan duro que no sentirás tu coño por al menos una semana.— aprieta aún más su agarre, debería quejarme; sin embargo, me excita.
— Pues fóllame, dame duro y sin piedad, descarga todo el deseo que sientes por mí, lo necesito.— sin pensarlo me abalanzo y beso sus labios.
Aprieta más mi cuello para pegarme hacia él, siento como mis senos rozan con el bello de su torso, mis pezones se erizan, mi coño se humedece y sus labios me devoran con deseo.
Sus manos magrean mis glúteos con descaro, descienden por todo mi cuerpo, mis manos se pasean por toda su espalda, su piel es suave, el solo tocarlo es adictivo. Él es el deseo andante, el pecado, la tentación, provoca en mí emociones atrevidas, las cuales me hacen actuar sin pensar.
— ¡Ah, delicioso!— muerde mis labios y desciende a besar mi cuello.
Mis manos corren hacia sus pantalones, muero por ver lo que esconde la tela, caemos sobre la arena. No me importa si esta se pega a mi piel por culpa del agua que se mantiene en mi piel, sus manos pasean por mi cabello, me besa, disfruta de mis labios como nunca.
— Me estás volviendo loco.— besa mi cuello, muerde y saborea mi piel.
Volvemos a unir nuestros labios, enredo mis piernas en su cintura, con mis manos saco su erección de su ropa interior y masajeo con mis manos, deseo estimularlo antes de introducirlo dentro de mí.
La noche nos sorprende en el aeropuerto de base paramilitar, la misión en Irak fue un tanto complicada, estar al mando de todo un equipo es estresante hasta cierto punto. Los chicos ya han abordado el avión, en total somos quince, tres coroneles, un teniente y demás soldados.
Me encuentro antes de abordar el avión pasando lista y cerciorándome de que todo esté en orden, duraremos veinte horas volando, sin escala, por eso debemos preparar todo, para evitar posibles inconvenientes.
— Coronel Mansour, estamos más que agradecidos por su intervención en la misión.— el General Kazem agradece con un poco de tristeza.
— Yo, al igual que ustedes, también me siento agradecida por tomarme en cuenta al igual que a mi equipo, mi general.— hago el saludo correspondiente.
— Espero verla pronto por estos lados.— extiende la mano.
— Espero lo mismo mi general, pero que no sea por cuestiones de trabajo.— estrecho mi mano con la suya.
— Buen viaje.— se despide, hago lo mismo y subo al avión.
Con la mirada voy contando y pasando lista, todo esto para asegurarme de que todos estén completos.
— ¿Todos están presente?— hago una pausa con el bolígrafo en mano antes de colocar el último cotejo.
— ¡Sí, mi coronel!— gritan todos juntos.
— ¡Por fin vamos a casa!— Vanessa cae en el asiento que se encuentra a mi lado, se deshace de la gorra que lleva puesta y la deja en la pequeña mesa reclinable que tiene el asiento que se encuentra frente a ella.
— Fue difícil, pero lo logramos.— Jacob toma asiento frente a nosotras.
— Así es.— digo cansada.
— Lo primero que haré desde que llegue es meterme a un bar de mala muerte, follar y celebrar que salí con vida de esta misión.— Jacob y yo negamos, Vanessa nunca va a cambiar.
— Lo primero que haré es darme un buen baño con agua caliente y dormir hasta que mi cuerpo no quiera más.— suena bien el plan de Jacob.
— Yo comeré una deliciosa hamburguesa, tanta comida enlatada durante dos meses es asqueante.— tomo una botella de agua que se encuentra frente a mí y doy un sorbo.
— ¿Solo eso harás Sariah?— pregunta Vanessa horrorizada.
— ¿Qué?— cuestiono con una ceja alzada.— Respeto tus gustos, haz lo mismo con el mío.
— La diferencia querida, es que mis gustos si son buenos, en cambio, los tuyos son raros.— Jacob ríe.
— Sabes que eso de follar con el primero que se me atraviese no es lo mío, soy casada, no lo olvides.— alzo mi mano mostrando mi anillo.
— ¡Puf pamplinas!— resopla con fastidio.— Que seas casada no implica que no puedas disfrutar de la buena vida.
— ¿A eso le llamas buena vida Vanessa?— Jacob la mira mientras abre una bolsa de patatas fritas.
— Sí, Jacob, es buena vida, follas sin compromiso, la pasas bien y no le rindes cuentas a nadie.— le roba una patata a Jacob y la lleva a su boca.
— Como también puedes pescar una enfermedad de transmisión sexual, exponerte ante cualquier enemigo, ni sigo enumerando cosas porque no termino hoy.— dejo la botella de agua donde estaba anteriormente.
— Estoy totalmente de acuerdo con Sariah.— Jacob chupa sus dedos para quitar rastros de grasa y sal.
— Lo primero es que siempre uso protección y lo segundo no ando con una identificación real, siempre miento sobre mi nombre.— rueda los ojos.
— Sigue pensando que un condón te cuidará.— él la mira y niega con desaprobación.
— Mira quien me aconseja, te has acostado con media base.— niega molesta.
— Porque me he acostado con media base es que te lo digo, al menos antes de tener sexo con ellas me aseguro de que no tengan ningún tipo de enfermedad.— miro a Vanessa pidiéndole que se calle, no ganará una discusión con Jacob.
— Da igual, cada quien hará lo que le haga feliz cuando lleguemos a Rusia.— con esto cierro la conversación, me acomodo y recuesto mi cabeza para descansar.
Bajamos todos del avión, después de veinte horas de vuelo el aterrizaje fue éxitoso, los soldados se colocan en fila y orden, todos sostienen sus mochilas y demás equipajes. Jacob, Vanessa y yo nos colocamos al frente de las tres filas que han formado.
— Mis felicitaciones para todos ustedes, la misión fue todo un éxito.— los felicito como merecen, la verdad es que un buen equipo.
— Acompañando lo que dice mi compañera la coronel Mansour, debo decir que valió la pena todo el esfuerzo que han sostenido todos estos meses, para ser su segunda misión dieron lo mejor de ustedes.— Vanessa hace el saludo militar y ellos le responden.
— Sin nada más que agregar mis soldados, les deseo feliz resto del día y nos volvemos a ver el viernes.— Jacob los despide.
Estos se retiran de la pista de viaje, ya es un poco tarde, el sol se ha metido, llegamos a eso de las siete de la tarde. Jacob se despide y se retira, se encuentra cansado al igual que nosotras, lo más seguro es que vaya a su departamento y tome cerveza hasta quedarse dormido, no lo dudo de que así sea.
— Ahora sí.— Vanessa camina a mi lado.— Me vas a decir que te sucede.
— No es nada, es el cansancio, el viaje, la misión, todo.— observo los edificios que se encuentran al fondo, estos son los dormitorios y tienen pocas luces encendidas.
— Ah no querida, a mí no me mientes, los veinte años que llevamos de amistad no son de lujo.— se detiene y cruza los brazos.
— Creo que estoy embarazada.— suelto sin más, ya no le pienso dar más vueltas al asunto.
— ¿Qué?— se acerca hacia mí.— ¿Estás bromeando cierto?
— Que más quisiera yo que todo esto fuera una broma.— paso por mi otro hombro la mochila, para así tenerla en la espalda por completa.
— ¡Pero esto es una buena noticia!— nos acercamos a unas bancas que se encuentran frente al edificio dos, es al que voy a llevar los documentos de la misión.
— Lo va a ser para mis padres, hermanos, pero no para Ivan.— pienso en la reacción que podrá tomar cuando se entere.
— Pero si tienen seis años de matrimonio.— niega.
— No importa el tiempo que llevamos de casados, simplemente no le interesa ser padre.— recuerdo todas las veces que ha dicho que no quiere traer un niño a este mundo, que no es su sueño.
— ¿Y a ti te interesa ser madre?— su pregunta choca, porque ni siquiera sé que responder.
— No lo sé, no es mi sueño realmente, si he llegado a plantearme la posibilidad, pero no ahora, no ahora que comienzo mi carrera como coronel.— suelto un suspiro, mi mirada se detiene en el cielo estrellado.
— ¿Quieres abortar?— niego al instante.
— No sería capaz, esa criatura no tiene la culpa de nada.
— ¿Entonces?
— Afrontar lo que venga como la guerrera que soy.— nos levantamos y continuamos caminando.
— ¿Te llevo a casa?— preciona el botón de abrir de su camioneta, esta enciende las luces y emite un sonido leve.
— Me iré más tarde, debo organizar varios papeles y dejar todo en orden antes de mi descanso.— asiente.
— Cuídate, te amo tonta.— tira un beso al aire, luego mira a todos lados para asegurarse de que nadie vió su lado cursi.
— Nunca vas a cambiar.— niego riendo.');
-- LIBRO 11
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 11, 'Capitulo 1', 'C1 Mi padre siempre dice que hay dos tipos de personas en este mundo: aquellos que vuelan alto y aquellos que se estrellan miserablemente contra el suelo. Sí, demasiado extremista para mi gusto. Yo prefiero pararme en lo más alto y disfrutar del paisaje a mis pies.
— ¿Quién es? —pregunta mi joven amigo Jay encaramándose sobre el borde de la alta azotea.
— ¿Qué? —murmuro distraída mirando hacia abajo.
Él resopla.
— ¿Quién es el hombre al que no has dejado de mirar ni un solo segundo? Ese tío de allí abajo.
Sobre nuestras cabezas, las estrellas brillan en la noche. Apoyo mi barbilla encima de mi mano y me inclino hacia delante intentando escuchar lo que los tres hombres en el estrecho callejón bajo nosotros están diciendo. Tarea difícil con Jay  incapaz de mantener el pico cerrado y los varios metros de altura que nos separan.
— Nadie importante —respondo todavía sin prestarle demasiada atención.
— Sí, claro —resopla cruzándose de brazos sobre el borde —. ¿Y qué hay de Falcon?
— ¿Quién? —finjo no conocer el nombre mientras mi interior se retuerce con odio sólo al pensar en su estúpida cara.
— Tu prometido
Doy un fuerte golpe sobre el muro con las palmas de mis manos y me giro para atravesarlo con la mirada. Sus ojos de color azul increíblemente claro se abren con sorpresa mientras da un paso atrás al ver mi expresión. Con su piel pálida y sus largos mechones rubio platino podría parecer un ángel.
— Sólo porque mi padre así lo haya decidido, no quiere decir que vaya a pasar. Me iré cuando sea el momento adecuado.
La expresión de Jay se suaviza.
— Nos iremos —me recuerda él.
Mi corazón se ablanda al escucharle y sonrío ligeramente. Jay sabe desde hace tiempo cuales han sido mis planes. Siempre he querido marcharme de esta ciudad y en el mismísimo instante en el que mi padre me informó de lo que tenía pensado para mí, tomé mi decisión. Jay jamás me dejaría marcharme por mi cuenta, así que en seguida se prestó a acompañarme.
Asiento y, después, vuelvo a apoyarme sobre el borde de la azotea para continuar mirando hacia el callejón. Jay me imita.
— En serio, Red — cuando dice mi nombre, su voz parece adquirir un tono más suave y melódico —. ¿Qué tiene de interesante?
La suave luz amarillenta de la única farola que ilumina parcialmente el estrecho callejón parpadea en ese momento. Todo se vuelve negro durante un segundo y, después, vuelve a encenderse. Los tres hombres forman un círculo cerrado mientras dos de ellos hablan. Mi visión apenas los registra pues soy incapaz de apartar los ojos del desconocido silencioso que parece haber atrapado mi atención por completo. Llevo varías noches siguiéndole desde las alturas como si mi curiosidad no pudiese tener suficiente de él.
— Tiene el típico aspecto de vampiro siniestro —se burla Jay a mi lado. Le lanzo una mala mirada, pero en el fondo tiene razón. Lleva puesta una chaqueta negra de cuello alto, también sus pantalones y zapatos son oscuros casi como si se quisiese fundirse en la noche. Su piel de tonalidad clara destaca aún más bajo su corto cabello negro. Su postura es recta, con las manos metidas en los bolsillos y actitud silenciosa, mientras aguarda frente a los otros hombres. Envuelto en una aura oscura y distante se asemeja a una de las criaturas con las que Jay lo ha comparado —. Además, tiene pinta de ser una mala persona. ¿Es eso una venta de drogas?
— Es tarde —lo interrumpo, de repente —. ¿No ha pasado ya tu hora de ir a la cama?
— ¡Tengo diecisiete años! —exclama él con indignación.
— ¿Ya? —finjo no saberlo —. Pareces un niño de trece.
Siempre ha tenido un aspecto inocente que le hace parecer mucho más joven de lo que realmente es. Cualquiera que lo mirase lo confundiría con un niño con demasiada facilidad.
— ¡Maldita sea, Red! —luce realmente enfadado mientras intento contener la risa —. ¿Sabes qué? Me voy.
Jay se aleja del borde dando largas zancadas.
— Lo siento —me disculpo siendo incapaz de contener mi diversión.
Él se detiene. Cuando se gira y me mira, ya no parece enfadado por mi broma. En su lugar, su rostro refleja preocupación.
— No vuelvas tarde, ¿vale? — me remuevo incómoda al escuchar el miedo en su voz.
Es como si temiese que podría desaparecer sin decírselo. Algo que jamás haría.
— Sólo estaré aquí unos minutos más —le prometo perdiendo las ganas de reír.
Él asiente.
— Recuerda no llamar la atención —advierte elevando una ceja antes de marcharse.
— ¡Lo intentaré!
Me despido con un gesto de mi mano y, después, Jay se ha ido. Suspiro volviendo a mi sitio junto al borde de la azotea. Los hombres en el callejón ahora discuten. Mi amigo tenía razón. Es una venta de drogas, algo que yo ya sabía desde el principio.
— Pensé que habías dicho quinientos... —se queja uno de los hombres con un fajo de billetes en la mano.
— ¿Eso dije? —ríe el otro —. Debiste escuchar mal. Si lo quieres serán ochocientos.
Molesto e indignado, el hombre de aspecto desaliñado comienza a rebuscar en sus bolsillos de forma desesperada intentando encontrar el dinero que le falta. De repente, el vendedor se queda mirando a la persona objeto de mi curiosidad.
— Llevas toda la noche ahí parado mirándome fijamente. ¿Cuál es tu puto problema? ¿Tengo monos en la cara o qué? —su voz se eleva y da un paso amenazador hacia él.
El hombre de aura oscura, como esperaba, no responde. En completo silencio lo atraviesa con la mirada incrementando así su ira. Súbitamente, el vendedor saca un arma de detrás de su espalda y lo apunta con ella.
Mis ojos se abren con sorpresa y mi corazón se acelera. No por miedo. Oh, no. Emoción es lo que recorre mis venas mientras me encaramo sobre el borde para no perder detalle alguno.
Él no se mueve ni un milímetro. Es como si tener un arma apuntando a su cabeza no le asustase en lo más mínimo.
— ¡Wow, wow! —exclama nervioso el hombre que trataba de buscar más dinero en su abrigo. El fajo de billetes cae al suelo y da varios pasos atrás asustado —. ¿Por qué no nos calmamos todos un poco? No hay porque ponerse así.
— Me relajaré cuando tu amigo deje de mirarme como lo está haciendo —agarra el arma firmemente entre sus manos.
— ¿Amigo? —exclama confundido —. Pensé que estaba contigo...
Entonces, se hace el silencio porque en ese momento se dan cuenta de ninguno de los dos conoce al hombre que está con ellos en el estrecho callejón. Un desconocido silencioso de aspecto siniestro parado a pocos pasos. El tiempo parece detenerse durante ese breve momento de incertidumbre, pero, de forma abrupta, se descongela y el infierno se desata. El vendedor abre los ojos entrando en pánico y su dedo se desliza sobre el gatillo. Al escuchar el disparo, el hombre que intentaba comprar algo de droga se lanza al suelo y con movimientos acelerados trata de juntar todo su dinero para largarse lo más rápido posible.
Mientras todo esto sucede, mantengo mis ojos sobre ese hombre, el que desde hace varios días no puedo dejar de mirar. Con facilidad esquiva el disparo, inclinándose hacia un lado, mientras saca las manos de los bolsillos y se lanza hacia delante. Con movimientos fluidos desarma a su atacante y lo golpea duro en el estómago. Éste cae sobre sus rodillas y, tras una certera patada en su torso, se desploma en el suelo. Se gira rápido y atrapa al otro hombre, que sujetando con dificultad el dinero entre sus brazos, intenta escapar con desesperación. Él lo coge del cuello de su abrigo y lo lanza fuertemente contra la pared. El sonido de su cabeza golpeando el muro me sacude como si hubiese sido la mía propia. Inconsciente se desliza hasta el suelo.
Hay silencio de nuevo en el estrecho callejón a mis pies.
— Jo-der —susurro.
Eso ha sido bastante impresionante. Sus brazos están separados y sus manos todavía convertidas en puños mientras recupera el aliento. A continuación, saca un teléfono móvil de su bolsillo y realiza una llamada. Contengo la respiración al escuchar por primera vez su profunda voz.
— Sí, aquí Kane Velkan—responde de forma breve y en mi mente se repite su nombre como si quisiese dejarlo grabado para no olvidarlo —. Tengo al vendedor y a uno de sus compradores .... ¿Vivos? Claro, aunque deberíais avisar a una ambulancia...
Él murmura la dirección del callejón y finaliza la llamada. Sí... supongo que llamar a una ambulancia es lo que se debe hacer, incluso después de darle una paliza a alguien, cuando eres un agente de policía.
De repente, capto algo por el rabillo del ojo. Un leve destello que me alerta de que algo no va bien. Al girar la cabeza, mi corazón se detiene durante unos segundos pues el vendedor no parece estar tan fuera de juego como aparentaba y ha conseguido recuperar su arma. Apuntando al agente Kane, que ajeno a lo que ocurre le da la espalda, se dispone a disparar.
No sé por qué narices hago lo siguiente. Mi cerebro se queda en blanco y, antes de darme cuenta, salto por el borde de la alta azotea.
Continuara..');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 11, 'Capitulo 2', 'C2 Mi padre siempre dice que hay dos tipos de personas en este mundo: aquellos que vuelan alto y aquellos que se estrellan miserablemente contra el suelo. Sí, demasiado extremista para mi gusto. Yo prefiero pararme en lo más alto y disfrutar del paisaje a mis pies.
— ¿Quién es? —pregunta mi joven amigo Jay encaramándose sobre el borde de la alta azotea.
— ¿Qué? —murmuro distraída mirando hacia abajo.
Él resopla.
— ¿Quién es el hombre al que no has dejado de mirar ni un solo segundo? Ese tío de allí abajo.
Sobre nuestras cabezas, las estrellas brillan en la noche. Apoyo mi barbilla encima de mi mano y me inclino hacia delante intentando escuchar lo que los tres hombres en el estrecho callejón bajo nosotros están diciendo. Tarea difícil con Jay  incapaz de mantener el pico cerrado y los varios metros de altura que nos separan.
— Nadie importante —respondo todavía sin prestarle demasiada atención.
— Sí, claro —resopla cruzándose de brazos sobre el borde —. ¿Y qué hay de Falcon?
— ¿Quién? —finjo no conocer el nombre mientras mi interior se retuerce con odio sólo al pensar en su estúpida cara.
— Tu prometido
Doy un fuerte golpe sobre el muro con las palmas de mis manos y me giro para atravesarlo con la mirada. Sus ojos de color azul increíblemente claro se abren con sorpresa mientras da un paso atrás al ver mi expresión. Con su piel pálida y sus largos mechones rubio platino podría parecer un ángel.
— Sólo porque mi padre así lo haya decidido, no quiere decir que vaya a pasar. Me iré cuando sea el momento adecuado.
La expresión de Jay se suaviza.
— Nos iremos —me recuerda él.
Mi corazón se ablanda al escucharle y sonrío ligeramente. Jay sabe desde hace tiempo cuales han sido mis planes. Siempre he querido marcharme de esta ciudad y en el mismísimo instante en el que mi padre me informó de lo que tenía pensado para mí, tomé mi decisión. Jay jamás me dejaría marcharme por mi cuenta, así que en seguida se prestó a acompañarme.
Asiento y, después, vuelvo a apoyarme sobre el borde de la azotea para continuar mirando hacia el callejón. Jay me imita.
— En serio, Red — cuando dice mi nombre, su voz parece adquirir un tono más suave y melódico —. ¿Qué tiene de interesante?
La suave luz amarillenta de la única farola que ilumina parcialmente el estrecho callejón parpadea en ese momento. Todo se vuelve negro durante un segundo y, después, vuelve a encenderse. Los tres hombres forman un círculo cerrado mientras dos de ellos hablan. Mi visión apenas los registra pues soy incapaz de apartar los ojos del desconocido silencioso que parece haber atrapado mi atención por completo. Llevo varías noches siguiéndole desde las alturas como si mi curiosidad no pudiese tener suficiente de él.
— Tiene el típico aspecto de vampiro siniestro —se burla Jay a mi lado. Le lanzo una mala mirada, pero en el fondo tiene razón. Lleva puesta una chaqueta negra de cuello alto, también sus pantalones y zapatos son oscuros casi como si se quisiese fundirse en la noche. Su piel de tonalidad clara destaca aún más bajo su corto cabello negro. Su postura es recta, con las manos metidas en los bolsillos y actitud silenciosa, mientras aguarda frente a los otros hombres. Envuelto en una aura oscura y distante se asemeja a una de las criaturas con las que Jay lo ha comparado —. Además, tiene pinta de ser una mala persona. ¿Es eso una venta de drogas?
— Es tarde —lo interrumpo, de repente —. ¿No ha pasado ya tu hora de ir a la cama?
— ¡Tengo diecisiete años! —exclama él con indignación.
— ¿Ya? —finjo no saberlo —. Pareces un niño de trece.
Siempre ha tenido un aspecto inocente que le hace parecer mucho más joven de lo que realmente es. Cualquiera que lo mirase lo confundiría con un niño con demasiada facilidad.
— ¡Maldita sea, Red! —luce realmente enfadado mientras intento contener la risa —. ¿Sabes qué? Me voy.
Jay se aleja del borde dando largas zancadas.
— Lo siento —me disculpo siendo incapaz de contener mi diversión.
Él se detiene. Cuando se gira y me mira, ya no parece enfadado por mi broma. En su lugar, su rostro refleja preocupación.
— No vuelvas tarde, ¿vale? — me remuevo incómoda al escuchar el miedo en su voz.
Es como si temiese que podría desaparecer sin decírselo. Algo que jamás haría.
— Sólo estaré aquí unos minutos más —le prometo perdiendo las ganas de reír.
Él asiente.
— Recuerda no llamar la atención —advierte elevando una ceja antes de marcharse.
— ¡Lo intentaré!
Me despido con un gesto de mi mano y, después, Jay se ha ido. Suspiro volviendo a mi sitio junto al borde de la azotea. Los hombres en el callejón ahora discuten. Mi amigo tenía razón. Es una venta de drogas, algo que yo ya sabía desde el principio.
— Pensé que habías dicho quinientos... —se queja uno de los hombres con un fajo de billetes en la mano.
— ¿Eso dije? —ríe el otro —. Debiste escuchar mal. Si lo quieres serán ochocientos.
Molesto e indignado, el hombre de aspecto desaliñado comienza a rebuscar en sus bolsillos de forma desesperada intentando encontrar el dinero que le falta. De repente, el vendedor se queda mirando a la persona objeto de mi curiosidad.
— Llevas toda la noche ahí parado mirándome fijamente. ¿Cuál es tu puto problema? ¿Tengo monos en la cara o qué? —su voz se eleva y da un paso amenazador hacia él.
El hombre de aura oscura, como esperaba, no responde. En completo silencio lo atraviesa con la mirada incrementando así su ira. Súbitamente, el vendedor saca un arma de detrás de su espalda y lo apunta con ella.
Mis ojos se abren con sorpresa y mi corazón se acelera. No por miedo. Oh, no. Emoción es lo que recorre mis venas mientras me encaramo sobre el borde para no perder detalle alguno.
Él no se mueve ni un milímetro. Es como si tener un arma apuntando a su cabeza no le asustase en lo más mínimo.
— ¡Wow, wow! —exclama nervioso el hombre que trataba de buscar más dinero en su abrigo. El fajo de billetes cae al suelo y da varios pasos atrás asustado —. ¿Por qué no nos calmamos todos un poco? No hay porque ponerse así.
— Me relajaré cuando tu amigo deje de mirarme como lo está haciendo —agarra el arma firmemente entre sus manos.
— ¿Amigo? —exclama confundido —. Pensé que estaba contigo...
Entonces, se hace el silencio porque en ese momento se dan cuenta de ninguno de los dos conoce al hombre que está con ellos en el estrecho callejón. Un desconocido silencioso de aspecto siniestro parado a pocos pasos. El tiempo parece detenerse durante ese breve momento de incertidumbre, pero, de forma abrupta, se descongela y el infierno se desata. El vendedor abre los ojos entrando en pánico y su dedo se desliza sobre el gatillo. Al escuchar el disparo, el hombre que intentaba comprar algo de droga se lanza al suelo y con movimientos acelerados trata de juntar todo su dinero para largarse lo más rápido posible.
Mientras todo esto sucede, mantengo mis ojos sobre ese hombre, el que desde hace varios días no puedo dejar de mirar. Con facilidad esquiva el disparo, inclinándose hacia un lado, mientras saca las manos de los bolsillos y se lanza hacia delante. Con movimientos fluidos desarma a su atacante y lo golpea duro en el estómago. Éste cae sobre sus rodillas y, tras una certera patada en su torso, se desploma en el suelo. Se gira rápido y atrapa al otro hombre, que sujetando con dificultad el dinero entre sus brazos, intenta escapar con desesperación. Él lo coge del cuello de su abrigo y lo lanza fuertemente contra la pared. El sonido de su cabeza golpeando el muro me sacude como si hubiese sido la mía propia. Inconsciente se desliza hasta el suelo.
Hay silencio de nuevo en el estrecho callejón a mis pies.
— Jo-der —susurro.
Eso ha sido bastante impresionante. Sus brazos están separados y sus manos todavía convertidas en puños mientras recupera el aliento. A continuación, saca un teléfono móvil de su bolsillo y realiza una llamada. Contengo la respiración al escuchar por primera vez su profunda voz.
— Sí, aquí Kane Velkan—responde de forma breve y en mi mente se repite su nombre como si quisiese dejarlo grabado para no olvidarlo —. Tengo al vendedor y a uno de sus compradores .... ¿Vivos? Claro, aunque deberíais avisar a una ambulancia...
Él murmura la dirección del callejón y finaliza la llamada. Sí... supongo que llamar a una ambulancia es lo que se debe hacer, incluso después de darle una paliza a alguien, cuando eres un agente de policía.
De repente, capto algo por el rabillo del ojo. Un leve destello que me alerta de que algo no va bien. Al girar la cabeza, mi corazón se detiene durante unos segundos pues el vendedor no parece estar tan fuera de juego como aparentaba y ha conseguido recuperar su arma. Apuntando al agente Kane, que ajeno a lo que ocurre le da la espalda, se dispone a disparar.
No sé por qué narices hago lo siguiente. Mi cerebro se queda en blanco y, antes de darme cuenta, salto por el borde de la alta azotea.
Continuara..');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 11, 'Capitulo 3', 'C3 Mi padre siempre dice que hay dos tipos de personas en este mundo: aquellos que vuelan alto y aquellos que se estrellan miserablemente contra el suelo. Sí, demasiado extremista para mi gusto. Yo prefiero pararme en lo más alto y disfrutar del paisaje a mis pies.
— ¿Quién es? —pregunta mi joven amigo Jay encaramándose sobre el borde de la alta azotea.
— ¿Qué? —murmuro distraída mirando hacia abajo.
Él resopla.
— ¿Quién es el hombre al que no has dejado de mirar ni un solo segundo? Ese tío de allí abajo.
Sobre nuestras cabezas, las estrellas brillan en la noche. Apoyo mi barbilla encima de mi mano y me inclino hacia delante intentando escuchar lo que los tres hombres en el estrecho callejón bajo nosotros están diciendo. Tarea difícil con Jay  incapaz de mantener el pico cerrado y los varios metros de altura que nos separan.
— Nadie importante —respondo todavía sin prestarle demasiada atención.
— Sí, claro —resopla cruzándose de brazos sobre el borde —. ¿Y qué hay de Falcon?
— ¿Quién? —finjo no conocer el nombre mientras mi interior se retuerce con odio sólo al pensar en su estúpida cara.
— Tu prometido
Doy un fuerte golpe sobre el muro con las palmas de mis manos y me giro para atravesarlo con la mirada. Sus ojos de color azul increíblemente claro se abren con sorpresa mientras da un paso atrás al ver mi expresión. Con su piel pálida y sus largos mechones rubio platino podría parecer un ángel.
— Sólo porque mi padre así lo haya decidido, no quiere decir que vaya a pasar. Me iré cuando sea el momento adecuado.
La expresión de Jay se suaviza.
— Nos iremos —me recuerda él.
Mi corazón se ablanda al escucharle y sonrío ligeramente. Jay sabe desde hace tiempo cuales han sido mis planes. Siempre he querido marcharme de esta ciudad y en el mismísimo instante en el que mi padre me informó de lo que tenía pensado para mí, tomé mi decisión. Jay jamás me dejaría marcharme por mi cuenta, así que en seguida se prestó a acompañarme.
Asiento y, después, vuelvo a apoyarme sobre el borde de la azotea para continuar mirando hacia el callejón. Jay me imita.
— En serio, Red — cuando dice mi nombre, su voz parece adquirir un tono más suave y melódico —. ¿Qué tiene de interesante?
La suave luz amarillenta de la única farola que ilumina parcialmente el estrecho callejón parpadea en ese momento. Todo se vuelve negro durante un segundo y, después, vuelve a encenderse. Los tres hombres forman un círculo cerrado mientras dos de ellos hablan. Mi visión apenas los registra pues soy incapaz de apartar los ojos del desconocido silencioso que parece haber atrapado mi atención por completo. Llevo varías noches siguiéndole desde las alturas como si mi curiosidad no pudiese tener suficiente de él.
— Tiene el típico aspecto de vampiro siniestro —se burla Jay a mi lado. Le lanzo una mala mirada, pero en el fondo tiene razón. Lleva puesta una chaqueta negra de cuello alto, también sus pantalones y zapatos son oscuros casi como si se quisiese fundirse en la noche. Su piel de tonalidad clara destaca aún más bajo su corto cabello negro. Su postura es recta, con las manos metidas en los bolsillos y actitud silenciosa, mientras aguarda frente a los otros hombres. Envuelto en una aura oscura y distante se asemeja a una de las criaturas con las que Jay lo ha comparado —. Además, tiene pinta de ser una mala persona. ¿Es eso una venta de drogas?
— Es tarde —lo interrumpo, de repente —. ¿No ha pasado ya tu hora de ir a la cama?
— ¡Tengo diecisiete años! —exclama él con indignación.
— ¿Ya? —finjo no saberlo —. Pareces un niño de trece.
Siempre ha tenido un aspecto inocente que le hace parecer mucho más joven de lo que realmente es. Cualquiera que lo mirase lo confundiría con un niño con demasiada facilidad.
— ¡Maldita sea, Red! —luce realmente enfadado mientras intento contener la risa —. ¿Sabes qué? Me voy.
Jay se aleja del borde dando largas zancadas.
— Lo siento —me disculpo siendo incapaz de contener mi diversión.
Él se detiene. Cuando se gira y me mira, ya no parece enfadado por mi broma. En su lugar, su rostro refleja preocupación.
— No vuelvas tarde, ¿vale? — me remuevo incómoda al escuchar el miedo en su voz.
Es como si temiese que podría desaparecer sin decírselo. Algo que jamás haría.
— Sólo estaré aquí unos minutos más —le prometo perdiendo las ganas de reír.
Él asiente.
— Recuerda no llamar la atención —advierte elevando una ceja antes de marcharse.
— ¡Lo intentaré!
Me despido con un gesto de mi mano y, después, Jay se ha ido. Suspiro volviendo a mi sitio junto al borde de la azotea. Los hombres en el callejón ahora discuten. Mi amigo tenía razón. Es una venta de drogas, algo que yo ya sabía desde el principio.
— Pensé que habías dicho quinientos... —se queja uno de los hombres con un fajo de billetes en la mano.
— ¿Eso dije? —ríe el otro —. Debiste escuchar mal. Si lo quieres serán ochocientos.
Molesto e indignado, el hombre de aspecto desaliñado comienza a rebuscar en sus bolsillos de forma desesperada intentando encontrar el dinero que le falta. De repente, el vendedor se queda mirando a la persona objeto de mi curiosidad.
— Llevas toda la noche ahí parado mirándome fijamente. ¿Cuál es tu puto problema? ¿Tengo monos en la cara o qué? —su voz se eleva y da un paso amenazador hacia él.
El hombre de aura oscura, como esperaba, no responde. En completo silencio lo atraviesa con la mirada incrementando así su ira. Súbitamente, el vendedor saca un arma de detrás de su espalda y lo apunta con ella.
Mis ojos se abren con sorpresa y mi corazón se acelera. No por miedo. Oh, no. Emoción es lo que recorre mis venas mientras me encaramo sobre el borde para no perder detalle alguno.
Él no se mueve ni un milímetro. Es como si tener un arma apuntando a su cabeza no le asustase en lo más mínimo.
— ¡Wow, wow! —exclama nervioso el hombre que trataba de buscar más dinero en su abrigo. El fajo de billetes cae al suelo y da varios pasos atrás asustado —. ¿Por qué no nos calmamos todos un poco? No hay porque ponerse así.
— Me relajaré cuando tu amigo deje de mirarme como lo está haciendo —agarra el arma firmemente entre sus manos.
— ¿Amigo? —exclama confundido —. Pensé que estaba contigo...
Entonces, se hace el silencio porque en ese momento se dan cuenta de ninguno de los dos conoce al hombre que está con ellos en el estrecho callejón. Un desconocido silencioso de aspecto siniestro parado a pocos pasos. El tiempo parece detenerse durante ese breve momento de incertidumbre, pero, de forma abrupta, se descongela y el infierno se desata. El vendedor abre los ojos entrando en pánico y su dedo se desliza sobre el gatillo. Al escuchar el disparo, el hombre que intentaba comprar algo de droga se lanza al suelo y con movimientos acelerados trata de juntar todo su dinero para largarse lo más rápido posible.
Mientras todo esto sucede, mantengo mis ojos sobre ese hombre, el que desde hace varios días no puedo dejar de mirar. Con facilidad esquiva el disparo, inclinándose hacia un lado, mientras saca las manos de los bolsillos y se lanza hacia delante. Con movimientos fluidos desarma a su atacante y lo golpea duro en el estómago. Éste cae sobre sus rodillas y, tras una certera patada en su torso, se desploma en el suelo. Se gira rápido y atrapa al otro hombre, que sujetando con dificultad el dinero entre sus brazos, intenta escapar con desesperación. Él lo coge del cuello de su abrigo y lo lanza fuertemente contra la pared. El sonido de su cabeza golpeando el muro me sacude como si hubiese sido la mía propia. Inconsciente se desliza hasta el suelo.
Hay silencio de nuevo en el estrecho callejón a mis pies.
— Jo-der —susurro.
Eso ha sido bastante impresionante. Sus brazos están separados y sus manos todavía convertidas en puños mientras recupera el aliento. A continuación, saca un teléfono móvil de su bolsillo y realiza una llamada. Contengo la respiración al escuchar por primera vez su profunda voz.
— Sí, aquí Kane Velkan—responde de forma breve y en mi mente se repite su nombre como si quisiese dejarlo grabado para no olvidarlo —. Tengo al vendedor y a uno de sus compradores .... ¿Vivos? Claro, aunque deberíais avisar a una ambulancia...
Él murmura la dirección del callejón y finaliza la llamada. Sí... supongo que llamar a una ambulancia es lo que se debe hacer, incluso después de darle una paliza a alguien, cuando eres un agente de policía.
De repente, capto algo por el rabillo del ojo. Un leve destello que me alerta de que algo no va bien. Al girar la cabeza, mi corazón se detiene durante unos segundos pues el vendedor no parece estar tan fuera de juego como aparentaba y ha conseguido recuperar su arma. Apuntando al agente Kane, que ajeno a lo que ocurre le da la espalda, se dispone a disparar.
No sé por qué narices hago lo siguiente. Mi cerebro se queda en blanco y, antes de darme cuenta, salto por el borde de la alta azotea.
Continuara..');

-- LIBRO 12
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 12, 'Capitulo 1', 'C1 Deudas y deudas era la palabra que se repetía en esa fría y oscura habitación un hombre miraba preocupado una hoja en sus manos y a la vez temblaba sabía que tal vez este era su último día en la tierra y no quería dejar a sus hijos solos pero que podía hacer? Tenia una deuda muy grande que solo se podía pagar con la muerte o con millones de pesos.
-Entonces Carlos? El dinero o te mueres!-Dice un hombre alto moreno claro con un cigarrillo en la boca, hinalaba y soplaba el humo a la cara del hombre sentado-Carlos?
-Yo trataré de conseguir el dinero pero deme una sola oportunidad le prometo no defraudarlo!-El hombre casi lloraba por lo desesperado que estaba.
-Sabes cuántos idiotas me han dicho eso! Miles y miles he matado con esto que vez en la mesa-Dice el hombre apuntando a una pistola dorada que estaba cargada-Podria descargarla en tu cabeza en este momento pero está bien te daré solo 48 horas.
Los ojos del hombre se iluminan y da las gracias muchas veces, el hombre solo rueda los ojos y lo deja libre.
El hombre se dirige corriendo a las calles de la ciudad hasta llegar a un pequeño café.
-Hija ya has trabajado demasiado vete a descansar yo me haré cargo-Le dice a una joven mientras limpiaba las mesas del café.
-Papá sabes que necesitamos el dinero Louis ha estado muy enfermo y sus medicamentos son muy caros.
-Lo se hija los medicamentos de tus hermano son muy costosos pero su leucemia empeora cada día más-Carlos comienza a llorar por su desesperación al no tener dinero para los medicamentos de su hijo y para pagar la deuda tan grande que tiene-Trato de buscar soluciones pero no las encuentro si tan solo Carolina estuviera aquí....
-Ey tranquilo papá se que mi mamá desde el cielo está orgullosa de ti por ser un gran padre y sacarnos adelante.
-Eres tan linda hija mía igual a tu madre.
Padre e hija se dan un fuerte abrazo y después cierran el café para irse a su casa, era un día lluvioso y no tardó en caer un par de gotas ambos se apresuraron y al llegar un pequeño niño miraba la televisión.
-Hola mi pequeño principe-Dice la hermana mayor dándole un abrazo y un beso en la mejilla.
-Hola Estefy los extrañe mucho hasta cuándo podré ir a trabajar contigo.
-Hasta que mejores hijo mientras tanto tu debes es reposar y el de nosotros consentirte mucho-Dice el padre dándole un abrazo a su hijo.
Louis es un pequeño de 6 años con leucemia su familia ha echo todo lo posible por qué salga adelante sus medicamentos son muy costos lo que ha provocado que su hermana no estudiará la universidad y solo se dedicada al trabajo de la cafetería.
Solían ser una familia con estabilidad económica estable pero su padre callo en quiebra y su madre enfermo gastaron todo su dinero en tratamientos para poder salvarla, tristemente no funcionó y tiempo después el pequeño Louis enfermo, eran tiempos muy difíciles para la familia.
-Ya acosté a Louis y ya tomó sus medicamentos mañana yo lo llevaré al doctor no te preocupes papá.
-Gracias hija eres una gran persona.
......
Estefanía llevo a su hermano a la clínica para una revisión, nerviosamente estaba en la sala de espera mientras esperaba a su hermano.
-Familiares de Louis!-Dice un doctor con una tabla de hojas en la mano.
-Soy yo, cómo está mi hermano.
-Señorita tengo que serle sincero.
-Digame por favor.
-Los medicamentos no están funcionando la leucemia de Louis es cada vez más avanzada y solo nos queda probar otro tratamiento pero sería más costoso-Dice el doctor.
-Mas costoso? Pero si apenas podemos pagar este tratamiento sería más complicado conseguir el dinero.
-Si fuera por mi créame que no le cobraría señorita, solo queda esperar un milagro.
-En dónde está mi hermano?
-Esta en la habitación 60 debe dejarlo aquí su estado de salud no es bueno y no es recomendable que se lo lleven.
-Bueno está bien, gracias doctor.
El doctor asiente y Estefanía derrama lágrimas de tristeza, cómo es posible que su pequeño hermano esté pasando por todo esto, si tan solo tuviera una solución a su problema la tomaría sin pensarlo dos veces con tal de ver a su hermano corriendo y jugando como lo Solía hacer antes.
Estefanía sube hasta llegar a la habitación de su hermano y antes de entrar derrama un par de lágrimas más y después las limpia rápidamente, al entrar ve a su hermano recostado en una cama jugando con un oso de peluche.
-Hola mi príncipe.
-Hola Estefy estoy aburrido quiero ir a casa ya nos podemos ir?
-No podemos llevarte a casa no por el momento los doctores quieren hacerte más pruebas para que te mejores muy muy pronto.
-Pero quiero estar contigo y con papá.
Estefanía no contiene más las lágrimas y llora, rápidamente abraza a su hermano y le da un beso en la cabeza.
-Te prometo que te visitaré cada vez que pueda, solo prometeme que serás muy fuerte y le echarás muchas ganas.
-Te lo prometo le echaré muchas ganas.
-Le llamaré a papá para que venga a cuidarte si?
El pequeño asiente y Estefanía llama a su papá para que venga a cuidar a su hermano, después de que llega Estefanía sale del hospital para ir a su casa a descansar un poco pero al cruzar la calle una camioneta se interpone en su camino, dos hombres de bajan y tapan su boca y nariz haciendo que se desmaye.
.......
Poco a poco Estefanía habré los ojos y se encuentra acostada en una cómoda cama.
-Hola!? Hay alguien aquí!
Desesperadamente empieza a tocar la puerta por dentro con la esperanza de que alguien le abra pero no hay respuesta.
-Mierda! En qué estoy metida ahora.
De pronto la puerta se abre y entra un hombre alto y joven como de 24 años traía un maletín en sus manos.
+ Poco a poco mi vista se fue aclarando y desperté en una lujosa habitación con muchas decoraciones doradas recostada en una cómoda y acolchonada cama mire a mi alrededor y no estaba atada así que tenía la oportunidad de escapar, toque y toque la puerta fuertemente y nadie abrió minutos después se abre.
Entra un hombre alto moreno claro con un maletín negro en sus manos se para junto a mi y me sonríe.
–Veo que ya despertaste–Dice sin dejar de mirarme.
–¡Te exijo en este momento que me digas que hago aquí!
–Primero que nada soy Maximiliano y si te traje aquí es para salvarte.
–No entiendo de que hablas salvarme de que?
–Se que tú vida no ha sido fácil.
Solo baje la mirada tenía toda la razón mi vida no ha sido nada fácil desde que mi madre murió y muchos problemas más se acomularon.
–Y por eso me secuestras!?
–No es un secuestro solo quiero hablar contigo.
–Bien te escucho.
–Tu padre tiene un deuda de millones de pesos con un Mafioso y por lo que me enteré lo quieren asesinar y no solo a él a la familia completa.
No podía creer lo que escuchaba, mi padre enserio mi padre tenía esa deuda y no me dijo nada.
–Tambien se que tienes un hermano menor enfermo de leucemia y su tratamiento ahora es más costoso.
–Como sabes todo eso!? Quién rayos eres!
–Eso no importa, desde que te mire me pareciste hermosa la mujer mas hermosa que he mirado y no he podido dejar de pensar en ti desde que te vi en ese café.
Esto es una broma acaso? Primero me secuestra y después me dice que está enamorado de mi.
–Mira no me interesa si estás enamorado de mi o no lo único que quiero es que me dejes ir a casa y listo.
–Tengo la solución a tus problemas.
Me quedé pensando un momento que tipo de solución tendrá? No quiero que maten a mi padre por esa deuda tengo que buscar la manera de salvarlo.
–Y cuál es tu fabulosa solución?
–Se mi esposa.
Y este quien se cree para decirme que la solución es ser su esposa, lo único que hice fue empezar a tocar la puerta desesperadamente para pedir ayuda.
–Nadie te escuchará y si te escuchan lo ignoraran.
–Estas loco si piensas que me casare contigo para solucionar mis problemas!
–Bien está bien pero piensa en tu hermano su tratamiento es muy costoso ni reuniendo todo el dinero que ganas en el trabajo lo ibas a pagar oh piensa en tu padre tiene solo 48 horas para pagar oh si no lo mataran no solo a él si no a sus hijos.
No sé que hacer me encuentro en una situación difícil no quiero que maten a mi padre pero tampoco quiero casarme con un desconocido.
–Es un chantaje no?
–No lo es.
–Entonces por qué quieres que sea tu esposa.
–Sere sincero contigo yo soy el encargado de todo esto digamos que el Jefe para que me entiendas al casarte conmigo tienes todas las facilidades conmigo y una estabilidad económica muy alta.
–Y cómo estoy tan segura que cumplirás tu palabra.
–Tendremos un contrato por un año después podrás hacer tu vida como quieras.
–No se que decir déjame pensarlo.
–No hay mucho que pensar querida.
Tenia que tomar una decisión y la correcta no quería que mi hermano y mi padre corran peligro, si tengo que sacrificarme por ellos lo haré y eso es justo lo que tengo que hacer por el bien de todos.
–Esta bien acepto casarme contigo.
Continuara..');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 12, 'Capitulo 2', 'C2 Deudas y deudas era la palabra que se repetía en esa fría y oscura habitación un hombre miraba preocupado una hoja en sus manos y a la vez temblaba sabía que tal vez este era su último día en la tierra y no quería dejar a sus hijos solos pero que podía hacer? Tenia una deuda muy grande que solo se podía pagar con la muerte o con millones de pesos.
-Entonces Carlos? El dinero o te mueres!-Dice un hombre alto moreno claro con un cigarrillo en la boca, hinalaba y soplaba el humo a la cara del hombre sentado-Carlos?
-Yo trataré de conseguir el dinero pero deme una sola oportunidad le prometo no defraudarlo!-El hombre casi lloraba por lo desesperado que estaba.
-Sabes cuántos idiotas me han dicho eso! Miles y miles he matado con esto que vez en la mesa-Dice el hombre apuntando a una pistola dorada que estaba cargada-Podria descargarla en tu cabeza en este momento pero está bien te daré solo 48 horas.
Los ojos del hombre se iluminan y da las gracias muchas veces, el hombre solo rueda los ojos y lo deja libre.
El hombre se dirige corriendo a las calles de la ciudad hasta llegar a un pequeño café.
-Hija ya has trabajado demasiado vete a descansar yo me haré cargo-Le dice a una joven mientras limpiaba las mesas del café.
-Papá sabes que necesitamos el dinero Louis ha estado muy enfermo y sus medicamentos son muy caros.
-Lo se hija los medicamentos de tus hermano son muy costosos pero su leucemia empeora cada día más-Carlos comienza a llorar por su desesperación al no tener dinero para los medicamentos de su hijo y para pagar la deuda tan grande que tiene-Trato de buscar soluciones pero no las encuentro si tan solo Carolina estuviera aquí....
-Ey tranquilo papá se que mi mamá desde el cielo está orgullosa de ti por ser un gran padre y sacarnos adelante.
-Eres tan linda hija mía igual a tu madre.
Padre e hija se dan un fuerte abrazo y después cierran el café para irse a su casa, era un día lluvioso y no tardó en caer un par de gotas ambos se apresuraron y al llegar un pequeño niño miraba la televisión.
-Hola mi pequeño principe-Dice la hermana mayor dándole un abrazo y un beso en la mejilla.
-Hola Estefy los extrañe mucho hasta cuándo podré ir a trabajar contigo.
-Hasta que mejores hijo mientras tanto tu debes es reposar y el de nosotros consentirte mucho-Dice el padre dándole un abrazo a su hijo.
Louis es un pequeño de 6 años con leucemia su familia ha echo todo lo posible por qué salga adelante sus medicamentos son muy costos lo que ha provocado que su hermana no estudiará la universidad y solo se dedicada al trabajo de la cafetería.
Solían ser una familia con estabilidad económica estable pero su padre callo en quiebra y su madre enfermo gastaron todo su dinero en tratamientos para poder salvarla, tristemente no funcionó y tiempo después el pequeño Louis enfermo, eran tiempos muy difíciles para la familia.
-Ya acosté a Louis y ya tomó sus medicamentos mañana yo lo llevaré al doctor no te preocupes papá.
-Gracias hija eres una gran persona.
......
Estefanía llevo a su hermano a la clínica para una revisión, nerviosamente estaba en la sala de espera mientras esperaba a su hermano.
-Familiares de Louis!-Dice un doctor con una tabla de hojas en la mano.
-Soy yo, cómo está mi hermano.
-Señorita tengo que serle sincero.
-Digame por favor.
-Los medicamentos no están funcionando la leucemia de Louis es cada vez más avanzada y solo nos queda probar otro tratamiento pero sería más costoso-Dice el doctor.
-Mas costoso? Pero si apenas podemos pagar este tratamiento sería más complicado conseguir el dinero.
-Si fuera por mi créame que no le cobraría señorita, solo queda esperar un milagro.
-En dónde está mi hermano?
-Esta en la habitación 60 debe dejarlo aquí su estado de salud no es bueno y no es recomendable que se lo lleven.
-Bueno está bien, gracias doctor.
El doctor asiente y Estefanía derrama lágrimas de tristeza, cómo es posible que su pequeño hermano esté pasando por todo esto, si tan solo tuviera una solución a su problema la tomaría sin pensarlo dos veces con tal de ver a su hermano corriendo y jugando como lo Solía hacer antes.
Estefanía sube hasta llegar a la habitación de su hermano y antes de entrar derrama un par de lágrimas más y después las limpia rápidamente, al entrar ve a su hermano recostado en una cama jugando con un oso de peluche.
-Hola mi príncipe.
-Hola Estefy estoy aburrido quiero ir a casa ya nos podemos ir?
-No podemos llevarte a casa no por el momento los doctores quieren hacerte más pruebas para que te mejores muy muy pronto.
-Pero quiero estar contigo y con papá.
Estefanía no contiene más las lágrimas y llora, rápidamente abraza a su hermano y le da un beso en la cabeza.
-Te prometo que te visitaré cada vez que pueda, solo prometeme que serás muy fuerte y le echarás muchas ganas.
-Te lo prometo le echaré muchas ganas.
-Le llamaré a papá para que venga a cuidarte si?
El pequeño asiente y Estefanía llama a su papá para que venga a cuidar a su hermano, después de que llega Estefanía sale del hospital para ir a su casa a descansar un poco pero al cruzar la calle una camioneta se interpone en su camino, dos hombres de bajan y tapan su boca y nariz haciendo que se desmaye.
.......
Poco a poco Estefanía habré los ojos y se encuentra acostada en una cómoda cama.
-Hola!? Hay alguien aquí!
Desesperadamente empieza a tocar la puerta por dentro con la esperanza de que alguien le abra pero no hay respuesta.
-Mierda! En qué estoy metida ahora.
De pronto la puerta se abre y entra un hombre alto y joven como de 24 años traía un maletín en sus manos.
+ Poco a poco mi vista se fue aclarando y desperté en una lujosa habitación con muchas decoraciones doradas recostada en una cómoda y acolchonada cama mire a mi alrededor y no estaba atada así que tenía la oportunidad de escapar, toque y toque la puerta fuertemente y nadie abrió minutos después se abre.
Entra un hombre alto moreno claro con un maletín negro en sus manos se para junto a mi y me sonríe.
–Veo que ya despertaste–Dice sin dejar de mirarme.
–¡Te exijo en este momento que me digas que hago aquí!
–Primero que nada soy Maximiliano y si te traje aquí es para salvarte.
–No entiendo de que hablas salvarme de que?
–Se que tú vida no ha sido fácil.
Solo baje la mirada tenía toda la razón mi vida no ha sido nada fácil desde que mi madre murió y muchos problemas más se acomularon.
–Y por eso me secuestras!?
–No es un secuestro solo quiero hablar contigo.
–Bien te escucho.
–Tu padre tiene un deuda de millones de pesos con un Mafioso y por lo que me enteré lo quieren asesinar y no solo a él a la familia completa.
No podía creer lo que escuchaba, mi padre enserio mi padre tenía esa deuda y no me dijo nada.
–Tambien se que tienes un hermano menor enfermo de leucemia y su tratamiento ahora es más costoso.
–Como sabes todo eso!? Quién rayos eres!
–Eso no importa, desde que te mire me pareciste hermosa la mujer mas hermosa que he mirado y no he podido dejar de pensar en ti desde que te vi en ese café.
Esto es una broma acaso? Primero me secuestra y después me dice que está enamorado de mi.
–Mira no me interesa si estás enamorado de mi o no lo único que quiero es que me dejes ir a casa y listo.
–Tengo la solución a tus problemas.
Me quedé pensando un momento que tipo de solución tendrá? No quiero que maten a mi padre por esa deuda tengo que buscar la manera de salvarlo.
–Y cuál es tu fabulosa solución?
–Se mi esposa.
Y este quien se cree para decirme que la solución es ser su esposa, lo único que hice fue empezar a tocar la puerta desesperadamente para pedir ayuda.
–Nadie te escuchará y si te escuchan lo ignoraran.
–Estas loco si piensas que me casare contigo para solucionar mis problemas!
–Bien está bien pero piensa en tu hermano su tratamiento es muy costoso ni reuniendo todo el dinero que ganas en el trabajo lo ibas a pagar oh piensa en tu padre tiene solo 48 horas para pagar oh si no lo mataran no solo a él si no a sus hijos.
No sé que hacer me encuentro en una situación difícil no quiero que maten a mi padre pero tampoco quiero casarme con un desconocido.
–Es un chantaje no?
–No lo es.
–Entonces por qué quieres que sea tu esposa.
–Sere sincero contigo yo soy el encargado de todo esto digamos que el Jefe para que me entiendas al casarte conmigo tienes todas las facilidades conmigo y una estabilidad económica muy alta.
–Y cómo estoy tan segura que cumplirás tu palabra.
–Tendremos un contrato por un año después podrás hacer tu vida como quieras.
–No se que decir déjame pensarlo.
–No hay mucho que pensar querida.
Tenia que tomar una decisión y la correcta no quería que mi hermano y mi padre corran peligro, si tengo que sacrificarme por ellos lo haré y eso es justo lo que tengo que hacer por el bien de todos.
–Esta bien acepto casarme contigo.
Continuara..');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 12, 'Capitulo 3', 'C3 Deudas y deudas era la palabra que se repetía en esa fría y oscura habitación un hombre miraba preocupado una hoja en sus manos y a la vez temblaba sabía que tal vez este era su último día en la tierra y no quería dejar a sus hijos solos pero que podía hacer? Tenia una deuda muy grande que solo se podía pagar con la muerte o con millones de pesos.
-Entonces Carlos? El dinero o te mueres!-Dice un hombre alto moreno claro con un cigarrillo en la boca, hinalaba y soplaba el humo a la cara del hombre sentado-Carlos?
-Yo trataré de conseguir el dinero pero deme una sola oportunidad le prometo no defraudarlo!-El hombre casi lloraba por lo desesperado que estaba.
-Sabes cuántos idiotas me han dicho eso! Miles y miles he matado con esto que vez en la mesa-Dice el hombre apuntando a una pistola dorada que estaba cargada-Podria descargarla en tu cabeza en este momento pero está bien te daré solo 48 horas.
Los ojos del hombre se iluminan y da las gracias muchas veces, el hombre solo rueda los ojos y lo deja libre.
El hombre se dirige corriendo a las calles de la ciudad hasta llegar a un pequeño café.
-Hija ya has trabajado demasiado vete a descansar yo me haré cargo-Le dice a una joven mientras limpiaba las mesas del café.
-Papá sabes que necesitamos el dinero Louis ha estado muy enfermo y sus medicamentos son muy caros.
-Lo se hija los medicamentos de tus hermano son muy costosos pero su leucemia empeora cada día más-Carlos comienza a llorar por su desesperación al no tener dinero para los medicamentos de su hijo y para pagar la deuda tan grande que tiene-Trato de buscar soluciones pero no las encuentro si tan solo Carolina estuviera aquí....
-Ey tranquilo papá se que mi mamá desde el cielo está orgullosa de ti por ser un gran padre y sacarnos adelante.
-Eres tan linda hija mía igual a tu madre.
Padre e hija se dan un fuerte abrazo y después cierran el café para irse a su casa, era un día lluvioso y no tardó en caer un par de gotas ambos se apresuraron y al llegar un pequeño niño miraba la televisión.
-Hola mi pequeño principe-Dice la hermana mayor dándole un abrazo y un beso en la mejilla.
-Hola Estefy los extrañe mucho hasta cuándo podré ir a trabajar contigo.
-Hasta que mejores hijo mientras tanto tu debes es reposar y el de nosotros consentirte mucho-Dice el padre dándole un abrazo a su hijo.
Louis es un pequeño de 6 años con leucemia su familia ha echo todo lo posible por qué salga adelante sus medicamentos son muy costos lo que ha provocado que su hermana no estudiará la universidad y solo se dedicada al trabajo de la cafetería.
Solían ser una familia con estabilidad económica estable pero su padre callo en quiebra y su madre enfermo gastaron todo su dinero en tratamientos para poder salvarla, tristemente no funcionó y tiempo después el pequeño Louis enfermo, eran tiempos muy difíciles para la familia.
-Ya acosté a Louis y ya tomó sus medicamentos mañana yo lo llevaré al doctor no te preocupes papá.
-Gracias hija eres una gran persona.
......
Estefanía llevo a su hermano a la clínica para una revisión, nerviosamente estaba en la sala de espera mientras esperaba a su hermano.
-Familiares de Louis!-Dice un doctor con una tabla de hojas en la mano.
-Soy yo, cómo está mi hermano.
-Señorita tengo que serle sincero.
-Digame por favor.
-Los medicamentos no están funcionando la leucemia de Louis es cada vez más avanzada y solo nos queda probar otro tratamiento pero sería más costoso-Dice el doctor.
-Mas costoso? Pero si apenas podemos pagar este tratamiento sería más complicado conseguir el dinero.
-Si fuera por mi créame que no le cobraría señorita, solo queda esperar un milagro.
-En dónde está mi hermano?
-Esta en la habitación 60 debe dejarlo aquí su estado de salud no es bueno y no es recomendable que se lo lleven.
-Bueno está bien, gracias doctor.
El doctor asiente y Estefanía derrama lágrimas de tristeza, cómo es posible que su pequeño hermano esté pasando por todo esto, si tan solo tuviera una solución a su problema la tomaría sin pensarlo dos veces con tal de ver a su hermano corriendo y jugando como lo Solía hacer antes.
Estefanía sube hasta llegar a la habitación de su hermano y antes de entrar derrama un par de lágrimas más y después las limpia rápidamente, al entrar ve a su hermano recostado en una cama jugando con un oso de peluche.
-Hola mi príncipe.
-Hola Estefy estoy aburrido quiero ir a casa ya nos podemos ir?
-No podemos llevarte a casa no por el momento los doctores quieren hacerte más pruebas para que te mejores muy muy pronto.
-Pero quiero estar contigo y con papá.
Estefanía no contiene más las lágrimas y llora, rápidamente abraza a su hermano y le da un beso en la cabeza.
-Te prometo que te visitaré cada vez que pueda, solo prometeme que serás muy fuerte y le echarás muchas ganas.
-Te lo prometo le echaré muchas ganas.
-Le llamaré a papá para que venga a cuidarte si?
El pequeño asiente y Estefanía llama a su papá para que venga a cuidar a su hermano, después de que llega Estefanía sale del hospital para ir a su casa a descansar un poco pero al cruzar la calle una camioneta se interpone en su camino, dos hombres de bajan y tapan su boca y nariz haciendo que se desmaye.
.......
Poco a poco Estefanía habré los ojos y se encuentra acostada en una cómoda cama.
-Hola!? Hay alguien aquí!
Desesperadamente empieza a tocar la puerta por dentro con la esperanza de que alguien le abra pero no hay respuesta.
-Mierda! En qué estoy metida ahora.
De pronto la puerta se abre y entra un hombre alto y joven como de 24 años traía un maletín en sus manos.
+ Poco a poco mi vista se fue aclarando y desperté en una lujosa habitación con muchas decoraciones doradas recostada en una cómoda y acolchonada cama mire a mi alrededor y no estaba atada así que tenía la oportunidad de escapar, toque y toque la puerta fuertemente y nadie abrió minutos después se abre.
Entra un hombre alto moreno claro con un maletín negro en sus manos se para junto a mi y me sonríe.
–Veo que ya despertaste–Dice sin dejar de mirarme.
–¡Te exijo en este momento que me digas que hago aquí!
–Primero que nada soy Maximiliano y si te traje aquí es para salvarte.
–No entiendo de que hablas salvarme de que?
–Se que tú vida no ha sido fácil.
Solo baje la mirada tenía toda la razón mi vida no ha sido nada fácil desde que mi madre murió y muchos problemas más se acomularon.
–Y por eso me secuestras!?
–No es un secuestro solo quiero hablar contigo.
–Bien te escucho.
–Tu padre tiene un deuda de millones de pesos con un Mafioso y por lo que me enteré lo quieren asesinar y no solo a él a la familia completa.
No podía creer lo que escuchaba, mi padre enserio mi padre tenía esa deuda y no me dijo nada.
–Tambien se que tienes un hermano menor enfermo de leucemia y su tratamiento ahora es más costoso.
–Como sabes todo eso!? Quién rayos eres!
–Eso no importa, desde que te mire me pareciste hermosa la mujer mas hermosa que he mirado y no he podido dejar de pensar en ti desde que te vi en ese café.
Esto es una broma acaso? Primero me secuestra y después me dice que está enamorado de mi.
–Mira no me interesa si estás enamorado de mi o no lo único que quiero es que me dejes ir a casa y listo.
–Tengo la solución a tus problemas.
Me quedé pensando un momento que tipo de solución tendrá? No quiero que maten a mi padre por esa deuda tengo que buscar la manera de salvarlo.
–Y cuál es tu fabulosa solución?
–Se mi esposa.
Y este quien se cree para decirme que la solución es ser su esposa, lo único que hice fue empezar a tocar la puerta desesperadamente para pedir ayuda.
–Nadie te escuchará y si te escuchan lo ignoraran.
–Estas loco si piensas que me casare contigo para solucionar mis problemas!
–Bien está bien pero piensa en tu hermano su tratamiento es muy costoso ni reuniendo todo el dinero que ganas en el trabajo lo ibas a pagar oh piensa en tu padre tiene solo 48 horas para pagar oh si no lo mataran no solo a él si no a sus hijos.
No sé que hacer me encuentro en una situación difícil no quiero que maten a mi padre pero tampoco quiero casarme con un desconocido.
–Es un chantaje no?
–No lo es.
–Entonces por qué quieres que sea tu esposa.
–Sere sincero contigo yo soy el encargado de todo esto digamos que el Jefe para que me entiendas al casarte conmigo tienes todas las facilidades conmigo y una estabilidad económica muy alta.
–Y cómo estoy tan segura que cumplirás tu palabra.
–Tendremos un contrato por un año después podrás hacer tu vida como quieras.
–No se que decir déjame pensarlo.
–No hay mucho que pensar querida.
Tenia que tomar una decisión y la correcta no quería que mi hermano y mi padre corran peligro, si tengo que sacrificarme por ellos lo haré y eso es justo lo que tengo que hacer por el bien de todos.
–Esta bien acepto casarme contigo.
Continuara..');

-- LIBRO 13
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 13, 'Capitulo 1', 'C1 -- yo, Sebastián Deceg Alfa licantropo, primogénito y futuro Alfa de la manada lágrimas de luna, te rechazo a ti Cherie Teneras como compañera de vida destinada por la diosa, mi mate y futura luna de mi manada
-- no... -- solloce entre lágrimas con mi corazón y alma rotas
Me contuve para no romper en llanto ya que mí coneja lloraba y agonizaba dentro de mi
Pude escuchar sus gritos, sus sollozos y su llanto
~No, no d e nuevo por favor~
Lloro mi coneja con la voz quebrada
Antes de aceptar su rechazo hablé
-- sabes -- sorvi mi nariz mirándolo a los ojos -- eres el tercer mate que me rechaza
Vi como abría los ojos como platos entre abriendo los labios
-- no entendía porque -- le dije con las lágrimas quemando mis mejillas y mi corazón -- pero ellos me dijeron la razón y yo no la quería aceptar...y también se porque tú me rechazas
-- el primero,un beta, me dijo que como se me ocurría que alguien de mi especie funcionaba cómo mate, qué solo servimos para darles placer, para una aventura de una noche, qué íba a engañarlo por quererme acostar con alguien más porqué soy una sucia coneja
Solloce junto a mi coneja por causa del llanto
-- y el segundo, un beta también, me dijo que ni el ni nadie me querrá como mate, porque soy una ramera que se la pasa acostando con todo lo que se mueve -- le dije entre llanto y gritos -- Y NO ES CIERTO, NUNCA EH ESTADO CON NADIE, Y MI ESPECIE NO ES UNA PORQUERÍA
-- NO ESTOY SUCIA...TE LO JURO --. llore fuertemente y ya no veía nada, tenía la vista completamente nublada
-- Yo..._me temblaba todo -- Cherie Teneras Omega coneja, miembro de la manada lágrimas de luna, acepto el... -- solloze abrazándome con las lágrimas rodando por mis mejillas, mi coneja gritaba de dolor_
-- el..e-el -- cerre los ojos fuertemente mordiendo mi labio inferior que estaba temblando, tratando de calmar el llanto pero era imposible -- el re-
-- no termines esa oración  -- escuche una voz grave pero suave a la vez
-- ¿q-queé? -- lloriquie levantando mi cabeza para verlo, pero las lágrimas no me dejaban
Sentí unos brazos rodearme y me sobresalté apartandome en corto
-- no te voy hacer nada -- me susurro mi mate atrayéndome a su pecho, rodeandome con sus brazos y haciendo que el frio desapareciera por completo
Hundí mi cara en su pecho mientras sollozaba con mi coneja
_Cherie_escuche la voz de mi madre llamándome desde la cocina_cariño ven a comer
_voy_le dije mientras me ponía unas sandalias
Camine hacia el espejo en mi habitación, miré a ver si me veía decente...y si, llevaba un vestido color crema suelto que me llegaba un poco más arriba de las rodillas y mi cabello pelirrojo callendo en hondas hasta mi cintura
Un olor delicioso inmundo mis sentidos y trote a la cosina dónde me esperaba mi madre. Llegue a ella y me senté en la mesa del comedor junto a mi padre que leía un libro (cumbres borrascosas) para ser exactos
Mi mamá dejo un cuenco de sopa de vegetales frente a mi. Mi favorita
_gracias_le sonreí y ella me devolvió la sonrisa cálida que siempre tenía con sigo
Terminé mi sopa de vegetales y lave el cuenco en el fregadero
~ Exquisita amiga~
Me dijo mi coneja Clio con el sabor de la sopa de vegetales aún en mi paladar
Tome una toalla y seque mis manos mientras me dirija a la puerta
_¿Vas a salir a jugar con tus amigos?_pregunto mi mamá cuando vio que iba a salir de casa
_eh...si...con mis amigos_le conteste ocultando un poco de tristeza que me acompaña día a día
_bien, cuando terminen de jugar y eso sí quieres los puedes invitar a comer
~si claro como si nos fueran a contestar~
Dijo Clio suspirando con melancolía
No tengo amigos, iba a ir a jugar con unos conejos comunes y corrientes que se paseaban por el bosque a esta hora
Pero tenía que jugar con alguien dos veces por semana o hasta más, si no lo hacía sentía que me iba a volver loca
~no se puede extrañar a lo que nunca se tuvo, ¿Verdad?~
~si tienes razón~
Le contesté a Clio notando la tristeza que ambas tenemos
_adios_me despedí de mis padres sonriendo en su dirección
_hija, por casualidad me podrias-
_no te diré el final del libro_voltee a ver a mi papá y soltando una carcajada por su cara de enfado_lo siento, adiós
Salí de la casa evitando adentrarme más en la manada por los murmullos de las personas que aunque ellos no piensen que los escucho lo hago
Llegue a la entrada del bosque y me transforme en una conejo de color blanco con las orejas naranja sueve con manchas en mi cuerpo y mi naris del mismo color empezando a correr por un sendero que llevaba a un río
Llegue a él río y ví a un grupo de conejos un poco apartado de el
Me acerque a el grupo donde se encuentran conejos de color negro, gris, blanco con negro y más que todo café...yo era la única de color blanco y manchas naranjas 
No me puedo comunicar con ellos ni nada parecido, pero son los únicos aparte de mis padres que me aceptan como soy...un conejo
El líder de color negro y manchas blancas esparcidas por todo su pelaje se levantó en dos patas estudiando sus alrededores para ver si había peligro
Todos estaban esperando su señal de que estaban a salvó para poder comer o jugar
El líder puso las orejas hacia atrás dando la señal de que no había peligro en la zona. Y ellos solo esperaban eso para comenzar a comer y jugar
Un conejo más grande que yo de color gris se puso en frente mío doblando sus patas delanteras hacia abajo y moviendo la cola en el aire
Me puse en la misma posición rápidamente soltando un ruido para aceptar su invitación a jugar. Empezamos a correr y saltar, algunos de nos unieron a la diversión 
Media hora después me sentía exhausta..por muy cansada que estubiera mi colita no dejaba de moverse, me acerque al río para beber agua intentando no caer. Luego de que bebi agua me dispuse a comer junto a los otros conejos
Al rato ellos se fueron y yo regrese a mi casa en mi forma de coneja. Al llegar ya estaba oscureciendo, el frío se calaba entre mi pelaje y gotas de lluvia comenzaron a caer
Vi la puerta pequeña que estaba en la parte superior de la derecha de la puerta normal
Mi padre la puso para mí porque una vez unos lobos me persiguieron y no podía entrar
Me adentre en la casa sacudiendo mi pelaje por unas gotas de lluvia que me habían caído de camino hacia acá
_Cherie llegaste_hablo mi mamá apenas me vio en el suelo_¿Porque estás así mi niña?
Me cargo en brazos mirándome y sacudiendo mis orejas un poco empapadas
_es que no me di cuenta que me ensucie, perdón mamá_le contesté con vergüenza, y si estubiera en mi forma humana se notaría mi sonrojó
_esta bien_me sonrió acariciándome la cabeza. Me encantan las caricias, me hacían sentir segura_¿Y tus amigos?
~me doy yo misma lastima~
Suspiro mi coneja con tristeza
_mamá..ellos se ensuciaron mucho más que yo y dijeron que no vendrían así sucios a visitarte_le menti a mi madre. No me gustaba mentirle, no me gustaba mentirle a nadie...me sentía horrible
_tranquila, ve a bañarte_me caricia por última vez depositandome en el suelo
Yo subí dando saltos en escalón por escalón. ¿Tan insignificante soy que nadie quiere hablar conmigo?');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 13, 'Capitulo 2', 'C2 -- yo, Sebastián Deceg Alfa licantropo, primogénito y futuro Alfa de la manada lágrimas de luna, te rechazo a ti Cherie Teneras como compañera de vida destinada por la diosa, mi mate y futura luna de mi manada
-- no... -- solloce entre lágrimas con mi corazón y alma rotas
Me contuve para no romper en llanto ya que mí coneja lloraba y agonizaba dentro de mi
Pude escuchar sus gritos, sus sollozos y su llanto
~No, no d e nuevo por favor~
Lloro mi coneja con la voz quebrada
Antes de aceptar su rechazo hablé
-- sabes -- sorvi mi nariz mirándolo a los ojos -- eres el tercer mate que me rechaza
Vi como abría los ojos como platos entre abriendo los labios
-- no entendía porque -- le dije con las lágrimas quemando mis mejillas y mi corazón -- pero ellos me dijeron la razón y yo no la quería aceptar...y también se porque tú me rechazas
-- el primero,un beta, me dijo que como se me ocurría que alguien de mi especie funcionaba cómo mate, qué solo servimos para darles placer, para una aventura de una noche, qué íba a engañarlo por quererme acostar con alguien más porqué soy una sucia coneja
Solloce junto a mi coneja por causa del llanto
-- y el segundo, un beta también, me dijo que ni el ni nadie me querrá como mate, porque soy una ramera que se la pasa acostando con todo lo que se mueve -- le dije entre llanto y gritos -- Y NO ES CIERTO, NUNCA EH ESTADO CON NADIE, Y MI ESPECIE NO ES UNA PORQUERÍA
-- NO ESTOY SUCIA...TE LO JURO --. llore fuertemente y ya no veía nada, tenía la vista completamente nublada
-- Yo..._me temblaba todo -- Cherie Teneras Omega coneja, miembro de la manada lágrimas de luna, acepto el... -- solloze abrazándome con las lágrimas rodando por mis mejillas, mi coneja gritaba de dolor_
-- el..e-el -- cerre los ojos fuertemente mordiendo mi labio inferior que estaba temblando, tratando de calmar el llanto pero era imposible -- el re-
-- no termines esa oración  -- escuche una voz grave pero suave a la vez
-- ¿q-queé? -- lloriquie levantando mi cabeza para verlo, pero las lágrimas no me dejaban
Sentí unos brazos rodearme y me sobresalté apartandome en corto
-- no te voy hacer nada -- me susurro mi mate atrayéndome a su pecho, rodeandome con sus brazos y haciendo que el frio desapareciera por completo
Hundí mi cara en su pecho mientras sollozaba con mi coneja
_Cherie_escuche la voz de mi madre llamándome desde la cocina_cariño ven a comer
_voy_le dije mientras me ponía unas sandalias
Camine hacia el espejo en mi habitación, miré a ver si me veía decente...y si, llevaba un vestido color crema suelto que me llegaba un poco más arriba de las rodillas y mi cabello pelirrojo callendo en hondas hasta mi cintura
Un olor delicioso inmundo mis sentidos y trote a la cosina dónde me esperaba mi madre. Llegue a ella y me senté en la mesa del comedor junto a mi padre que leía un libro (cumbres borrascosas) para ser exactos
Mi mamá dejo un cuenco de sopa de vegetales frente a mi. Mi favorita
_gracias_le sonreí y ella me devolvió la sonrisa cálida que siempre tenía con sigo
Terminé mi sopa de vegetales y lave el cuenco en el fregadero
~ Exquisita amiga~
Me dijo mi coneja Clio con el sabor de la sopa de vegetales aún en mi paladar
Tome una toalla y seque mis manos mientras me dirija a la puerta
_¿Vas a salir a jugar con tus amigos?_pregunto mi mamá cuando vio que iba a salir de casa
_eh...si...con mis amigos_le conteste ocultando un poco de tristeza que me acompaña día a día
_bien, cuando terminen de jugar y eso sí quieres los puedes invitar a comer
~si claro como si nos fueran a contestar~
Dijo Clio suspirando con melancolía
No tengo amigos, iba a ir a jugar con unos conejos comunes y corrientes que se paseaban por el bosque a esta hora
Pero tenía que jugar con alguien dos veces por semana o hasta más, si no lo hacía sentía que me iba a volver loca
~no se puede extrañar a lo que nunca se tuvo, ¿Verdad?~
~si tienes razón~
Le contesté a Clio notando la tristeza que ambas tenemos
_adios_me despedí de mis padres sonriendo en su dirección
_hija, por casualidad me podrias-
_no te diré el final del libro_voltee a ver a mi papá y soltando una carcajada por su cara de enfado_lo siento, adiós
Salí de la casa evitando adentrarme más en la manada por los murmullos de las personas que aunque ellos no piensen que los escucho lo hago
Llegue a la entrada del bosque y me transforme en una conejo de color blanco con las orejas naranja sueve con manchas en mi cuerpo y mi naris del mismo color empezando a correr por un sendero que llevaba a un río
Llegue a él río y ví a un grupo de conejos un poco apartado de el
Me acerque a el grupo donde se encuentran conejos de color negro, gris, blanco con negro y más que todo café...yo era la única de color blanco y manchas naranjas 
No me puedo comunicar con ellos ni nada parecido, pero son los únicos aparte de mis padres que me aceptan como soy...un conejo
El líder de color negro y manchas blancas esparcidas por todo su pelaje se levantó en dos patas estudiando sus alrededores para ver si había peligro
Todos estaban esperando su señal de que estaban a salvó para poder comer o jugar
El líder puso las orejas hacia atrás dando la señal de que no había peligro en la zona. Y ellos solo esperaban eso para comenzar a comer y jugar
Un conejo más grande que yo de color gris se puso en frente mío doblando sus patas delanteras hacia abajo y moviendo la cola en el aire
Me puse en la misma posición rápidamente soltando un ruido para aceptar su invitación a jugar. Empezamos a correr y saltar, algunos de nos unieron a la diversión 
Media hora después me sentía exhausta..por muy cansada que estubiera mi colita no dejaba de moverse, me acerque al río para beber agua intentando no caer. Luego de que bebi agua me dispuse a comer junto a los otros conejos
Al rato ellos se fueron y yo regrese a mi casa en mi forma de coneja. Al llegar ya estaba oscureciendo, el frío se calaba entre mi pelaje y gotas de lluvia comenzaron a caer
Vi la puerta pequeña que estaba en la parte superior de la derecha de la puerta normal
Mi padre la puso para mí porque una vez unos lobos me persiguieron y no podía entrar
Me adentre en la casa sacudiendo mi pelaje por unas gotas de lluvia que me habían caído de camino hacia acá
_Cherie llegaste_hablo mi mamá apenas me vio en el suelo_¿Porque estás así mi niña?
Me cargo en brazos mirándome y sacudiendo mis orejas un poco empapadas
_es que no me di cuenta que me ensucie, perdón mamá_le contesté con vergüenza, y si estubiera en mi forma humana se notaría mi sonrojó
_esta bien_me sonrió acariciándome la cabeza. Me encantan las caricias, me hacían sentir segura_¿Y tus amigos?
~me doy yo misma lastima~
Suspiro mi coneja con tristeza
_mamá..ellos se ensuciaron mucho más que yo y dijeron que no vendrían así sucios a visitarte_le menti a mi madre. No me gustaba mentirle, no me gustaba mentirle a nadie...me sentía horrible
_tranquila, ve a bañarte_me caricia por última vez depositandome en el suelo
Yo subí dando saltos en escalón por escalón. ¿Tan insignificante soy que nadie quiere hablar conmigo?');

-- LIBRO 14
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 14, 'Capitulo 1', 'C1 Como bien explique un poco lo que iba a pasar, la guerra entre dos especies y la paz entre ellos, Tsu-tey quien peleaba en una nave fue disparado por uno de los caminantes del cielo, cayendo desde el cielo hasta toparse con algunas hojas de un gran árbol, una na-vi al ver cómo cayó lo ayudó, atrayendo lo en una cueva para poder curarlo, al verla se armó de fuerzas y trato de hablar
Tsu-tey: "¿quién eres?"
...: "no hagas fuerza, estas herido"
Diciendo eso lo empezó a curar, deteniendo el sangrado, sonriendo fue por un poco de agua, regresando se lo dio a tomar
Tsu-tey: "me llamo Tsu-tey "
...: "un gusto Tsu-tey, mi nombre es..."
No pudo terminar de hablar ya que se escuchó como alguien estaba caminando hacia ellos, la na-vi preocupada lo miro y agarró su arma
...: "cuida de ti y de los demás, no hagas ruido"
Se fue dejando solo a Tsu-tey en la cueva, desconcertado por qué dijo que cuide de los demás, el solo escucho como la na-vi peleaba, a punto de pararse un grito desgarrador se escuchó de parte de la na-vi, fue corriendo y miro como la na-vi estaba herida, la llevó hacia su pueblo, donde los Omatikaya se juntaron
Jake: la podemos ayudar, ven
Neytiri: cuidado, está embarazada
La llevaron hacia una cápsula donde su cuerpo estaba ahí, la conectaron y se quedó así por un buen de tiempo, con el paso del tiempo, Tsu-tey iba a ver si se despertaba aquella na-vi, fue hacia la cueva para recaudar algunas cosas, miró una manta y un collar de caracolas en ella, lo llevó hacia la cápsula aunque no pudo entrar ya que estaba dando a luz, por pura suerte la na-vi había salido del coma, Neytiri junto con la Tsahik apoyaba aquel parto
Tsu-tey pudo entrar y su mirada se suavizo al ver aquella bebé indefensa, Neytiri le entrego él bebe y se fue de ahí junto con Tsahik cargando al bebé lo llevó con él y la cubrió con la manta que había traído la na-vi, miró cómo el cuerpo de la na-vi estaba ahí, su respiración bajaba cada vez más, ella miró como él cargaba a su bebé y sonrió
...: "cuida... de ella... por favor"
Él acercó al bebé a su mamá
...: "Perdóname, mi niña, cuánto daría por verte crecer... Tsu-tey... te confío a mi pequeña, criara como si fuera... tuya"
Dándole un beso en la frente a su bebé, dio su último respiro, Tsu-tey al darse cuenta asintió y se llevó al bebé, estando con los demás todos lo miraron sorprendidos
Neytiri: "¿qué paso?"
Tsu-tey: "su madre está ante Eywa, me encargó a su hija... esa fue su última petición, que me haga cargo de ella"
Jake: la pequeña debe ir con su especie, con su pueblo
Neytiri: Jake, la petición de aquella na-vi no debe pasarse en alto, aunque eso sería lo mejor
Tsu-tey: no, yo la cuidare y le enseñaré cómo si fuera mi hija
Tsahik: es un poco arriesgado Tsu-tey
Tsu-tey: cargare con eso
Neytiri y Tsahik se miraban, sorprendidas por la decisión de Tsu-tey, asintieron al mismo tiempo sabiendo lo que iban hacer, por detrás de Neytiri apareció su pequeño bebé en brazos de Jake
Neytiri: bien, se te concederá la petición de la na-vi y tuya
Tsahik: la presentaremos ante Eywa
Ella abrazo al bebe, llevándola al gran árbol donde todos se reunieron, sorprendidos por ver cómo era diferente a ellos, color azul claro, sus brazos gruesos, y sus ojos color café combinados con azul, Tsahik le dio el bebé a Tsu-tey para poder poner la cola
Tsahik: presentamos a esta beba ante Eywa, que sea de agrado
La presentó, Al pasar todo eso coloco su cola a una de las hojas, dando así la primera conexión de ella y Eywa, todos sonrieron y celebraron
Los años pasaron, Tsu-tey nombró a la na-vi como ojalan, ella crecía fuerte y sana, uno de esos días okalani fue hacia una laguna, su atención por la naturaleza creció y cada planta que estaba cerca la tocaba y esta reaccionaba, sonriendo aquella pequeña miro como un viperwolfs se acercó y solo la miro a los ojos, ella extendió su mano esperando acariciarlo, el viperwolfs se dejó y la guio hasta el agua donde miro su reflejo, al tocar el agua se hizo un lado dejando ver una hermosa flor
d sonriente fue y agarró aquella flor, levantando su mirada vio como el agua tomó una forma curiosa, acercándose a ella jugó con el pelo de la na-vi, dejando unas risas escuchar a lo lejos
Tsu-tey; "¡¡okalani!!"
El agua llevó a okalani hacia fueras y la dejó con la flor, okalani queriendo entrar otra vez no pudo ya que fue detenida por Tsu-tey
d: "papá..."
Tsu-tey: "hija, no pierdas el tiempo, debemos ir a pescar"
d: "pero podré venir ¿verdad?"
Tsu-tey: "lo pensaré hija, pero quiero que sepas que este es tu hogar"
Diciendo eso dirigió su mirada hacia el pueblo donde okalani solo suspiro y fue a practicar con su padre a pescar, miro como Jake y su hijo también practicaban junto con Neytiri, okalani negó con su cabeza y pudo pescar a un gran pez
Tsu-tey: "bien hecho hija"
d: "gracias padre"
Jake: nada mal, siendo tu viva imagen Tsu-tey
Tsu-tey: si Jake
La pequeña dirigió su mirada hacia Neteyam y Neytiri quien estaban juntos platicando, el volteo a mirarla topando sus miradas, cabizbaja solo se fue de ahí, Tsu-tey preocupado fue a buscarla encontrando la en aquella laguna mirando su reflejo
Tsu-tey: okalani...
d: "padre... ¿puedo hacerte algunas preguntas?
Tsu-tey: "claro que si hija"
d: ¿por qué soy... diferente?, ¿dónde está mamá?...
El sorprendido por las preguntas de aquella pequeña, suspiro y fue hacia ella sentándose a su lado y abrazándola con un brazo, miro la laguna
Tsu-tey: "eres como tu madre, bella y con un aura de seguridad..."
d: "pero todos se burlan de que soy de diferente azul, mis brazos son gordos como un tronco, mis ojos son como un na-vi ahogándose, y mi cara parece un Titanothere, mi pelo es muy alborotado..."
Tsu-tey: "son imbéciles lo que te dicen eso, hija escúchame, tú eres perfecta, así como eres, que se pudran los que te digan lo contrario, y por eso te estoy enseñando a ser la mejor cazadora, para callarles la boca"
Su hija lo miró con esos ojitos azules con un toque de café brillantes, sonrió un poco y lo abrazo
continuara ');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 14, 'Capitulo 2', 'C2 Como bien explique un poco lo que iba a pasar, la guerra entre dos especies y la paz entre ellos, Tsu-tey quien peleaba en una nave fue disparado por uno de los caminantes del cielo, cayendo desde el cielo hasta toparse con algunas hojas de un gran árbol, una na-vi al ver cómo cayó lo ayudó, atrayendo lo en una cueva para poder curarlo, al verla se armó de fuerzas y trato de hablar
Tsu-tey: "¿quién eres?"
...: "no hagas fuerza, estas herido"
Diciendo eso lo empezó a curar, deteniendo el sangrado, sonriendo fue por un poco de agua, regresando se lo dio a tomar
Tsu-tey: "me llamo Tsu-tey "
...: "un gusto Tsu-tey, mi nombre es..."
No pudo terminar de hablar ya que se escuchó como alguien estaba caminando hacia ellos, la na-vi preocupada lo miro y agarró su arma
...: "cuida de ti y de los demás, no hagas ruido"
Se fue dejando solo a Tsu-tey en la cueva, desconcertado por qué dijo que cuide de los demás, el solo escucho como la na-vi peleaba, a punto de pararse un grito desgarrador se escuchó de parte de la na-vi, fue corriendo y miro como la na-vi estaba herida, la llevó hacia su pueblo, donde los Omatikaya se juntaron
Jake: la podemos ayudar, ven
Neytiri: cuidado, está embarazada
La llevaron hacia una cápsula donde su cuerpo estaba ahí, la conectaron y se quedó así por un buen de tiempo, con el paso del tiempo, Tsu-tey iba a ver si se despertaba aquella na-vi, fue hacia la cueva para recaudar algunas cosas, miró una manta y un collar de caracolas en ella, lo llevó hacia la cápsula aunque no pudo entrar ya que estaba dando a luz, por pura suerte la na-vi había salido del coma, Neytiri junto con la Tsahik apoyaba aquel parto
Tsu-tey pudo entrar y su mirada se suavizo al ver aquella bebé indefensa, Neytiri le entrego él bebe y se fue de ahí junto con Tsahik cargando al bebé lo llevó con él y la cubrió con la manta que había traído la na-vi, miró cómo el cuerpo de la na-vi estaba ahí, su respiración bajaba cada vez más, ella miró como él cargaba a su bebé y sonrió
...: "cuida... de ella... por favor"
Él acercó al bebé a su mamá
...: "Perdóname, mi niña, cuánto daría por verte crecer... Tsu-tey... te confío a mi pequeña, criara como si fuera... tuya"
Dándole un beso en la frente a su bebé, dio su último respiro, Tsu-tey al darse cuenta asintió y se llevó al bebé, estando con los demás todos lo miraron sorprendidos
Neytiri: "¿qué paso?"
Tsu-tey: "su madre está ante Eywa, me encargó a su hija... esa fue su última petición, que me haga cargo de ella"
Jake: la pequeña debe ir con su especie, con su pueblo
Neytiri: Jake, la petición de aquella na-vi no debe pasarse en alto, aunque eso sería lo mejor
Tsu-tey: no, yo la cuidare y le enseñaré cómo si fuera mi hija
Tsahik: es un poco arriesgado Tsu-tey
Tsu-tey: cargare con eso
Neytiri y Tsahik se miraban, sorprendidas por la decisión de Tsu-tey, asintieron al mismo tiempo sabiendo lo que iban hacer, por detrás de Neytiri apareció su pequeño bebé en brazos de Jake
Neytiri: bien, se te concederá la petición de la na-vi y tuya
Tsahik: la presentaremos ante Eywa
Ella abrazo al bebe, llevándola al gran árbol donde todos se reunieron, sorprendidos por ver cómo era diferente a ellos, color azul claro, sus brazos gruesos, y sus ojos color café combinados con azul, Tsahik le dio el bebé a Tsu-tey para poder poner la cola
Tsahik: presentamos a esta beba ante Eywa, que sea de agrado
La presentó, Al pasar todo eso coloco su cola a una de las hojas, dando así la primera conexión de ella y Eywa, todos sonrieron y celebraron
Los años pasaron, Tsu-tey nombró a la na-vi como ojalan, ella crecía fuerte y sana, uno de esos días okalani fue hacia una laguna, su atención por la naturaleza creció y cada planta que estaba cerca la tocaba y esta reaccionaba, sonriendo aquella pequeña miro como un viperwolfs se acercó y solo la miro a los ojos, ella extendió su mano esperando acariciarlo, el viperwolfs se dejó y la guio hasta el agua donde miro su reflejo, al tocar el agua se hizo un lado dejando ver una hermosa flor
d sonriente fue y agarró aquella flor, levantando su mirada vio como el agua tomó una forma curiosa, acercándose a ella jugó con el pelo de la na-vi, dejando unas risas escuchar a lo lejos
Tsu-tey; "¡¡okalani!!"
El agua llevó a okalani hacia fueras y la dejó con la flor, okalani queriendo entrar otra vez no pudo ya que fue detenida por Tsu-tey
d: "papá..."
Tsu-tey: "hija, no pierdas el tiempo, debemos ir a pescar"
d: "pero podré venir ¿verdad?"
Tsu-tey: "lo pensaré hija, pero quiero que sepas que este es tu hogar"
Diciendo eso dirigió su mirada hacia el pueblo donde okalani solo suspiro y fue a practicar con su padre a pescar, miro como Jake y su hijo también practicaban junto con Neytiri, okalani negó con su cabeza y pudo pescar a un gran pez
Tsu-tey: "bien hecho hija"
d: "gracias padre"
Jake: nada mal, siendo tu viva imagen Tsu-tey
Tsu-tey: si Jake
La pequeña dirigió su mirada hacia Neteyam y Neytiri quien estaban juntos platicando, el volteo a mirarla topando sus miradas, cabizbaja solo se fue de ahí, Tsu-tey preocupado fue a buscarla encontrando la en aquella laguna mirando su reflejo
Tsu-tey: okalani...
d: "padre... ¿puedo hacerte algunas preguntas?
Tsu-tey: "claro que si hija"
d: ¿por qué soy... diferente?, ¿dónde está mamá?...
El sorprendido por las preguntas de aquella pequeña, suspiro y fue hacia ella sentándose a su lado y abrazándola con un brazo, miro la laguna
Tsu-tey: "eres como tu madre, bella y con un aura de seguridad..."
d: "pero todos se burlan de que soy de diferente azul, mis brazos son gordos como un tronco, mis ojos son como un na-vi ahogándose, y mi cara parece un Titanothere, mi pelo es muy alborotado..."
Tsu-tey: "son imbéciles lo que te dicen eso, hija escúchame, tú eres perfecta, así como eres, que se pudran los que te digan lo contrario, y por eso te estoy enseñando a ser la mejor cazadora, para callarles la boca"
Su hija lo miró con esos ojitos azules con un toque de café brillantes, sonrió un poco y lo abrazo
continuara ');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 14, 'Capitulo 3', 'C3 Como bien explique un poco lo que iba a pasar, la guerra entre dos especies y la paz entre ellos, Tsu-tey quien peleaba en una nave fue disparado por uno de los caminantes del cielo, cayendo desde el cielo hasta toparse con algunas hojas de un gran árbol, una na-vi al ver cómo cayó lo ayudó, atrayendo lo en una cueva para poder curarlo, al verla se armó de fuerzas y trato de hablar
Tsu-tey: "¿quién eres?"
...: "no hagas fuerza, estas herido"
Diciendo eso lo empezó a curar, deteniendo el sangrado, sonriendo fue por un poco de agua, regresando se lo dio a tomar
Tsu-tey: "me llamo Tsu-tey "
...: "un gusto Tsu-tey, mi nombre es..."
No pudo terminar de hablar ya que se escuchó como alguien estaba caminando hacia ellos, la na-vi preocupada lo miro y agarró su arma
...: "cuida de ti y de los demás, no hagas ruido"
Se fue dejando solo a Tsu-tey en la cueva, desconcertado por qué dijo que cuide de los demás, el solo escucho como la na-vi peleaba, a punto de pararse un grito desgarrador se escuchó de parte de la na-vi, fue corriendo y miro como la na-vi estaba herida, la llevó hacia su pueblo, donde los Omatikaya se juntaron
Jake: la podemos ayudar, ven
Neytiri: cuidado, está embarazada
La llevaron hacia una cápsula donde su cuerpo estaba ahí, la conectaron y se quedó así por un buen de tiempo, con el paso del tiempo, Tsu-tey iba a ver si se despertaba aquella na-vi, fue hacia la cueva para recaudar algunas cosas, miró una manta y un collar de caracolas en ella, lo llevó hacia la cápsula aunque no pudo entrar ya que estaba dando a luz, por pura suerte la na-vi había salido del coma, Neytiri junto con la Tsahik apoyaba aquel parto
Tsu-tey pudo entrar y su mirada se suavizo al ver aquella bebé indefensa, Neytiri le entrego él bebe y se fue de ahí junto con Tsahik cargando al bebé lo llevó con él y la cubrió con la manta que había traído la na-vi, miró cómo el cuerpo de la na-vi estaba ahí, su respiración bajaba cada vez más, ella miró como él cargaba a su bebé y sonrió
...: "cuida... de ella... por favor"
Él acercó al bebé a su mamá
...: "Perdóname, mi niña, cuánto daría por verte crecer... Tsu-tey... te confío a mi pequeña, criara como si fuera... tuya"
Dándole un beso en la frente a su bebé, dio su último respiro, Tsu-tey al darse cuenta asintió y se llevó al bebé, estando con los demás todos lo miraron sorprendidos
Neytiri: "¿qué paso?"
Tsu-tey: "su madre está ante Eywa, me encargó a su hija... esa fue su última petición, que me haga cargo de ella"
Jake: la pequeña debe ir con su especie, con su pueblo
Neytiri: Jake, la petición de aquella na-vi no debe pasarse en alto, aunque eso sería lo mejor
Tsu-tey: no, yo la cuidare y le enseñaré cómo si fuera mi hija
Tsahik: es un poco arriesgado Tsu-tey
Tsu-tey: cargare con eso
Neytiri y Tsahik se miraban, sorprendidas por la decisión de Tsu-tey, asintieron al mismo tiempo sabiendo lo que iban hacer, por detrás de Neytiri apareció su pequeño bebé en brazos de Jake
Neytiri: bien, se te concederá la petición de la na-vi y tuya
Tsahik: la presentaremos ante Eywa
Ella abrazo al bebe, llevándola al gran árbol donde todos se reunieron, sorprendidos por ver cómo era diferente a ellos, color azul claro, sus brazos gruesos, y sus ojos color café combinados con azul, Tsahik le dio el bebé a Tsu-tey para poder poner la cola
Tsahik: presentamos a esta beba ante Eywa, que sea de agrado
La presentó, Al pasar todo eso coloco su cola a una de las hojas, dando así la primera conexión de ella y Eywa, todos sonrieron y celebraron
Los años pasaron, Tsu-tey nombró a la na-vi como ojalan, ella crecía fuerte y sana, uno de esos días okalani fue hacia una laguna, su atención por la naturaleza creció y cada planta que estaba cerca la tocaba y esta reaccionaba, sonriendo aquella pequeña miro como un viperwolfs se acercó y solo la miro a los ojos, ella extendió su mano esperando acariciarlo, el viperwolfs se dejó y la guio hasta el agua donde miro su reflejo, al tocar el agua se hizo un lado dejando ver una hermosa flor
d sonriente fue y agarró aquella flor, levantando su mirada vio como el agua tomó una forma curiosa, acercándose a ella jugó con el pelo de la na-vi, dejando unas risas escuchar a lo lejos
Tsu-tey; "¡¡okalani!!"
El agua llevó a okalani hacia fueras y la dejó con la flor, okalani queriendo entrar otra vez no pudo ya que fue detenida por Tsu-tey
d: "papá..."
Tsu-tey: "hija, no pierdas el tiempo, debemos ir a pescar"
d: "pero podré venir ¿verdad?"
Tsu-tey: "lo pensaré hija, pero quiero que sepas que este es tu hogar"
Diciendo eso dirigió su mirada hacia el pueblo donde okalani solo suspiro y fue a practicar con su padre a pescar, miro como Jake y su hijo también practicaban junto con Neytiri, okalani negó con su cabeza y pudo pescar a un gran pez
Tsu-tey: "bien hecho hija"
d: "gracias padre"
Jake: nada mal, siendo tu viva imagen Tsu-tey
Tsu-tey: si Jake
La pequeña dirigió su mirada hacia Neteyam y Neytiri quien estaban juntos platicando, el volteo a mirarla topando sus miradas, cabizbaja solo se fue de ahí, Tsu-tey preocupado fue a buscarla encontrando la en aquella laguna mirando su reflejo
Tsu-tey: okalani...
d: "padre... ¿puedo hacerte algunas preguntas?
Tsu-tey: "claro que si hija"
d: ¿por qué soy... diferente?, ¿dónde está mamá?...
El sorprendido por las preguntas de aquella pequeña, suspiro y fue hacia ella sentándose a su lado y abrazándola con un brazo, miro la laguna
Tsu-tey: "eres como tu madre, bella y con un aura de seguridad..."
d: "pero todos se burlan de que soy de diferente azul, mis brazos son gordos como un tronco, mis ojos son como un na-vi ahogándose, y mi cara parece un Titanothere, mi pelo es muy alborotado..."
Tsu-tey: "son imbéciles lo que te dicen eso, hija escúchame, tú eres perfecta, así como eres, que se pudran los que te digan lo contrario, y por eso te estoy enseñando a ser la mejor cazadora, para callarles la boca"
Su hija lo miró con esos ojitos azules con un toque de café brillantes, sonrió un poco y lo abrazo
continuara ');



-- LIBRO 15
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 15, 'Capitulo 1', 'C1 —No podemos atenderla, su suscripción ha sido cancelada...lo siento.
—Mi hija se encuentra mal, solo estoy atrasada con un pago...me pondré al día en esta semana, pero por favor necesita atención —supliqué entre lágrimas, mientras la aferraba aún más a mi pecho.
La señora de la recepción miró tras de mí y negó.
—No es posible —respondió fríamente mientras tecleaba en la computadora—. Le pido que se retire de la fila, hay más personas esperando.
—¡Lo que no es posible es que no puedan atender a una niña de cinco años! —Grité, mirando a todos alrededor—. ¡Tiene ESRD! Necesita con urgencia ser atendida. ¡Llamé al médico ahora mismo! —exigí, perdiendo la cordura.
—Ya le dije que no es posible, pague la suscripción y será atendida, de lo contrario márchese antes de que llame a seguridad.
Estaba por mandarla a...freír espárragos cuando una profunda voz hizo acto de presencia. La ira que tenía fue apagada de inmediato.
— ¿Por qué tantos gritos? —preguntó alguien detrás de mí, su voz era dura y por el tono de voz, parecía estar enojado.
—Lo siento señor Lombardi, ya todo está resuelto —explicó, enderezándose en su lugar e inclinándose un poco para que su pronunciado escote fuera aún más notorio.
Me reí por sus palabras y volteé para ver al señor Lombardi.
—No, nada está resuelto —confesé, dándome de cara con un dios griego en toda la palabra—. M-Mi hija necesita atención médica, es urgente y esta señora no quiere pasarla con su pediatra.
Su presencia era fuerte e imponente y que hablar de esos ojos azules que penetraban sin compasión.
Era mi primera vez en titubear al hablarle a un hombre.
—Su suscripción ha sido cancelada por falta de pago, son las políticas de la clínica —explicó.
— ¡Dije que me pondría al día con el pago! —me defendí, sintiendo la necesidad de dejarlo en claro.
—Sígame —me ordenó, antes de empezar a caminar hacia el pasillo de consultas. Lo hice sin refutar, pues sabía que atenderían a mi niña.
Debería de darle un baile gratis.
—Entre, mi amigo la entenderá —señaló la puerta con un leve movimiento de cabeza cuando ya nos encontrábamos frente al consultorio. El pediatra era su amigo. Su mirada en ningún momento abandonó la mía—. No es correcto para una dama como usted, formar esos escándalos.
"Dama"
Hace mucho no me lo decían.
—Lo haría mil veces más si con eso aparece alguien como usted y me ayudara a que mi hija sea atendida —confesé, sintiéndome algo nerviosa—. Muchas gracias, espero algún día devolverle el favor.
—Lo farai.
Fruncí mi ceño confundida sin entender lo que acababa de decir, aun así entré al consultorio y respiré profundo, llenándome de valentía. Estaba segura de algo y era que nada bueno nos esperaría allí dentro.
—Hola Doctor —saludé con una nerviosa sonrisa.
—Hola Maia —sonrió, una sonrisa perfectamente encantadora—. ¿Cómo está el día de hoy?
Se levantó y vino hasta a mí, extendió sus brazos para recibir a mi pequeña y se la di. Lo seguí lentamente hasta la camilla, donde la acostó para empezar a revisarla.
Mis ojos se aguaron al verla, había llorado tanto que terminó por quedarse dormida, me dolía no poder darle un estilo de vida mejor o siquiera darle un futuro.
—Los medicamentos ya no están haciendo tanto efecto como antes —comenté, con la voz apagada.
—Necesita empezar con la diálisis, así nos dará tiempo para el donante —volteó a mirarme de manera afable—. Ya está en la lista de espera, solo es cuestión de tiempo.
Donde podría durar hasta un año en espera. Mi hija no aguantaría tanto, necesitaba otra manera.
—Aun no tengo el dinero —susurré, sintiendo como las lágrimas bajaban por mi rostro—. Estoy haciendo todo a mi alcance para conseguirlo.
—Has hasta lo imposible, si en una semana no empieza con el tratamiento puede morir en menos de un mes —me miró con dolor—. Lo siento, pero cada día empeorará. Le aumentaremos la dosis, puede que al hacerlo tenga más sueño y cansancio de lo normal.
Limpié mis lagrimas al ver como sus ojitos se abrían y sonreí, no permitía que me viera llorar, siempre me había mostrado fuerte ante ella y ahora no sería la excepción.
—Hermoso —susurró Luci al verlo, ambos sonreímos.
Desde que había podido cambiar a Lucia a una clínica privada, en cuanto vio por primera vez a su doctor lo había apodado hermoso, y no la culpaba, era un hombre impresionantemente atractivo, su voz era una cosa de locos.
Con el pasar del tiempo habíamos entablado una pequeña amistad dentro de la clínica.
—Hola Luci, ¿Cómo es posible que estés cada día más hermosa? —preguntó, dejando besos en sus cachetes—. Eres la niña más hermosa de todo el mundo.
Mi hija solo reía y verla hacerlo me llenaba de fuerzas. En ese momento supe que tenía que tomar la propuesta de mi jefe.
Hasta ahora solo era una dama de compañía; Algunos días iba a eventos con millonarios, aparentaba tener una relación con ellos...era lo que ellos quisieran que fuera y el resto de días, era la aclamada bailarina nocturna. No me había acostado con ninguno, pero esto estaba por cambiar, mi hija necesitaba un trasplante y yo conseguiría el dinero, claro que lo haría.
—Y tú el hombre más hermoso —se sonrojó por completo—. ¿Cierto mami?
Ambos me miraron expectante y solo pude asentir.
—Es mejor dejarla en revisión hasta mañana, aumentaremos su dosis así que hay que tenerla monitoreada.
Dejarla implicaría estar con ella toda la noche, en dos horas tenía que estar en el trabajo.
—Ah, está bien.
—Puedes irte, si pasa algo te informaremos de inmediato —estaba por negarme, pero agregó—. No harás nada estando aquí, la cuidaran muy bien, no te preocupes y ve a trabajar.
En un momento de debilidad le había contado sobre mi trabajo y había sido muy sorprendente cuando no percibí en él repulsión. Entendió perfectamente todo y se ofreció en ayudarme con algunos medicamentos que necesitaba Lucia.
Abracé a mi todo y le prometí que en la mañana estaría. Mis ojos se aguaron un poco, odiaba tener que separarme de ella.
—Muchas gracias —le di un abrazo rápido y me fui.
[...]
—¿Estas segura? —preguntó preocupada—. Habías dicho que jamás lo harías y... ¿empeoró Luci?
—Sí, Lucia está empeorando y necesito cuanto antes reunir el dinero —respiré hondo y terminé de maquillarme—. Hay una delgada línea entre dama de compañía y prostitut*, hoy la romperé.
—Tú sabes que puedo ayudarte, tengo algunos ahorros y...
—No —dije de inmediato—. Si me dieras tus ahorros, ¿con que estudiarías? No podría recibirlo, sería tan egoísta. No te preocupes.
—Pero lo hago, sabes que te amo como una hermana —agarró mis manos—. Si en mi esta ayudarte lo haré, Lucia merece vivir, tener una infancia como los demás niños. No importa lo que me digas, mañana mismo destinaré mis ahorros a tu cuenta.
Parpadeé varias veces, evitando que las lágrimas salieran y estropearan todo el maquillaje.
—Gracias Sofia —la abracé fuerte y agradecí el tener una amiga como ella—. Eres la mejor, pero sé cuánto has luchado por reunir el dinero para tus estudios, así que no los aceptaré.
Se separó abruptamente y estaba por hablar, cuando nuestro jefe entró de manera salvaje por la puerta.
—Maia, tengo a tu primer cliente —su sonrisa me daba miedo.
Todo mi cuerpo se erizo y mi corazón empezó a latir rápidamente. Enserio lo haría, enserio me convertiría en una prostitut*.
Sofia me miró impresionada y negó levemente, pero, asentí, aun cuando estaba asustada hasta la medula y empezaba a tener pequeños temblores por todo mi cuerpo. Le di una última mirada y me levanté.
—Estoy lista —alcé mi rostro y asentí.
Me pidió que lo siguiera y eso hice, hasta que me di cuenta que no íbamos a ninguna de las habitaciones privadas del segundo piso.
¿Por qué salíamos al parqueadero?
—¿Por qué estamos aquí? ¿lo atenderé aquí? —pregunté nerviosa.
—No, iras hasta su casa —respondió tranquilo, tecleando unas letras en su celular.
—Nunca quedamos que haría encuentros fuera del establecimiento, no me siento segura.
—Mira Maia —volteó a mirarme fríamente—. Es un cliente exclusivo, ¿sabes quiénes son los clientes exclusivos? Personas con mucho dinero, el dinero suficiente para sacarte de esta maldita vida, así que harás todo lo que él te diga. Es el mejor cliente que he teniendo y por lo que más quieras no lo jodas porque si lo haces, ni se te ocurra volver aquí.
Si antes estaba nerviosa ahora lo estaba aún más.
—Si es un cliente tan importante, porque no va otra chica...es mi primera vez, no sé qué debo de hacer —susurré.
—Exacto, eres nueva en esto. Las demás están desgastadas, tu no.
Un auto último modelo se detuvo a nuestro lado, del se bajó un chofer quien me abrió la puerta de atrás.
Quedé pasmada.
Miré fijamente el interior pensando si había otra manera, siempre la había. ¿Por qué no la encontraba? Pequeñas lagrimas empezaron a caer al recordar la razón por la que me encontraba aquí, lo que me hizo reunir fuerzas para entrar sin mirar atrás.
Agarré el borde del ajustado y corto vestido que tenía, mis manos estaban heladas y temblaban, me ordené tranquilizarme y estar lo más calmada que pudiera. Ya no podía negarme.
—Llegaras, tendrás sexo y estarás devuelta con una parte para el tratamiento. Esto es por Lucia, solo por ella —me repetía mentalmente como un mantra. Todo el camino la había pasado con mis ojos cerrados y tratando de tranquilizarme, cuando pensé que lo había logrado, las palabras de ese hombre hicieron que quisiera vomitar.
—Llegamos Srta. Williams.
—¿Debo bajarme ahora? —pregunté inocentemente.
—Sí, el señor la esperará en la sala.
Asentí un poco aturdida y abrí la puerta. Me asombré al ver lo grande, verdaderamente grande que era esta...mansión. No podía observar muy bien sus detalles, pero se notaba que era realmente hermosa.
Caminé lentamente por todo el jardín, retrasando lo inevitable. La enorme puerta que se encontraba al frente me asustaba, no sabía que podía encontrar detrás de ella.
Cuando llegué, vi que estaba entreabierta, así que entré con mucho cuidado.
Mis ojos se engrandecieron cuando vieron el recibidor.
—dios —susurré.
Era del tamaño de mi sala y esa decoración tan ostentosamente fina, gritaba los millones que seguramente debería de tener.
Mis piernas temblaban con cada paso que daba, me detuve un momento para saber cuál camino debería de tomar, era claro que aquellas escaleras dobles no me llevarían a la sala, así que opte por el camino de la izquierda. No se escuchaba absolutamente nada, lo que empezaba a inquietarme. Esta casa parecía no tener vida, aun con las decoraciones de millones de dólares.
Llegué a lo que supuse era la sala y esperé impacientemente.
Tenía mis brazos cruzados, mi pierna derecha se movía una y otra vez mientras mordía mi labio inferior de los nervios. No sabía que esperar y como debería de actuar.
¿tenía que acostarme con él en cuanto llegara? ¿primero me serviría una copa? ¿me pediría un baile? ¿hablaríamos?
—No Maia, es lo último que querría...hablar —murmuré para mi misma.
—Lo siento por la tardanza, respondía una llamada de trabajo —irrumpió violentamente una voz en el lugar.
Me tensé y cerré mis ojos, deseando que no fuera la persona que pensaba que era, esa voz era la de ese hombre...el señor Lombardi.
Me volteé temblando, tenía tanta vergüenza, quería que la tierra me tragara.
Cuando nuestros ojos conectaron, pensé que vería sorpresa en los suyos, pero estaba normal, o eso pensaba...era muy difícil saber si estaba sorprendido o no, su rostro era neutro.
—Srta. Williams, es un placer verla nuevamente —extendió su mano y dudé en agarrarla, pero lo hice y así mismo como la toqué, la solté.
—¿Placer? ¿Usted sabia que era yo? —me atreví a preguntar.
—La investigué y supe que trabaja de bailarina, contacté al dueño del lugar y me comentó sobre su nuevo trabajo, compré sus servicios y aquí esta.
Me señaló, aun teniendo su mirada fija en mí. Se me hacia inquietante y abrumador el que solo me mirara directamente a los ojos, era tan intenso que me intimidaba.
—¿Por qué? —susurré.
—Porque usted me debe dos favores, Srta. Williams y simplemente lo cobraré —se encogió de hombros despreocupado.
Señaló el mueble y me senté, el lo hizo al otro lado.
—¿Dos favores? —alcé una ceja confundida—. ¿De que habla usted?
—Hoy hice que su hija recibiera atención médica y después de darme cuenta que era la mujer que estaba buscando, pagué la suscripción, el tratamiento y justo ahora están buscando un donante, en menos de una semana lo tendrá.
Tenia los ojos abiertos como platos, no daba crédito a todo lo que estaba escuchando.
¿Quién era este hombre?
—¿Qué es lo que quiere de mí? —pregunté, levantándome del mueble, quería irme cuanto antes, nada de esto me gustaba.
—Quiero que finja ser mi novia. ');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 15, 'Capitulo 2', 'C2 —No podemos atenderla, su suscripción ha sido cancelada...lo siento.
—Mi hija se encuentra mal, solo estoy atrasada con un pago...me pondré al día en esta semana, pero por favor necesita atención —supliqué entre lágrimas, mientras la aferraba aún más a mi pecho.
La señora de la recepción miró tras de mí y negó.
—No es posible —respondió fríamente mientras tecleaba en la computadora—. Le pido que se retire de la fila, hay más personas esperando.
—¡Lo que no es posible es que no puedan atender a una niña de cinco años! —Grité, mirando a todos alrededor—. ¡Tiene ESRD! Necesita con urgencia ser atendida. ¡Llamé al médico ahora mismo! —exigí, perdiendo la cordura.
—Ya le dije que no es posible, pague la suscripción y será atendida, de lo contrario márchese antes de que llame a seguridad.
Estaba por mandarla a...freír espárragos cuando una profunda voz hizo acto de presencia. La ira que tenía fue apagada de inmediato.
— ¿Por qué tantos gritos? —preguntó alguien detrás de mí, su voz era dura y por el tono de voz, parecía estar enojado.
—Lo siento señor Lombardi, ya todo está resuelto —explicó, enderezándose en su lugar e inclinándose un poco para que su pronunciado escote fuera aún más notorio.
Me reí por sus palabras y volteé para ver al señor Lombardi.
—No, nada está resuelto —confesé, dándome de cara con un dios griego en toda la palabra—. M-Mi hija necesita atención médica, es urgente y esta señora no quiere pasarla con su pediatra.
Su presencia era fuerte e imponente y que hablar de esos ojos azules que penetraban sin compasión.
Era mi primera vez en titubear al hablarle a un hombre.
—Su suscripción ha sido cancelada por falta de pago, son las políticas de la clínica —explicó.
— ¡Dije que me pondría al día con el pago! —me defendí, sintiendo la necesidad de dejarlo en claro.
—Sígame —me ordenó, antes de empezar a caminar hacia el pasillo de consultas. Lo hice sin refutar, pues sabía que atenderían a mi niña.
Debería de darle un baile gratis.
—Entre, mi amigo la entenderá —señaló la puerta con un leve movimiento de cabeza cuando ya nos encontrábamos frente al consultorio. El pediatra era su amigo. Su mirada en ningún momento abandonó la mía—. No es correcto para una dama como usted, formar esos escándalos.
"Dama"
Hace mucho no me lo decían.
—Lo haría mil veces más si con eso aparece alguien como usted y me ayudara a que mi hija sea atendida —confesé, sintiéndome algo nerviosa—. Muchas gracias, espero algún día devolverle el favor.
—Lo farai.
Fruncí mi ceño confundida sin entender lo que acababa de decir, aun así entré al consultorio y respiré profundo, llenándome de valentía. Estaba segura de algo y era que nada bueno nos esperaría allí dentro.
—Hola Doctor —saludé con una nerviosa sonrisa.
—Hola Maia —sonrió, una sonrisa perfectamente encantadora—. ¿Cómo está el día de hoy?
Se levantó y vino hasta a mí, extendió sus brazos para recibir a mi pequeña y se la di. Lo seguí lentamente hasta la camilla, donde la acostó para empezar a revisarla.
Mis ojos se aguaron al verla, había llorado tanto que terminó por quedarse dormida, me dolía no poder darle un estilo de vida mejor o siquiera darle un futuro.
—Los medicamentos ya no están haciendo tanto efecto como antes —comenté, con la voz apagada.
—Necesita empezar con la diálisis, así nos dará tiempo para el donante —volteó a mirarme de manera afable—. Ya está en la lista de espera, solo es cuestión de tiempo.
Donde podría durar hasta un año en espera. Mi hija no aguantaría tanto, necesitaba otra manera.
—Aun no tengo el dinero —susurré, sintiendo como las lágrimas bajaban por mi rostro—. Estoy haciendo todo a mi alcance para conseguirlo.
—Has hasta lo imposible, si en una semana no empieza con el tratamiento puede morir en menos de un mes —me miró con dolor—. Lo siento, pero cada día empeorará. Le aumentaremos la dosis, puede que al hacerlo tenga más sueño y cansancio de lo normal.
Limpié mis lagrimas al ver como sus ojitos se abrían y sonreí, no permitía que me viera llorar, siempre me había mostrado fuerte ante ella y ahora no sería la excepción.
—Hermoso —susurró Luci al verlo, ambos sonreímos.
Desde que había podido cambiar a Lucia a una clínica privada, en cuanto vio por primera vez a su doctor lo había apodado hermoso, y no la culpaba, era un hombre impresionantemente atractivo, su voz era una cosa de locos.
Con el pasar del tiempo habíamos entablado una pequeña amistad dentro de la clínica.
—Hola Luci, ¿Cómo es posible que estés cada día más hermosa? —preguntó, dejando besos en sus cachetes—. Eres la niña más hermosa de todo el mundo.
Mi hija solo reía y verla hacerlo me llenaba de fuerzas. En ese momento supe que tenía que tomar la propuesta de mi jefe.
Hasta ahora solo era una dama de compañía; Algunos días iba a eventos con millonarios, aparentaba tener una relación con ellos...era lo que ellos quisieran que fuera y el resto de días, era la aclamada bailarina nocturna. No me había acostado con ninguno, pero esto estaba por cambiar, mi hija necesitaba un trasplante y yo conseguiría el dinero, claro que lo haría.
—Y tú el hombre más hermoso —se sonrojó por completo—. ¿Cierto mami?
Ambos me miraron expectante y solo pude asentir.
—Es mejor dejarla en revisión hasta mañana, aumentaremos su dosis así que hay que tenerla monitoreada.
Dejarla implicaría estar con ella toda la noche, en dos horas tenía que estar en el trabajo.
—Ah, está bien.
—Puedes irte, si pasa algo te informaremos de inmediato —estaba por negarme, pero agregó—. No harás nada estando aquí, la cuidaran muy bien, no te preocupes y ve a trabajar.
En un momento de debilidad le había contado sobre mi trabajo y había sido muy sorprendente cuando no percibí en él repulsión. Entendió perfectamente todo y se ofreció en ayudarme con algunos medicamentos que necesitaba Lucia.
Abracé a mi todo y le prometí que en la mañana estaría. Mis ojos se aguaron un poco, odiaba tener que separarme de ella.
—Muchas gracias —le di un abrazo rápido y me fui.
[...]
—¿Estas segura? —preguntó preocupada—. Habías dicho que jamás lo harías y... ¿empeoró Luci?
—Sí, Lucia está empeorando y necesito cuanto antes reunir el dinero —respiré hondo y terminé de maquillarme—. Hay una delgada línea entre dama de compañía y prostitut*, hoy la romperé.
—Tú sabes que puedo ayudarte, tengo algunos ahorros y...
—No —dije de inmediato—. Si me dieras tus ahorros, ¿con que estudiarías? No podría recibirlo, sería tan egoísta. No te preocupes.
—Pero lo hago, sabes que te amo como una hermana —agarró mis manos—. Si en mi esta ayudarte lo haré, Lucia merece vivir, tener una infancia como los demás niños. No importa lo que me digas, mañana mismo destinaré mis ahorros a tu cuenta.
Parpadeé varias veces, evitando que las lágrimas salieran y estropearan todo el maquillaje.
—Gracias Sofia —la abracé fuerte y agradecí el tener una amiga como ella—. Eres la mejor, pero sé cuánto has luchado por reunir el dinero para tus estudios, así que no los aceptaré.
Se separó abruptamente y estaba por hablar, cuando nuestro jefe entró de manera salvaje por la puerta.
—Maia, tengo a tu primer cliente —su sonrisa me daba miedo.
Todo mi cuerpo se erizo y mi corazón empezó a latir rápidamente. Enserio lo haría, enserio me convertiría en una prostitut*.
Sofia me miró impresionada y negó levemente, pero, asentí, aun cuando estaba asustada hasta la medula y empezaba a tener pequeños temblores por todo mi cuerpo. Le di una última mirada y me levanté.
—Estoy lista —alcé mi rostro y asentí.
Me pidió que lo siguiera y eso hice, hasta que me di cuenta que no íbamos a ninguna de las habitaciones privadas del segundo piso.
¿Por qué salíamos al parqueadero?
—¿Por qué estamos aquí? ¿lo atenderé aquí? —pregunté nerviosa.
—No, iras hasta su casa —respondió tranquilo, tecleando unas letras en su celular.
—Nunca quedamos que haría encuentros fuera del establecimiento, no me siento segura.
—Mira Maia —volteó a mirarme fríamente—. Es un cliente exclusivo, ¿sabes quiénes son los clientes exclusivos? Personas con mucho dinero, el dinero suficiente para sacarte de esta maldita vida, así que harás todo lo que él te diga. Es el mejor cliente que he teniendo y por lo que más quieras no lo jodas porque si lo haces, ni se te ocurra volver aquí.
Si antes estaba nerviosa ahora lo estaba aún más.
—Si es un cliente tan importante, porque no va otra chica...es mi primera vez, no sé qué debo de hacer —susurré.
—Exacto, eres nueva en esto. Las demás están desgastadas, tu no.
Un auto último modelo se detuvo a nuestro lado, del se bajó un chofer quien me abrió la puerta de atrás.
Quedé pasmada.
Miré fijamente el interior pensando si había otra manera, siempre la había. ¿Por qué no la encontraba? Pequeñas lagrimas empezaron a caer al recordar la razón por la que me encontraba aquí, lo que me hizo reunir fuerzas para entrar sin mirar atrás.
Agarré el borde del ajustado y corto vestido que tenía, mis manos estaban heladas y temblaban, me ordené tranquilizarme y estar lo más calmada que pudiera. Ya no podía negarme.
—Llegaras, tendrás sexo y estarás devuelta con una parte para el tratamiento. Esto es por Lucia, solo por ella —me repetía mentalmente como un mantra. Todo el camino la había pasado con mis ojos cerrados y tratando de tranquilizarme, cuando pensé que lo había logrado, las palabras de ese hombre hicieron que quisiera vomitar.
—Llegamos Srta. Williams.
—¿Debo bajarme ahora? —pregunté inocentemente.
—Sí, el señor la esperará en la sala.
Asentí un poco aturdida y abrí la puerta. Me asombré al ver lo grande, verdaderamente grande que era esta...mansión. No podía observar muy bien sus detalles, pero se notaba que era realmente hermosa.
Caminé lentamente por todo el jardín, retrasando lo inevitable. La enorme puerta que se encontraba al frente me asustaba, no sabía que podía encontrar detrás de ella.
Cuando llegué, vi que estaba entreabierta, así que entré con mucho cuidado.
Mis ojos se engrandecieron cuando vieron el recibidor.
—dios —susurré.
Era del tamaño de mi sala y esa decoración tan ostentosamente fina, gritaba los millones que seguramente debería de tener.
Mis piernas temblaban con cada paso que daba, me detuve un momento para saber cuál camino debería de tomar, era claro que aquellas escaleras dobles no me llevarían a la sala, así que opte por el camino de la izquierda. No se escuchaba absolutamente nada, lo que empezaba a inquietarme. Esta casa parecía no tener vida, aun con las decoraciones de millones de dólares.
Llegué a lo que supuse era la sala y esperé impacientemente.
Tenía mis brazos cruzados, mi pierna derecha se movía una y otra vez mientras mordía mi labio inferior de los nervios. No sabía que esperar y como debería de actuar.
¿tenía que acostarme con él en cuanto llegara? ¿primero me serviría una copa? ¿me pediría un baile? ¿hablaríamos?
—No Maia, es lo último que querría...hablar —murmuré para mi misma.
—Lo siento por la tardanza, respondía una llamada de trabajo —irrumpió violentamente una voz en el lugar.
Me tensé y cerré mis ojos, deseando que no fuera la persona que pensaba que era, esa voz era la de ese hombre...el señor Lombardi.
Me volteé temblando, tenía tanta vergüenza, quería que la tierra me tragara.
Cuando nuestros ojos conectaron, pensé que vería sorpresa en los suyos, pero estaba normal, o eso pensaba...era muy difícil saber si estaba sorprendido o no, su rostro era neutro.
—Srta. Williams, es un placer verla nuevamente —extendió su mano y dudé en agarrarla, pero lo hice y así mismo como la toqué, la solté.
—¿Placer? ¿Usted sabia que era yo? —me atreví a preguntar.
—La investigué y supe que trabaja de bailarina, contacté al dueño del lugar y me comentó sobre su nuevo trabajo, compré sus servicios y aquí esta.
Me señaló, aun teniendo su mirada fija en mí. Se me hacia inquietante y abrumador el que solo me mirara directamente a los ojos, era tan intenso que me intimidaba.
—¿Por qué? —susurré.
—Porque usted me debe dos favores, Srta. Williams y simplemente lo cobraré —se encogió de hombros despreocupado.
Señaló el mueble y me senté, el lo hizo al otro lado.
—¿Dos favores? —alcé una ceja confundida—. ¿De que habla usted?
—Hoy hice que su hija recibiera atención médica y después de darme cuenta que era la mujer que estaba buscando, pagué la suscripción, el tratamiento y justo ahora están buscando un donante, en menos de una semana lo tendrá.
Tenia los ojos abiertos como platos, no daba crédito a todo lo que estaba escuchando.
¿Quién era este hombre?
—¿Qué es lo que quiere de mí? —pregunté, levantándome del mueble, quería irme cuanto antes, nada de esto me gustaba.
—Quiero que finja ser mi novia. ');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 15, 'Capitulo 3', 'C3 —No podemos atenderla, su suscripción ha sido cancelada...lo siento.
—Mi hija se encuentra mal, solo estoy atrasada con un pago...me pondré al día en esta semana, pero por favor necesita atención —supliqué entre lágrimas, mientras la aferraba aún más a mi pecho.
La señora de la recepción miró tras de mí y negó.
—No es posible —respondió fríamente mientras tecleaba en la computadora—. Le pido que se retire de la fila, hay más personas esperando.
—¡Lo que no es posible es que no puedan atender a una niña de cinco años! —Grité, mirando a todos alrededor—. ¡Tiene ESRD! Necesita con urgencia ser atendida. ¡Llamé al médico ahora mismo! —exigí, perdiendo la cordura.
—Ya le dije que no es posible, pague la suscripción y será atendida, de lo contrario márchese antes de que llame a seguridad.
Estaba por mandarla a...freír espárragos cuando una profunda voz hizo acto de presencia. La ira que tenía fue apagada de inmediato.
— ¿Por qué tantos gritos? —preguntó alguien detrás de mí, su voz era dura y por el tono de voz, parecía estar enojado.
—Lo siento señor Lombardi, ya todo está resuelto —explicó, enderezándose en su lugar e inclinándose un poco para que su pronunciado escote fuera aún más notorio.
Me reí por sus palabras y volteé para ver al señor Lombardi.
—No, nada está resuelto —confesé, dándome de cara con un dios griego en toda la palabra—. M-Mi hija necesita atención médica, es urgente y esta señora no quiere pasarla con su pediatra.
Su presencia era fuerte e imponente y que hablar de esos ojos azules que penetraban sin compasión.
Era mi primera vez en titubear al hablarle a un hombre.
—Su suscripción ha sido cancelada por falta de pago, son las políticas de la clínica —explicó.
— ¡Dije que me pondría al día con el pago! —me defendí, sintiendo la necesidad de dejarlo en claro.
—Sígame —me ordenó, antes de empezar a caminar hacia el pasillo de consultas. Lo hice sin refutar, pues sabía que atenderían a mi niña.
Debería de darle un baile gratis.
—Entre, mi amigo la entenderá —señaló la puerta con un leve movimiento de cabeza cuando ya nos encontrábamos frente al consultorio. El pediatra era su amigo. Su mirada en ningún momento abandonó la mía—. No es correcto para una dama como usted, formar esos escándalos.
"Dama"
Hace mucho no me lo decían.
—Lo haría mil veces más si con eso aparece alguien como usted y me ayudara a que mi hija sea atendida —confesé, sintiéndome algo nerviosa—. Muchas gracias, espero algún día devolverle el favor.
—Lo farai.
Fruncí mi ceño confundida sin entender lo que acababa de decir, aun así entré al consultorio y respiré profundo, llenándome de valentía. Estaba segura de algo y era que nada bueno nos esperaría allí dentro.
—Hola Doctor —saludé con una nerviosa sonrisa.
—Hola Maia —sonrió, una sonrisa perfectamente encantadora—. ¿Cómo está el día de hoy?
Se levantó y vino hasta a mí, extendió sus brazos para recibir a mi pequeña y se la di. Lo seguí lentamente hasta la camilla, donde la acostó para empezar a revisarla.
Mis ojos se aguaron al verla, había llorado tanto que terminó por quedarse dormida, me dolía no poder darle un estilo de vida mejor o siquiera darle un futuro.
—Los medicamentos ya no están haciendo tanto efecto como antes —comenté, con la voz apagada.
—Necesita empezar con la diálisis, así nos dará tiempo para el donante —volteó a mirarme de manera afable—. Ya está en la lista de espera, solo es cuestión de tiempo.
Donde podría durar hasta un año en espera. Mi hija no aguantaría tanto, necesitaba otra manera.
—Aun no tengo el dinero —susurré, sintiendo como las lágrimas bajaban por mi rostro—. Estoy haciendo todo a mi alcance para conseguirlo.
—Has hasta lo imposible, si en una semana no empieza con el tratamiento puede morir en menos de un mes —me miró con dolor—. Lo siento, pero cada día empeorará. Le aumentaremos la dosis, puede que al hacerlo tenga más sueño y cansancio de lo normal.
Limpié mis lagrimas al ver como sus ojitos se abrían y sonreí, no permitía que me viera llorar, siempre me había mostrado fuerte ante ella y ahora no sería la excepción.
—Hermoso —susurró Luci al verlo, ambos sonreímos.
Desde que había podido cambiar a Lucia a una clínica privada, en cuanto vio por primera vez a su doctor lo había apodado hermoso, y no la culpaba, era un hombre impresionantemente atractivo, su voz era una cosa de locos.
Con el pasar del tiempo habíamos entablado una pequeña amistad dentro de la clínica.
—Hola Luci, ¿Cómo es posible que estés cada día más hermosa? —preguntó, dejando besos en sus cachetes—. Eres la niña más hermosa de todo el mundo.
Mi hija solo reía y verla hacerlo me llenaba de fuerzas. En ese momento supe que tenía que tomar la propuesta de mi jefe.
Hasta ahora solo era una dama de compañía; Algunos días iba a eventos con millonarios, aparentaba tener una relación con ellos...era lo que ellos quisieran que fuera y el resto de días, era la aclamada bailarina nocturna. No me había acostado con ninguno, pero esto estaba por cambiar, mi hija necesitaba un trasplante y yo conseguiría el dinero, claro que lo haría.
—Y tú el hombre más hermoso —se sonrojó por completo—. ¿Cierto mami?
Ambos me miraron expectante y solo pude asentir.
—Es mejor dejarla en revisión hasta mañana, aumentaremos su dosis así que hay que tenerla monitoreada.
Dejarla implicaría estar con ella toda la noche, en dos horas tenía que estar en el trabajo.
—Ah, está bien.
—Puedes irte, si pasa algo te informaremos de inmediato —estaba por negarme, pero agregó—. No harás nada estando aquí, la cuidaran muy bien, no te preocupes y ve a trabajar.
En un momento de debilidad le había contado sobre mi trabajo y había sido muy sorprendente cuando no percibí en él repulsión. Entendió perfectamente todo y se ofreció en ayudarme con algunos medicamentos que necesitaba Lucia.
Abracé a mi todo y le prometí que en la mañana estaría. Mis ojos se aguaron un poco, odiaba tener que separarme de ella.
—Muchas gracias —le di un abrazo rápido y me fui.
[...]
—¿Estas segura? —preguntó preocupada—. Habías dicho que jamás lo harías y... ¿empeoró Luci?
—Sí, Lucia está empeorando y necesito cuanto antes reunir el dinero —respiré hondo y terminé de maquillarme—. Hay una delgada línea entre dama de compañía y prostitut*, hoy la romperé.
—Tú sabes que puedo ayudarte, tengo algunos ahorros y...
—No —dije de inmediato—. Si me dieras tus ahorros, ¿con que estudiarías? No podría recibirlo, sería tan egoísta. No te preocupes.
—Pero lo hago, sabes que te amo como una hermana —agarró mis manos—. Si en mi esta ayudarte lo haré, Lucia merece vivir, tener una infancia como los demás niños. No importa lo que me digas, mañana mismo destinaré mis ahorros a tu cuenta.
Parpadeé varias veces, evitando que las lágrimas salieran y estropearan todo el maquillaje.
—Gracias Sofia —la abracé fuerte y agradecí el tener una amiga como ella—. Eres la mejor, pero sé cuánto has luchado por reunir el dinero para tus estudios, así que no los aceptaré.
Se separó abruptamente y estaba por hablar, cuando nuestro jefe entró de manera salvaje por la puerta.
—Maia, tengo a tu primer cliente —su sonrisa me daba miedo.
Todo mi cuerpo se erizo y mi corazón empezó a latir rápidamente. Enserio lo haría, enserio me convertiría en una prostitut*.
Sofia me miró impresionada y negó levemente, pero, asentí, aun cuando estaba asustada hasta la medula y empezaba a tener pequeños temblores por todo mi cuerpo. Le di una última mirada y me levanté.
—Estoy lista —alcé mi rostro y asentí.
Me pidió que lo siguiera y eso hice, hasta que me di cuenta que no íbamos a ninguna de las habitaciones privadas del segundo piso.
¿Por qué salíamos al parqueadero?
—¿Por qué estamos aquí? ¿lo atenderé aquí? —pregunté nerviosa.
—No, iras hasta su casa —respondió tranquilo, tecleando unas letras en su celular.
—Nunca quedamos que haría encuentros fuera del establecimiento, no me siento segura.
—Mira Maia —volteó a mirarme fríamente—. Es un cliente exclusivo, ¿sabes quiénes son los clientes exclusivos? Personas con mucho dinero, el dinero suficiente para sacarte de esta maldita vida, así que harás todo lo que él te diga. Es el mejor cliente que he teniendo y por lo que más quieras no lo jodas porque si lo haces, ni se te ocurra volver aquí.
Si antes estaba nerviosa ahora lo estaba aún más.
—Si es un cliente tan importante, porque no va otra chica...es mi primera vez, no sé qué debo de hacer —susurré.
—Exacto, eres nueva en esto. Las demás están desgastadas, tu no.
Un auto último modelo se detuvo a nuestro lado, del se bajó un chofer quien me abrió la puerta de atrás.
Quedé pasmada.
Miré fijamente el interior pensando si había otra manera, siempre la había. ¿Por qué no la encontraba? Pequeñas lagrimas empezaron a caer al recordar la razón por la que me encontraba aquí, lo que me hizo reunir fuerzas para entrar sin mirar atrás.
Agarré el borde del ajustado y corto vestido que tenía, mis manos estaban heladas y temblaban, me ordené tranquilizarme y estar lo más calmada que pudiera. Ya no podía negarme.
—Llegaras, tendrás sexo y estarás devuelta con una parte para el tratamiento. Esto es por Lucia, solo por ella —me repetía mentalmente como un mantra. Todo el camino la había pasado con mis ojos cerrados y tratando de tranquilizarme, cuando pensé que lo había logrado, las palabras de ese hombre hicieron que quisiera vomitar.
—Llegamos Srta. Williams.
—¿Debo bajarme ahora? —pregunté inocentemente.
—Sí, el señor la esperará en la sala.
Asentí un poco aturdida y abrí la puerta. Me asombré al ver lo grande, verdaderamente grande que era esta...mansión. No podía observar muy bien sus detalles, pero se notaba que era realmente hermosa.
Caminé lentamente por todo el jardín, retrasando lo inevitable. La enorme puerta que se encontraba al frente me asustaba, no sabía que podía encontrar detrás de ella.
Cuando llegué, vi que estaba entreabierta, así que entré con mucho cuidado.
Mis ojos se engrandecieron cuando vieron el recibidor.
—dios —susurré.
Era del tamaño de mi sala y esa decoración tan ostentosamente fina, gritaba los millones que seguramente debería de tener.
Mis piernas temblaban con cada paso que daba, me detuve un momento para saber cuál camino debería de tomar, era claro que aquellas escaleras dobles no me llevarían a la sala, así que opte por el camino de la izquierda. No se escuchaba absolutamente nada, lo que empezaba a inquietarme. Esta casa parecía no tener vida, aun con las decoraciones de millones de dólares.
Llegué a lo que supuse era la sala y esperé impacientemente.
Tenía mis brazos cruzados, mi pierna derecha se movía una y otra vez mientras mordía mi labio inferior de los nervios. No sabía que esperar y como debería de actuar.
¿tenía que acostarme con él en cuanto llegara? ¿primero me serviría una copa? ¿me pediría un baile? ¿hablaríamos?
—No Maia, es lo último que querría...hablar —murmuré para mi misma.
—Lo siento por la tardanza, respondía una llamada de trabajo —irrumpió violentamente una voz en el lugar.
Me tensé y cerré mis ojos, deseando que no fuera la persona que pensaba que era, esa voz era la de ese hombre...el señor Lombardi.
Me volteé temblando, tenía tanta vergüenza, quería que la tierra me tragara.
Cuando nuestros ojos conectaron, pensé que vería sorpresa en los suyos, pero estaba normal, o eso pensaba...era muy difícil saber si estaba sorprendido o no, su rostro era neutro.
—Srta. Williams, es un placer verla nuevamente —extendió su mano y dudé en agarrarla, pero lo hice y así mismo como la toqué, la solté.
—¿Placer? ¿Usted sabia que era yo? —me atreví a preguntar.
—La investigué y supe que trabaja de bailarina, contacté al dueño del lugar y me comentó sobre su nuevo trabajo, compré sus servicios y aquí esta.
Me señaló, aun teniendo su mirada fija en mí. Se me hacia inquietante y abrumador el que solo me mirara directamente a los ojos, era tan intenso que me intimidaba.
—¿Por qué? —susurré.
—Porque usted me debe dos favores, Srta. Williams y simplemente lo cobraré —se encogió de hombros despreocupado.
Señaló el mueble y me senté, el lo hizo al otro lado.
—¿Dos favores? —alcé una ceja confundida—. ¿De que habla usted?
—Hoy hice que su hija recibiera atención médica y después de darme cuenta que era la mujer que estaba buscando, pagué la suscripción, el tratamiento y justo ahora están buscando un donante, en menos de una semana lo tendrá.
Tenia los ojos abiertos como platos, no daba crédito a todo lo que estaba escuchando.
¿Quién era este hombre?
—¿Qué es lo que quiere de mí? —pregunté, levantándome del mueble, quería irme cuanto antes, nada de esto me gustaba.
—Quiero que finja ser mi novia. ');

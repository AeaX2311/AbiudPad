USE [AbiudPad]
GO

--------------------------------------------TIPOS DE MEMBRESIA
INSERT INTO w_tipos_memebresias (descripcion) VALUES ('Basica')--1
INSERT INTO w_tipos_memebresias (descripcion) VALUES ('Premium')--2
INSERT INTO w_tipos_memebresias (descripcion) VALUES ('Premium+')--3

--------------------------------------------USUARIOS QUE SON AUTORES
INSERT INTO w_usuarios(nombre, correo_electronico, fecha_nacimiento, contrasenia, tipo_usuario) VALUES('Valeria O.', 'valeria@abiudpad.example', GETDATE(), 'AQAAAAEAACcQAAAAEBrfe5xBLP831xArdMt4GmYKK0vVgzaq6cvVp1svge9qeAfb2yp0pWCWIk3LbCV/Vw==', 'A')
INSERT INTO w_usuarios(nombre, correo_electronico, fecha_nacimiento, contrasenia, tipo_usuario) VALUES('Octavio R.', 'octavio@abiudpad.example', GETDATE(), 'AQAAAAEAACcQAAAAEAmacAHzzCmLbD7d4vAAO3oCPfHS8reVmRkXwAXSm1qRTm7kBy7ei7PhWwjtzoROcw==', 'A')
INSERT INTO w_usuarios(nombre, correo_electronico, fecha_nacimiento, contrasenia, tipo_usuario) VALUES('Inés T.', 'ines@abiudpad.example', GETDATE(), 'AQAAAAEAACcQAAAAECV6wAt5boUAeu15/27gJ+IEHXULVsvwMxy+qbPm7gh+1ih39AhWb/A9PLLf6r3IHA==', 'A')
INSERT INTO w_usuarios(nombre, correo_electronico, fecha_nacimiento, contrasenia, tipo_usuario) VALUES('Rodrigo P.', 'rodrigo@abiudpad.example', GETDATE(), 'AQAAAAEAACcQAAAAEKWPTLGK80MFTCwlC3TZq2y9BxtxuyhZ3Mf4KZrpSw2ubLyGsVAr18qf18dSxZTMzw==', 'A')
INSERT INTO w_usuarios(nombre, correo_electronico, fecha_nacimiento, contrasenia, tipo_usuario) VALUES('Camila L.', 'camila@abiudpad.example', GETDATE(), 'AQAAAAEAACcQAAAAEEZ4GyaJexNiEW7d7zHSjNw8Wy1iodjdtqlhZCgr7IlV9BVgELU7D2JJA4c2FnLhnw==', 'A')
INSERT INTO w_usuarios(nombre, correo_electronico, fecha_nacimiento, contrasenia, tipo_usuario) VALUES('Mateo G.', 'mateo@abiudpad.example', GETDATE(), 'AQAAAAEAACcQAAAAEMwX/MijYPTMu3C4FezaX4jDc0RCzlHxLzpZfqe51LGWF6t9O3AIPLPfqpZv4WGEyQ==', 'A')
INSERT INTO w_usuarios(nombre, correo_electronico, fecha_nacimiento, contrasenia, tipo_usuario) VALUES('Renata S.', 'renata@abiudpad.example', GETDATE(), 'AQAAAAEAACcQAAAAEJuvjYMxCGNTzoNPLRzH2UdsEl1fSgWRgXrdwsfEToqUyot9hCNizjw+/lMsFN+vgQ==', 'A')
INSERT INTO w_usuarios(nombre, correo_electronico, fecha_nacimiento, contrasenia, tipo_usuario) VALUES('Bruno H.', 'bruno@abiudpad.example', GETDATE(), 'AQAAAAEAACcQAAAAEI6SVQl01V95Q9Kh9stJrmPoOUAxD+I9Wzn5HzrJXuZUvc64CFmtdgtpk3stpnj4tw==', 'A')
INSERT INTO w_usuarios(nombre, correo_electronico, fecha_nacimiento, contrasenia, tipo_usuario) VALUES('Lucía F.', 'lucia@abiudpad.example', GETDATE(), 'AQAAAAEAACcQAAAAENhXn/LMp/0w0BvAtkNUa5ArAPOJpISdMt2he47G3HhFk+N9xIAsLd1ttF8kO8ITzg==', 'L')


--------------------------------------------LIBROS
INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(1, 'La Patrulla Cometa', 'PatrullaCometa.svg', 5, 1, 397, 'Tres amigos y un perro robot defienden su pueblo costero de la chatarra espacial que cae cada verano. Una historia ligera de aventuras y amistad.', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(2, 'Órbita de exilio', 'OrbitaExilio.svg', 5, 8.2, 48600, 'Dana Ibarra pilotea cargueros entre los asteroides hasta que se niega a transportar armas. Ahora toda la flota la busca y su única salida es una estación olvidada.', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(3, 'La forjadora del volcán', 'ForjadoraVolcan.svg', 5, 1, 397, 'Itzel es herrera en un pueblo al pie de un volcán dormido. Cuando alguien roba el fuego sagrado de la montaña, ella deberá subir a la cima para devolverlo.', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(4, 'Ecos de Véspera', 'EcosVespera.svg', 4.5, 3, 117000, 'En el planeta Véspera los ecos tardan días en apagarse. Dos cartógrafas rivales descubren un mensaje que nadie debió escuchar.', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(5, 'La carta sin remitente', 'CartaSinRemitente.svg', 3.8, 1.9, 57800, 'Cada lunes, Julia recibe una carta sin remitente que describe lo que pasará esa semana. Lo difícil no es creerlo, sino decidir si quiere cambiarlo.', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(6, 'La lavandería de los martes', 'LavanderiaMartes.svg', 4.9, 3, 3700000, 'Emilia y Joaquín solo coinciden los martes en la lavandería del barrio, y siempre pelean por la misma secadora. Hasta que una calceta perdida lo cambia todo.', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(7, 'Apuntes de otoño', 'ApuntesOtono.svg', 4.8, 4.5, 6800000, 'Dos estudiantes que no se soportan descubren que llevan meses escribiéndose notas anónimas en el mismo libro de la biblioteca.', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(8, 'Bicicletas y otros desastres', 'BicicletasDesastres.svg', 3.2, 0.5, 23011, 'Una panadera que nunca aprendió a andar en bicicleta y el dueño del taller de enfrente hacen un trato: clases a cambio de pan dulce.', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(1, 'El cartógrafo de islas flotantes', 'CartografoIslas.svg', 3.2, 2, 39337, 'En un archipiélago de islas que flotan y cambian de lugar cada noche, Tomás tiene siete días para llegar a la única que nadie ha pisado.', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(1, 'Brújula y bandera', 'BrujulaBandera.svg', 4, 2, 3900, 'Elena es la cadete más joven de la flota aérea. En su primera misión descubre que la brújula de su barco señala hacia algo que la flota prefiere ocultar.', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(6, 'El club de las linternas', 'ClubLinternas.svg', 3.1, 0.5, 203000, 'Cuatro amigos exploran de noche los túneles abandonados bajo su pueblo. Lo que encuentran es un secreto que el pueblo entero ha olvidado.', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(7, 'Dos espías y un solo café', 'EspiasCafe.svg', 4.5, 3, 39447, 'Dos agentes de agencias rivales reciben la misma misión: vigilar una cafetería. Ninguno sabe que el otro también es espía, y los dos piden siempre el último croissant.', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(8, 'Constelación de bolsillo', 'ConstelacionBolsillo.svg', 3.5, 1, 303300, 'Ari encontró una constelación diminuta atrapada en un frasco. Ahora alguien quiere recuperarla, y el cielo de su ciudad empieza a quedarse sin estrellas.', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(4, 'Semillas de Kepler', 'SemillasKepler.svg', 4.5, 2, 30030, 'A bordo de una nave generacional, la botánica Nadia descubre que las semillas que cuidan no vienen de la Tierra. Alguien las sembró para ellos.', GETDATE())

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(4, 'La casa del faro', 'CasaFaro.svg', 2.5, 0.3, 3400, 'Maite vuelve al pueblo de su infancia para vender la casa del faro que heredó de su abuela. Una llave oxidada y un viejo amigo la harán dudar.', GETDATE())

--INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
--VALUES(1, '', '.jpg', 4.5, 3, 3000, '', '', GETDATE())

-- Historias pagadas: los libros del primer autor
UPDATE w_libros SET es_historia_pagada = 1 WHERE id_usuario_autor = 1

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
VALUES (1, 1, 'Capitulo 1', 'Bahía Lenta era el pueblo más tranquilo de la costa, salvo en agosto, cuando empezaban a caer pedazos de satélites viejos.
Nico despertó con el ruido de algo que rodaba por el techo.
—Tuerca, ¿escuchaste eso? —preguntó a su perro robot.
Tuerca movió la antena, encendió una luz verde y ladró dos veces: sí, lo había escuchado.
En el patio encontraron una pieza brillante, todavía tibia, que zumbaba como si tuviera hambre.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 1, 'Capitulo 2', 'Mara llegó en bicicleta con su caja de herramientas y Leo con un cuaderno lleno de dibujos de naves.
—Eso no es basura —dijo Leo—. Es un motor de orientación.
—Entonces está buscando algo —respondió Mara.
La pieza giró sola y apuntó hacia el faro. Tuerca gruñó por primera vez en su vida.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 1, 'Capitulo 3', 'En el faro había una montaña de chatarra que se movía como un animal dormido.
—Plan A: no despertarla —susurró Nico.
Leo tropezó con una lata. La montaña abrió dos ojos hechos de faros de coche.
Mara sacó una llave inglesa, Leo su linterna y Nico silbó la señal secreta de la patrulla.
Tuerca corrió en círculos hasta que la criatura se mareó y se sentó en la arena.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (4, 1, 'Capitulo 4', 'La criatura no era mala; solo estaba perdida. Su motor de orientación era la pieza que habían encontrado.
Mara la ajustó con tres vueltas de tuerca y un poco de cinta.
La montaña de chatarra se elevó despacio, saludó con una antena y volvió hacia las estrellas.
—¿Crees que regrese? —preguntó Leo.
—Cada agosto —dijo Nico, sonriendo—. Y la Patrulla Cometa estará lista.');

-- LIBRO 2
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 2, 'Capitulo 1', 'El contrato decía «maquinaria agrícola», pero las cajas de la bodega tres tenían el sello de la Compañía Minera del Cinturón.
Dana abrió una con la palanca y encontró rifles nuevos, todavía envueltos en espuma.
—No pienso llevar esto a Ceres —dijo por el radio.
Del otro lado hubo silencio, y luego una voz tranquila: —Entonces no llegarás a ningún lado.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 2, 'Capitulo 2', 'Apagó el transpondedor y desvió la nave hacia la sombra de un asteroide.
Su copiloto, un viejo sistema de navegación al que llamaba Abuelo, protestó con un pitido largo.
—Ya sé que es ilegal —dijo Dana—. También es lo correcto.
Tres puntos rojos aparecieron en el radar. La flota había llegado antes de lo esperado.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 2, 'Capitulo 3', 'La estación Remanso llevaba veinte años abandonada, pero sus luces se encendieron cuando Dana se acercó.
Una mujer con overol remendado la esperaba en el muelle.
—Llegas tarde —le dijo—. Te esperábamos desde que dijiste que no.
Dana entendió que no era la primera en negarse, y que tal vez no estaba sola.');

-- LIBRO 3
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 3, 'Capitulo 1', 'En Tlalpetl todos sabían que el volcán dormía gracias al fuego que ardía en el templo de la cima.
Itzel no creía en esas historias; creía en el martillo, el yunque y el hierro bien templado.
Hasta que una mañana la fragua se apagó sola, la tierra tembló y el humo volvió a salir de la montaña.
—Alguien robó el fuego —dijo su abuela—. Y solo una forjadora puede cargarlo.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 3, 'Capitulo 2', 'El camino a la cima estaba cubierto de ceniza tibia.
A mitad de la subida, un coyote de ojos dorados se sentó frente a ella.
—Muchos suben a pedirle algo a la montaña —dijo el coyote—. Pocos suben a devolverle algo.
Itzel apretó el martillo. —Entonces vengo a ser de las pocas.
El coyote sonrió y le mostró un sendero que no aparecía en ningún mapa.');

-- LIBRO 4
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 4, 'Capitulo 1', 'En Véspera, si gritabas en el valle, el eco te respondía tres días después.
Alma había aprendido a trazar mapas escuchando: cada eco tenía la forma del lugar que lo devolvía.
Esa mañana escuchó uno que no había gritado nadie del campamento.
—Si alguien encuentra esto, no regresen a la ciudad —decía una voz conocida.
Era su propia voz.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 4, 'Capitulo 2', 'Sofía, la cartógrafa del otro equipo, la encontró sentada junto al micrófono.
—También lo escuchaste —dijo Sofía, sin saludar.
—Es mi voz —respondió Alma—. Pero yo nunca dije eso.
Se miraron un momento. Llevaban años compitiendo por los mismos mapas.
—Entonces vamos a averiguarlo juntas —dijo Sofía—. Aunque me cueste admitirlo.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 4, 'Capitulo 3', 'Siguieron el eco hasta un cañón donde el viento sonaba como un coro.
Allí encontraron una grabadora vieja con el nombre de Alma escrito en la carcasa.
—Viene del futuro, o de algo parecido —murmuró Sofía.
Alma apretó el botón de grabar. Sabía lo que tenía que decir, aunque todavía no sabía por qué.');

-- LIBRO 5
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 5, 'Capitulo 1', 'La primera carta llegó un lunes de lluvia: «El miércoles se te romperá el paraguas. Compra otro rojo».
Julia se rio y la guardó en un cajón.
El miércoles, el viento dobló su paraguas en la esquina de la librería.
En el escaparate había uno rojo.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 5, 'Capitulo 2', 'La segunda carta era más larga y hablaba de un chico que leía poesía en el autobús de las siete.
«No te sientes junto a él», decía. «Todavía no».
Julia pasó la semana mirando al chico de reojo. Leía a una poeta que ella también amaba.
El viernes estuvo a punto de hablarle, pero recordó la carta y se quedó callada.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 5, 'Capitulo 3', 'La tercera carta no traía instrucciones, solo una frase: «Ahora decide tú».
Julia subió al autobús de las siete con el corazón acelerado.
El chico levantó la vista y le ofreció el asiento vacío.
—Creo que tenemos el mismo libro —dijo ella.
En su bolsa, sin que lo supiera, había un sobre en blanco esperando a ser escrito.');

-- LIBRO 6
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 6, 'Capitulo 1', 'La secadora número cuatro era la única que secaba bien, y Emilia llevaba tres martes perdiéndola contra el mismo vecino.
—Llegué primero —dijo Joaquín, con una sonrisa insoportable.
—Llegaste corriendo, que es distinto.
La encargada, doña Chela, subió el volumen del radio para no escucharlos.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 6, 'Capitulo 2', 'Esa noche, al doblar su ropa, Emilia encontró una calceta que no era suya: verde, con dinosaurios.
El martes siguiente la dejó sobre la secadora cuatro con una nota: «Creo que esto es tuyo. Bonitos dinosaurios».
Joaquín se puso rojo hasta las orejas.
—Es de mi sobrino —mintió.
—Claro —respondió Emilia, y por primera vez le dejó la secadora sin pelear.');

-- LIBRO 7
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 7, 'Capitulo 1', 'En la página 112 del libro de historia había una nota a lápiz: «Si estás leyendo esto, también odias este capítulo».
Regina contestó debajo: «Lo odio, pero el examen es el jueves».
Una semana después había una respuesta: «Te paso mis resúmenes si me dices qué banda escuchas».');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 7, 'Capitulo 2', 'Las notas se volvieron cartas cortas. Hablaban de música, de miedo al futuro y de lo difícil que era explicar las cosas en voz alta.
Mientras tanto, en clase, Regina discutía cada día con Andrés, el chico que siempre levantaba la mano antes que ella.
—Eres insoportable —le dijo un día.
—Tú también —respondió él—. Por cierto, ¿ya terminaste el libro de historia?');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 7, 'Capitulo 3', 'Regina tardó un segundo en entender.
Andrés sacó del bolsillo un lápiz mordido, el mismo que había dejado marcas en la página 112.
—Pensé que si sabías que era yo, dejarías de escribir —admitió.
Ella abrió el libro y escribió, frente a él: «Sigue siendo insoportable. Pero me gusta la banda».');

-- LIBRO 8
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 8, 'Capitulo 1', 'Marisol tenía treinta y dos años, una panadería y un secreto: no sabía andar en bicicleta.
Lo descubrió Germán, el del taller de enfrente, cuando la vio empujar una bici nueva durante tres cuadras.
—Te enseño —ofreció—. A cambio de conchas de vainilla.
—Trato —dijo ella—. Pero si me caigo, me regalas el casco.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 8, 'Capitulo 2', 'La primera clase terminó con Marisol dentro de un arbusto y Germán riéndose tanto que se sentó en la banqueta.
—Tienes que mirar al frente, no al suelo —le dijo.
—Eso dicen todos los que ya saben —respondió ella, quitándose hojas del cabello.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 8, 'Capitulo 3', 'Al tercer domingo, Marisol pedaleó sola hasta el final de la calle.
Cuando regresó, Germán la esperaba con un casco nuevo envuelto en papel de estraza.
—No te caíste —dijo él.
—Entonces el casco es un regalo —respondió ella—, y las conchas también.');

-- LIBRO 9
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 9, 'Capitulo 1', 'En el archipiélago de Aire, las islas se movían cada noche como barcos sin ancla.
Tomás había heredado de su madre un mapa que se redibujaba solo al amanecer.
Esa mañana apareció una isla nueva en el borde del papel, con una sola palabra: «Ven».
El mapa también marcaba un plazo: siete días.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 9, 'Capitulo 2', 'Para cruzar el mar de nubes necesitaba un globo, y el único disponible era del capitán Rulfo, que no prestaba nada.
—Te lo cambio por el mapa —dijo el capitán.
—El mapa no se vende —respondió Tomás—, pero puedo llevarlo a usted conmigo.
El capitán lo pensó mucho. Luego sacó su gorra más vieja y dijo: —Zarpamos al anochecer.');

-- LIBRO 10
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 10, 'Capitulo 1', 'La flota aérea de Puerto Alto nunca había aceptado a una cadete de diecisiete años, hasta Elena.
Le entregaron una brújula de bronce y una orden: no perderla.
—La brújula marca el norte —dijo la capitana Rivas—. Nosotros marcamos el rumbo.
Esa noche, la aguja dejó de apuntar al norte y señaló hacia las nubes del sur.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 10, 'Capitulo 2', 'Elena le contó a Pablo, el timonel, lo que había visto.
—Las brújulas no se equivocan —dijo él—. Las personas sí.
Juntos revisaron los registros de vuelo y encontraron rutas tachadas, siempre hacia el sur.
Alguien había borrado un lugar entero de los mapas.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 10, 'Capitulo 3', 'Cuando la capitana los descubrió, Elena esperaba un castigo.
Rivas cerró la puerta y bajó la voz: —Yo también vi la aguja, hace veinte años.
Sacó de su chaqueta una brújula idéntica, gastada por el tiempo.
—Si van a seguirla, háganlo bien. Mañana el barco cambia de rumbo.');

-- LIBRO 11
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 11, 'Capitulo 1', 'El club tenía cuatro reglas: llevar linterna, no ir solo, no contarle a nadie y volver antes de las once.
Esa noche, Rocío rompió la tercera regla sin querer: su hermano menor la siguió hasta la entrada del túnel.
—Si no me dejan ir, le digo a mamá —amenazó Beto.
El club votó. Ahora eran cinco.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 11, 'Capitulo 2', 'Los túneles olían a tierra mojada y a algo dulce, como canela.
En una pared encontraron dibujos de niños con linternas, firmados con fechas de hace cincuenta años.
—Hubo otro club —dijo Rocío.
Beto apuntó con su linterna al final del pasillo. Había una puerta de madera, y estaba entreabierta.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 11, 'Capitulo 3', 'Detrás de la puerta había una biblioteca pequeña, intacta, con cuadernos escritos por los niños del otro club.
Contaban cómo habían salvado los libros del pueblo durante una inundación.
Rocío entendió que nadie los había vuelto a buscar.
—Nueva regla —dijo—: esto sí se lo vamos a contar a todos.');

-- LIBRO 12
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 12, 'Capitulo 1', 'La misión de Ximena era sencilla: sentarse junto a la ventana de la cafetería Grano Fino y anotar quién entraba.
El problema era el hombre del suéter gris que pedía el último croissant cada mañana, justo antes que ella.
—Buen día —dijo él, con media sonrisa.
—Lo sería con un croissant —respondió ella.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 12, 'Capitulo 2', 'Al tercer día, Ximena notó que el hombre también anotaba cosas en una libreta.
Al cuarto, se dio cuenta de que él la miraba cada vez que ella anotaba algo.
—Sabes que yo sé que tú sabes, ¿verdad? —le dijo él al fin, en voz baja.
—No tengo idea de qué hablas —mintió ella, y le robó el croissant del plato.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 12, 'Capitulo 3', 'El verdadero sospechoso entró el viernes, pidió un café y dejó un sobre bajo la taza.
Ximena y el hombre del suéter se levantaron al mismo tiempo.
—¿Trabajo en equipo? —propuso él.
—Solo por hoy —dijo ella—. Y el croissant de mañana es mío.');

-- LIBRO 13
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 13, 'Capitulo 1', 'Ari encontró el frasco en el mercado de pulgas, entre llaves viejas y discos rayados.
Dentro brillaban siete puntitos de luz que formaban un caballo pequeño.
—Es una constelación —dijo el vendedor—. Se le cayó al cielo hace años.
Esa noche, por primera vez, Ari notó que en el cielo faltaba una figura.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 13, 'Capitulo 2', 'Al día siguiente llegó a su puerta una mujer con abrigo azul y guantes plateados.
—Vengo por el caballo —dijo con amabilidad—. El cielo lo extraña.
Ari abrazó el frasco. Había hablado con esas estrellas toda la noche y le habían contado historias.
—Puedo devolverlo —respondió—, pero quiero acompañarlo.
La mujer sonrió como si esa fuera la respuesta correcta.');

-- LIBRO 14
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 14, 'Capitulo 1', 'La nave Kepler llevaba ochenta años viajando, y Nadia había pasado la mitad de su vida en el invernadero.
Conocía cada semilla del archivo, o eso creía.
Esa mañana germinó una que no estaba en ningún registro: una hoja azul que se movía hacia la voz humana.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 14, 'Capitulo 2', 'Lo consultó con Íker, el ingeniero que siempre se quejaba del olor a tierra.
—Las plantas no escuchan —dijo él.
La hoja se giró hacia él y se cerró, ofendida.
Íker tragó saliva. —Retiro lo dicho.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 14, 'Capitulo 3', 'Los registros antiguos mostraban que el cajón de esas semillas se había agregado en pleno viaje, cuando la nave pasó cerca de un cometa.
—Alguien nos las dejó —dijo Nadia.
—O nos las prestó —respondió Íker.
Afuera, por la ventana, un punto de luz cambió de rumbo y empezó a seguirlos.');

-- LIBRO 15
INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (1, 15, 'Capitulo 1', 'La casa del faro olía igual que hace quince años: a sal, a madera y a pan tostado.
Maite había venido solo a firmar papeles. El comprador llegaba el lunes.
En el cajón de la cocina encontró una llave oxidada con una etiqueta: «Para cuando vuelvas».');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (2, 15, 'Capitulo 2', 'La llave no abría ninguna puerta de la casa.
Fue Gabriel, su mejor amigo de la infancia y ahora pescador, quien la reconoció.
—Es del faro —dijo—. Tu abuela la guardaba para ti.
Subieron los ciento veinte escalones discutiendo, como cuando tenían diez años.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido)
VALUES (3, 15, 'Capitulo 3', 'Arriba, junto a la lámpara apagada, había una caja con cartas que su abuela nunca envió.
Todas empezaban igual: «Querida Maite, hoy el mar estaba tranquilo y pensé en ti».
Maite se sentó en el suelo a leerlas mientras Gabriel encendía la lámpara.
El lunes, cuando llegó el comprador, la casa ya no estaba en venta.');

-------------------------------------------------------------LIBRO COMUNIDAD (usuario 10, libro 16, categorias 16-20)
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
GO

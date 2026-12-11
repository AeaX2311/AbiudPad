-- Stage 1 security: passwords are stored as ASP.NET Core Identity PasswordHasher (PBKDF2) hashes.
-- Widens the column (a hash is 84 chars) and replaces the seed users' plaintext demo password
-- with a precomputed hash of the same demo password. Users created by hand keep their plaintext
-- value and can no longer log in: re-register them or delete them.
-- Seed users are matched by id (1-10), which is the same in the old and the current seed.
USE AbiudPad
GO

ALTER TABLE w_usuarios ALTER COLUMN contrasenia VARCHAR(255) NOT NULL;
GO

UPDATE w_usuarios SET contrasenia = 'AQAAAAEAACcQAAAAEBrfe5xBLP831xArdMt4GmYKK0vVgzaq6cvVp1svge9qeAfb2yp0pWCWIk3LbCV/Vw==' WHERE id_usuario = 1;
UPDATE w_usuarios SET contrasenia = 'AQAAAAEAACcQAAAAEAmacAHzzCmLbD7d4vAAO3oCPfHS8reVmRkXwAXSm1qRTm7kBy7ei7PhWwjtzoROcw==' WHERE id_usuario = 2;
UPDATE w_usuarios SET contrasenia = 'AQAAAAEAACcQAAAAECV6wAt5boUAeu15/27gJ+IEHXULVsvwMxy+qbPm7gh+1ih39AhWb/A9PLLf6r3IHA==' WHERE id_usuario = 3;
UPDATE w_usuarios SET contrasenia = 'AQAAAAEAACcQAAAAEKWPTLGK80MFTCwlC3TZq2y9BxtxuyhZ3Mf4KZrpSw2ubLyGsVAr18qf18dSxZTMzw==' WHERE id_usuario = 4;
UPDATE w_usuarios SET contrasenia = 'AQAAAAEAACcQAAAAEEZ4GyaJexNiEW7d7zHSjNw8Wy1iodjdtqlhZCgr7IlV9BVgELU7D2JJA4c2FnLhnw==' WHERE id_usuario = 5;
UPDATE w_usuarios SET contrasenia = 'AQAAAAEAACcQAAAAEMwX/MijYPTMu3C4FezaX4jDc0RCzlHxLzpZfqe51LGWF6t9O3AIPLPfqpZv4WGEyQ==' WHERE id_usuario = 6;
UPDATE w_usuarios SET contrasenia = 'AQAAAAEAACcQAAAAEJuvjYMxCGNTzoNPLRzH2UdsEl1fSgWRgXrdwsfEToqUyot9hCNizjw+/lMsFN+vgQ==' WHERE id_usuario = 7;
UPDATE w_usuarios SET contrasenia = 'AQAAAAEAACcQAAAAEI6SVQl01V95Q9Kh9stJrmPoOUAxD+I9Wzn5HzrJXuZUvc64CFmtdgtpk3stpnj4tw==' WHERE id_usuario = 8;
UPDATE w_usuarios SET contrasenia = 'AQAAAAEAACcQAAAAENhXn/LMp/0w0BvAtkNUa5ArAPOJpISdMt2he47G3HhFk+N9xIAsLd1ttF8kO8ITzg==' WHERE id_usuario = 9;
UPDATE w_usuarios SET contrasenia = 'AQAAAAEAACcQAAAAENX6+0cG0EeHkGsIjO+kI8wKpVA0x1ld2Lu2nubmPZ23mIp+i/8GZMhWQXzc/rjvAQ==' WHERE id_usuario = 10;
GO

-- Check: no seed user should keep a short (plaintext) value
SELECT correo_electronico, LEN(contrasenia) AS largo FROM w_usuarios;
GO

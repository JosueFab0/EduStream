-- Agrega una segunda cuenta de profesor y dos cursos a edustream_db existente.
-- La contraseña de demostración de esta cuenta es 123456.
USE edustream_db;

INSERT INTO usuarios(nombre,email,password,rol)
SELECT 'María Profesora','maria@edustream.com',
       'pbkdf2$210000$RWR1U3RyZWFtRGVtbzIwMjY=$EmzvWQI5CGb+AKL+p/Z0ltUUCT0BsPIIV1+5B/AeBg0=',
       'PROFESOR'
WHERE NOT EXISTS (
    SELECT 1 FROM usuarios WHERE email='maria@edustream.com'
);

INSERT INTO cursos(nombre_curso,descripcion,id_profesor)
SELECT 'Fundamentos de SQL',
       'Consultas, tablas y relaciones en bases de datos.',
       u.id_usuario
FROM usuarios u
WHERE u.email='maria@edustream.com'
  AND NOT EXISTS (
      SELECT 1 FROM cursos c
      WHERE c.id_profesor=u.id_usuario AND c.nombre_curso='Fundamentos de SQL'
  );

INSERT INTO cursos(nombre_curso,descripcion,id_profesor)
SELECT 'Programación Orientada a Objetos',
       'Clases, objetos, herencia e interfaces con Java.',
       u.id_usuario
FROM usuarios u
WHERE u.email='maria@edustream.com'
  AND NOT EXISTS (
      SELECT 1 FROM cursos c
      WHERE c.id_profesor=u.id_usuario
        AND c.nombre_curso='Programación Orientada a Objetos'
  );

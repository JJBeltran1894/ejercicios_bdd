-- ===================================================
-- TALLER 2 FUNDAMENTOS DE BASES DE DATOS
-- Realizado por: Juan Jose Beltran
-- Motor: PostgreSQL
-- ===================================================

-- NOTA: En Postgres, las bases de datos no se pueden crear y usar en el mismo script 
-- como en MySQL (USE). Primero se debe crear la BD manualmente o ejecutarlo en el esquema 'public'.

-- Parte 1: Creacion tabla estudiantes
-- Diferencia: PostgreSQL recomienda usar VARCHAR o TEXT indistintamente.
drop table if exists estudiantes;

create table estudiantes(
	id_estudiante INT,
	nombres VARCHAR(50),
	apellidos VARCHAR(50),
	edad INT,
	curso VARCHAR(50),
	fecha_registro VARCHAR(10)
);

-- Parte 2: Definicion de la Clave Primaria
alter table estudiantes add primary key (id_estudiante);

-- Parte 3: Insercion inicial de datos

-- Inserts individuales

insert into estudiantes values (1, 'Juan', 'Perez', 20, 'Programación', '2023-05-12');
insert into estudiantes values (2, 'Maria', 'Garcia', 22, 'Base de Datos', '2024-08-15');
insert into estudiantes values (3, 'Carlos', 'Lopez', 19, 'Sistemas Operativos', '2025-11-20');
insert into estudiantes values (4, 'Juan', 'Perez', 20, 'Ciberseguridad', '2026-03-25');
insert into estudiantes values (5, 'Luis', 'Rodriguez', 23, 'Inteligencia Artificial', '2024-12-01');
insert into estudiantes values (6, 'Maria', 'Garcia', 22, 'Desarrollo Web', '2026-05-12');
insert into estudiantes values (7, 'Pedro', 'Gomez', 24, 'Redes', '2023-02-10');

-- Inserts individuales anidados

insert into estudiantes values 
(8, 'Jorge', 'Torres', 22, 'Analítica de Datos', '2024-06-15'),
(9, 'Sofia', 'Ruiz', 19, 'Estructura de Datos', '2025-01-30'),
(10, 'Andres', 'Morales', 29, 'Gestión de Proyectos', '2023-09-22'),
(11, 'Carlos', 'Lopez', 19, 'Programación', '2026-04-10'),
(12, 'Valeria', 'Castro', 20, 'Diseño UX', '2025-07-04'),
(13, 'Andres', 'Morales', 30, 'Cloud Computing', '2026-05-12'),
(14, 'Ricardo', 'Mendoza', 23, 'Minería de Datos', '2024-03-18'),
(15, 'Fernanda', 'Pinto', 20, 'Matemática Discreta', '2026-02-28');

-- Parte 4 - Consultas SELECT

-- 1 Mostrar todos los registros.

select * from estudiantes;

-- 2 Mostrar solo nombres y apellidos

select nombres, apellidos from estudiantes;

-- 3 Mostrar estudiantes mayores de 18 años

select * from estudiantes where edad >= 18;

-- 4 Mostrar estudiantes con edad entre 18 y 25 años

select * from estudiantes where edad >= 18 and edad <= 25;

select * from estudiantes where edad between 18 and 25;

-- 5 Mostrar estudiantes del curso de Base de datos

select * from estudiantes where curso = 'Base de Datos';

-- 6 Mostrar estudiantes registrados después del 2026-03-01

select * from estudiantes where fecha_registro > '2026-03-01';

-- 7 Mostrar estudiantes registrados entre 2026-01-01 y 2026-04-30

select * from estudiantes where fecha_registro >= '2026-01-01' and fecha_registro <= '2026-04-30';
select * from estudiantes where fecha_registro between '2026-01-01' and '2026-04-30';


-- Parte 5 - UPDATE

-- Cambiar curso

update estudiantes set curso = 'Minería de Datos' where id_estudiante = 14;
update estudiantes set curso = 'Redes' where id_estudiante = 8;
update estudiantes set curso = 'Matemática Discreta' where nombres = 'Sofia' and apellidos = 'Ruiz';
update estudiantes set curso = 'Programación' where curso = 'Desarrollo Web';
update estudiantes set curso = 'Computacion en la Nube' where curso = 'Cloud Computing';

-- Cambiar edad

update estudiantes set edad = 22 where id_estudiante = 11;
update estudiantes set edad = 20 where nombres = 'Carlos' and apellidos = 'Lopez';
update estudiantes set edad = 25 where nombres = 'Pedro' and apellidos = 'Gomez';
update estudiantes set edad = 24 where edad = 23;
update estudiantes set edad = 24 where fecha_registro = '2025-07-04';

-- Cambiar fecha_registro
update estudiantes set fecha_registro = '2026-01-10' where id_estudiante = 2;
update estudiantes set fecha_registro = '2023-04-19' where id_estudiante = 3;
update estudiantes set fecha_registro = '2025-12-02' where id_estudiante = 4;
update estudiantes set fecha_registro = '2024-03-03' where id_estudiante = 5;
update estudiantes set fecha_registro = '2023-08-27' where nombres = 'Jorge' and apellidos = 'Torres';

-- Cambiar apellidos
update estudiantes set apellidos = 'Diaz' where id_estudiante = 7;
update estudiantes set apellidos = 'Cadena' where id_estudiante = 8;
update estudiantes set apellidos = 'Rodriguez' where id_estudiante = 9;
update estudiantes set apellidos = 'Baez' where apellidos = 'Perez'and fecha_registro = '2025-12-02';
update estudiantes set apellidos = 'Garces' where nombres = 'Maria' and apellidos = 'Perez';

-- Cambiar varios campos al mismo tiempo
update estudiantes set nombres = 'Pedro', apellidos = 'Picapiedra', curso = 'Plataformas Low-Code' where id_estudiante = 11;
update estudiantes set nombres = 'Jose', apellidos = 'Alaba', curso = 'Matemática Discreta' where id_estudiante = 5;
update estudiantes set curso = 'Mineria de Datos', fecha_registro = '2026-03-01'where id_estudiante = 12;
update estudiantes set apellidos = 'Cardenas', fecha_registro = '2025-08-10'where id_estudiante = 8;
update estudiantes set nombres = 'Alvaro', apellidos = 'Mesias', edad = 26 where id_estudiante = 10;

-- Parte 6: Eliminacion de registros - DELETE

delete from estudiantes where id_estudiante = 10;
delete from estudiantes where curso = 'Plataformas Low-Code';
delete from estudiantes where fecha_registro >= '2026-04-10';
delete from estudiantes where edad >= 26;
delete from estudiantes where nombres = 'Pedro' and apellidos = 'Picapiedra';

-- Parte 7: Modificacion de tabla ALTER

alter table estudiantes add column correo VARCHAR(100);

-- Parte 8: Insercion de datos con columna CORREO
-- Inserts individuales
insert into estudiantes values (1, 'Juan', 'Perez', 20, 'Programación', '2023-05-12', 'juan.perez@mail.com');
insert into estudiantes values (2, 'Maria', 'Garcia', 22, 'Base de Datos', '2024-08-15', 'm.garcia@mail.com');
insert into estudiantes values (3, 'Carlos', 'Lopez', 19, 'Sistemas Operativos', '2025-11-20', 'carlos.l@mail.com');
insert into estudiantes values (4, 'Juan', 'Perez', 20, 'Ciberseguridad', '2026-03-25', 'juan.perez2@mail.com');
insert into estudiantes values (5, 'Luis', 'Rodriguez', 23, 'Inteligencia Artificial', '2024-12-01', 'luis.ro@mail.com');
insert into estudiantes values (6, 'Maria', 'Garcia', 22, 'Desarrollo Web', '2026-05-12', 'm.garcia2@mail.com');
insert into estudiantes values (7, 'Pedro', 'Gomez', 24, 'Redes', '2023-02-10', 'pedro.g@mail.com');

-- Inserts anidados (Sintaxis idéntica a MySQL)
insert into estudiantes values 
(8, 'Jorge', 'Torres', 22, 'Analítica de Datos', '2024-06-15', 'jorge.t@mail.com'),
(9, 'Sofia', 'Ruiz', 19, 'Estructura de Datos', '2025-01-30', 'sofia.r@mail.com'),
(10, 'Andres', 'Morales', 29, 'Gestión de Proyectos', '2023-09-22', 'andres.m@mail.com'),
(11, 'Carlos', 'Lopez', 19, 'Programación', '2026-04-10', 'carlos.l2@mail.com'),
(12, 'Valeria', 'Castro', 20, 'Diseño UX', '2025-07-04', 'valeria.c@mail.com'),
(13, 'Andres', 'Morales', 30, 'Cloud Computing', '2026-05-12', 'andres.m2@mail.com'),
(14, 'Ricardo', 'Mendoza', 23, 'Minería de Datos', '2024-03-18', 'ricardo.m@mail.com'),
(15, 'Fernanda', 'Pinto', 20, 'Matemática Discreta', '2026-02-28', 'fernanda.p@mail.com');

-- SELECTS

-- Mostrar todos los registros (Incluirá la columna correo)
select * from estudiantes;

-- Mostrar nombres, apellidos y su correo institucional
select nombres, apellidos, correo from estudiantes;

-- Buscar estudiantes con correos de dominio específico (Ejemplo: gmail)
select * from estudiantes where correo like '%@mail.com';

-- Ejemplo de SELECT con LIKE (Postgres es Case Sensitive)
select * from estudiantes where correo ilike '%@mail.com'; -- ILIKE ignora mayúsculas/minúsculas

-- UPDATES

-- Actualizar el correo de un estudiante
update estudiantes set correo = 'juan.perez.new@mail.com' where id_estudiante = 1;

-- Actualizar correos de estudiantes de un curso
update estudiantes set correo = 'soporte.redes@inst.com' where curso = 'Redes';

-- Cambiar varios campos incluyendo el nuevo correo
update estudiantes set nombres = 'Alvaro', apellidos = 'Mesias', edad = 26, correo = 'alvaro.m@nbmail.com' 
where id_estudiante = 10;

-- Cambiar al correo de pruebas 
update estudiantes set correo = 'correoprueba@gmai.com' where id_estudiante in (3,5);

-- Delete de los registros con el correo de pruebas
delete from estudiantes where correo = 'correoprueba@gmai.com'

-- Parte 9 - Consultas con fechas


-- 1 Mostrar estudiantes registrados después de 2026-02-01
select * from estudiantes where fecha_registro > '2026-02-01';

-- 2 Mostrar estudiantes registrados antes de 2026-05-01
select * from estudiantes where fecha_registro < '2026-05-01';

-- 3 Mostrar estudiantes registrados entre dos fechas.
select * from estudiantes where estudiantes.fecha_registro > '2023-05-01' and estudiantes.fecha_registro < '2026-05-12';

-- 4 Mostrar estudiantes registrados exactamente en 2026-03-15
select * from estudiantes where fecha_registro = '2026-03-15';

-- 5 Mostrar estudiantes del curso “Programacion” registrados después de 2026-01-01.
select * from estudiantes where estudiantes.curso = 'Programacion' and estudiantes.fecha_registro >'2026-01-01';

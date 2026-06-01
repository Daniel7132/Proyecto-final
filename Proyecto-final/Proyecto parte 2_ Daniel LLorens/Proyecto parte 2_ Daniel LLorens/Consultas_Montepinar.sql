--a) 
SELECT * FROM Musico;

SELECT nombre, aforo
FROM Concierto;

SELECT nombre
FROM Patrocinador
WHERE sector = 'Energía';

SELECT id, forma
FROM Instrumento;

SELECT nombre, n_musicos
FROM Sociedad
WHERE n_musicos > 60;

--b) 
UPDATE Concierto
SET aforo = 1200
WHERE id = 1;

UPDATE Musico
SET telefono = '699999999'
WHERE dni = '12345678A';

DELETE FROM Poseer
WHERE concierto = 10;

DELETE FROM agrupacion
WHERE cod = 10;

--c)
--Sociedades y el músico responsable
SELECT s.nombre, m.nombre
FROM Sociedad s, Musico m
WHERE s.dni = m.dni;

--Músicos y conciertos en los que participan
SELECT m.nombre, c.nombre
FROM Musico m, Participar p, Concierto c
WHERE m.dni = p.musico
  AND p.concierto = c.id;
  
--Conciertos y sus patrocinadores
SELECT c.nombre, p.nombre
FROM Concierto c, Poseer po, Patrocinador p
WHERE c.id = po.concierto
  AND po.patrocinador = p.id;

--d)
--Longitud del nombre de cada músico
SELECT nombre, LENGTH(nombre) 
FROM Musico;

--Convertir nombre de patrocinadores a mayúsculas
SELECT UPPER(nombre)
FROM Patrocinador;

--Num patrocinador
SELECT COUNT(nombre)
FROM PATROCINADOR;

--e)
--Número de músicos por sociedad
SELECT dni, COUNT(*) 
FROM Sociedad
GROUP BY dni;

--Número de conciertos por patrocinador
SELECT po.patrocinador, COUNT(*) 
FROM Poseer po
GROUP BY po.patrocinador;

--f)
-- 1. Músicos que participan en el concierto con id 1
SELECT nombre
FROM Musico
WHERE dni IN (
    SELECT musico
    FROM Participar
    WHERE concierto = 1
);

-- 2. Conciertos con aforo mayor al promedio de aforo
SELECT nombre, aforo
FROM Concierto
WHERE aforo > (
    SELECT AVG(aforo) 
	FROM Concierto
);

--g)
-- 1. Patrocinadores que tienen más de 2 conciertos
SELECT Patrocinador, COUNT(*)
FROM Poseer 
GROUP BY patrocinador
HAVING COUNT(*) > 2;

-- 2. Músicos que han participado en más de 3 conciertos
SELECT p.musico, COUNT(*)
FROM Participar p
GROUP BY p.musico
HAVING COUNT(*) > 3;

--h)
-- 1. Aumentar aforo de conciertos cuyo aforo es menor al promedio
UPDATE Concierto
SET aforo = aforo + 50
WHERE aforo < (SELECT AVG(aforo) FROM Concierto);

-- 2. Cambiar tipo de patrocinador de los que patrocinan concierto id=1
UPDATE Patrocinador
SET tipo = 'VIP'
WHERE id IN (
    SELECT patrocinador
    FROM Poseer
    WHERE concierto = 1
);

-- 3. Actualizar teléfono de músicos que participan en concierto id=2
UPDATE Musico
SET telefono = '987654321'
WHERE dni IN (
    SELECT musico
    FROM Participar
    WHERE concierto = 2
);



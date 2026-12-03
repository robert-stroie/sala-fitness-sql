-- 03_interogari.sql
-- Business questions for the gym database (MySQL)

-- 1. Which trainer does each member have? (INNER JOIN)
--    Members without a trainer are not shown.
SELECT m.nume, a.nume_antrenor
FROM membri m
JOIN antrenori a ON m.id_antrenor = a.id_antrenor;

-- 2. All members and their trainer, including members without a trainer (LEFT JOIN)
SELECT m.nume, a.nume_antrenor
FROM membri m
LEFT JOIN antrenori a ON m.id_antrenor = a.id_antrenor;

-- 3. Which members do not have a trainer? (LEFT JOIN + IS NULL)
SELECT m.nume, a.nume_antrenor
FROM membri m
LEFT JOIN antrenori a ON m.id_antrenor = a.id_antrenor
WHERE a.id_antrenor IS NULL;

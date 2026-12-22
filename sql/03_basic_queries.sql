SELECT *
FROM lms_db.courses;

SELECT name, price
FROM lms_db.courses;

SELECT *
FROM lms_db.courses
WHERE price BETWEEN 50000 AND 200000;

SELECT *
FROM lms_db.courses
WHERE quota = 0 OR price > 500000;

SELECT *
FROM lms_db.courses
ORDER BY price DESC
LIMIT 5;

SELECT *
FROM lms_db.courses
WHERE name LIKE '%Fundamentals%';
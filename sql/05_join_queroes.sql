SELECT
    c.name AS course_name,
    cc.name AS category_name
FROM lms_db.courses AS c
INNER JOIN lms_db.course_categories AS cc
    ON c.category_id = cc.id;

SELECT
    cc.name AS category_name,
    c.name AS course_name
FROM lms_db.course_categories AS cc
LEFT JOIN lms_db.courses AS c
    ON cc.id = c.category_id;

SELECT
    u.id AS user_id,
    u.name AS user_name,
    u.role,
    c.name AS course_name
FROM lms_db.users AS u
LEFT JOIN lms_db.courses AS c
    ON u.id = c.instructor_id;

SELECT
    c.name AS course_name,
    u.name AS instructor_name
FROM lms_db.courses AS c
INNER JOIN lms_db.users AS u
    ON c.instructor_id = u.id;


SELECT
    u.name AS instructor_name,
    COUNT(c.id) AS total_courses
FROM lms_db.users AS u
LEFT JOIN lms_db.courses AS c
    ON u.id = c.instructor_id
WHERE u.role = 'instructor'
GROUP BY u.id, u.name
ORDER BY total_courses DESC, u.name ASC;
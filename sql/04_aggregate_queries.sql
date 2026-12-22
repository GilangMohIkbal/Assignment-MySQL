SELECT COUNT(*) AS total_users
FROM lms_db.users;

SELECT COUNT(*) AS total_courses
FROM lms_db.courses;

SELECT
    cc.name AS category_name,
    COUNT(c.id) AS total_courses
FROM lms_db.courses AS c
INNER JOIN lms_db.course_categories AS cc
    ON c.category_id = cc.id
GROUP BY cc.id, cc.name;

SELECT
    cc.name AS category_name,
    ROUND(AVG(c.price), 2) AS average_price
FROM lms_db.courses AS c
INNER JOIN lms_db.course_categories AS cc
    ON c.category_id = cc.id
GROUP BY cc.id, cc.name;

SELECT
    cc.name AS category_name,
    COUNT(c.id) AS total_courses
FROM lms_db.courses AS c
INNER JOIN lms_db.course_categories AS cc
    ON c.category_id = cc.id
GROUP BY cc.id, cc.name
HAVING COUNT(c.id) > 3;

SELECT
    name,
    quota,
    CASE
        WHEN quota = 0 THEN 'Full'
        ELSE 'Available'
    END AS course_status
FROM lms_db.courses;
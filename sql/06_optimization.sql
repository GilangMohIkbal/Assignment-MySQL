SHOW INDEX FROM lms_db.courses;

EXPLAIN
SELECT *
FROM lms_db.courses
WHERE price > 500000;

CREATE INDEX idx_courses_price
ON lms_db.courses(price);

SHOW INDEX FROM lms_db.courses;
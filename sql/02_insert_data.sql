INSERT INTO lms_db.users (id, name, email, role)
VALUES
    (1, 'Andi Pratama', 'andi@gmail.com', 'instructor'),
    (2, 'Budi Santoso', 'budi@gmail.com', 'instructor'),
    (3, 'Citra Lestari', 'citra@gmail.com', 'instructor'),
    (4, 'Dewi Anggraini', 'dewi@gmail.com', 'instructor'),
    (5, 'Fajar Ramadhan', 'fajar@gmail.com', 'instructor'),
    (6, 'Rizky Saputra', 'rizky@gmail.com', 'instructor'),
    (7, 'Nadia Putri', 'nadia@gmail.com', 'instructor'),
    (8, 'Rina Amelia', 'rina@gmail.com', 'instructor'),
    (9, 'Dimas Putra', 'dimas@gmail.com', 'student'),
    (10, 'Siti Rahma', 'siti@gmail.com', 'student'),
    (11, 'Aulia Zahra', 'aulia@gmail.com', 'student'),
    (12, 'Rafi Maulana', 'rafi@gmail.com', 'student'),
    (13, 'Putri Amanda', 'putri@gmail.com', 'student'),
    (14, 'Bagas Wijaya', 'bagas@gmail.com', 'student'),
    (15, 'Adit Nugraha', 'adit@gmail.com', 'student');

SELECT * FROM lms_db.users;

INSERT INTO lms_db.course_categories (id, name, description)
VALUES
    (1, 'Frontend', 'Frontend web development'),
    (2, 'Backend', 'Backend development'),
    (3, 'Database', 'Database management and SQL'),
    (4, 'Fullstack', 'Fullstack web development'),
    (5, 'UI/UX Design', 'User interface and experience design'),
    (6, 'Mobile Development', 'Mobile application development'),
    (7, 'DevOps', 'Deployment and infrastructure'),
    (8, 'Data Science', 'Data analysis and processing'),
    (9, 'Cyber Security', 'Application and network security'),
    (10, 'Cloud Computing', 'Cloud infrastructure and services'),
    (11, 'Artificial Intelligence', 'Artificial intelligence'),
    (12, 'Software Testing', 'Software quality'),
    (13, 'Game Development', 'Game programming'),
    (14, 'Networking', 'Computer network fundamentals'),
    (15, 'Project Management', 'Software project management');

SELECT * FROM lms_db.course_categories;

INSERT INTO lms_db.courses
    (instructor_id, category_id, name, price, quota)
VALUES
    (1, 1, 'JavaScript Fundamentals', 75000, 30);

INSERT INTO lms_db.courses
    (instructor_id, category_id, name, price, quota)
VALUES
    (1, 1, 'JavaScript Fundamentals', 75000, 30),
    (1, 1, 'Vue.js Fundamentals', 150000, 20),
    (1, 1, 'Nuxt.js Mastery', 250000, 15),
    (2, 1, 'Advanced CSS', 50000, 0),
    (2, 1, 'React.js Mastery', 300000, 25),
    (3, 2, 'Node.js Fundamentals', 150000, 25),
    (3, 2, 'NestJS Mastery', 350000, 20),
    (4, 2, 'Java Spring Boot', 600000, 15),
    (4, 3, 'MySQL Fundamentals', 100000, 40),
    (4, 3, 'Advanced SQL', 200000, 0),
    (5, 3, 'PostgreSQL Mastery', 275000, 20),
    (5, 4, 'Fullstack Development', 750000, 10),
    (6, 5, 'Figma Fundamentals', 85000, 30),
    (6, 6, 'Flutter Development', 450000, 25),
    (7, 7, 'Docker Fundamentals', 550000, 20);

SELECT COUNT(*) AS total_users
FROM lms_db.users;

SELECT COUNT(*) AS total_categories
FROM lms_db.course_categories;

SELECT COUNT(*) AS total_courses
FROM lms_db.courses;
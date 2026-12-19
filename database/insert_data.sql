USE dibiedu_lms;

insert  into users (name, email, role, created_at) values
('Andi', 'andi@gmail.com', 'instructor', '2026-01-01'),
('Budi', 'budi@gmail.com', 'instructor', '2026-01-02'),
('Citra', 'citra@gmail.com', 'instructor', '2026-01-03'),
('Dewi', 'dewi@gmail.com', 'instructor', '2026-01-04'),
('Eko', 'eko@gmail.com', 'instructor', '2026-01-05'),
('Fajar', 'fajar@gmail.com', 'student', '2026-01-06'),
('Gita', 'gita@gmail.com', 'student', '2026-01-07'),
('Hadi', 'hadi@gmail.com', 'student', '2026-01-08'),
('Indah', 'indah@gmail.com', 'student', '2026-01-09'),
('Joko', 'joko@gmail.com', 'student', '2026-01-10'),
('Kiki', 'kiki@gmail.com', 'student', '2026-01-11'),
('Lina', 'lina@gmail.com', 'student', '2026-01-12'),
('Maya', 'maya@gmail.com', 'student', '2026-01-13'),
('Nanda', 'nanda@gmail.com', 'student', '2026-01-14'),
('Rudi', 'rudi@gmail.com', 'student', '2026-01-15');

insert into course_categories (category_name, description) VALUES
('Programming', 'Kursus pemrograman'),
('Data Science', 'Kursus pengolahan data'),
('Design', 'Kursus desain grafis dan UI UX'),
('Business', 'Kursus bisnis dan manajemen'),
('Marketing', 'Kursus digital marketing'),
('Finance', 'Kursus keuangan'),
('Photography', 'Kursus fotografi'),
('Language', 'Kursus bahasa asing'),
('Personal Development', 'Pengembangan diri'),
('Technology', 'Kursus teknologi');

insert into courses
(course_name, price, category_id, instructor_id)
VALUES
('Basic HTML CSS', 75000, 1, 1),
('JavaScript Fundamental', 150000, 1, 1),
('React JS Beginner', 250000, 1, 1),
('Node JS Backend', 650000, 1, 1),
('Basic SQL Database', 100000, 2, 2),
('MySQL Advanced', 200000, 2, 2),
('Python for Data Analysis', 350000, 2, 2),
('Data Science Professional', 750000, 2, 2),
('Graphic Design Basic', 125000, 3, 3),
('UI UX Design', 300000, 3, 3),
('Figma for Beginner', 90000, 3, 3),
('Business Management', 550000, 4, 4),
('Digital Entrepreneurship', 450000, 4, 4),
('Digital Marketing Basic', 150000, 5, 5),
('SEO Optimization', 600000, 5, 5);

INSERT INTO enrollments
(student_id, course_id, enrollment_date)
VALUES
(6, 1, '2026-02-01'),
(7, 1, '2026-02-02'),
(8, 2, '2026-02-03'),
(9, 2, '2026-02-04'),
(10, 3, '2026-02-05'),
(11, 4, '2026-02-06'),
(12, 5, '2026-02-07'),
(13, 5, '2026-02-08'),
(14, 6, '2026-02-09'),
(15, 7, '2026-02-10'),
(6, 8, '2026-02-11'),
(7, 9, '2026-02-12'),
(8, 10, '2026-02-13'),
(9, 12, '2026-02-14'),
(10, 14, '2026-02-15');


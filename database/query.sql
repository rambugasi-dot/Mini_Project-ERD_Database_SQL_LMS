-- SQL Fundamentals

use dibiEdu_lms;

-- Tampilkan seluruh data course. 
select * from courses;

-- Tampilkan nama course dan harga saja.
select course_name, price from courses;

-- Tampilkan course dengan harga antara 50.000 sampai 200.000. 
select course_name, price from courses
where price between 50000 and 200000;

-- tambah kolom quota
alter table courses
add column quota int not null default 0;

-- Tampilkan course yang memiliki kuota 0 ATAU harga di atas 500.000.
select course_name, quota, price from courses
where quota = 0 or price > 500000;

-- Tampilkan 5 course dengan harga tertinggi.
select course_name, price from courses
order by price desc 
limit 5;





-- Aggregate & conditional logic

-- Hitung total user yang terdaftar. 
select count(*) as total_users
from users;

-- Hitung total course yang tersedia. 
select count(*) as total_courses
from courses;

-- Hitung jumlah course per kategori. 
select category_id, count(*) as total_courses
from courses
group by category_id;

-- Hitung rata-rata harga course per kategori. 
select category_id, round(avg(price), 2) as average_price
from courses
group by category_id;

-- Tampilkan kategori yang memiliki lebih dari 3 course.
select category_id, count(*) as total_courses
from courses
group by category_id
having count(*) > 3;





-- Join Statements

-- Tampilkan daftar course beserta nama kategorinya. 
select courses.course_name, course_categories.category_name
from courses
inner join course_categories
on courses.category_id = course_categories.category_id;

-- Tampilkan semua kategori meskipun belum memiliki course. 
select course_categories.category_name, courses.course_name
from course_categories
left join courses
on course_categories.category_id = courses.category_id;

-- Tampilkan semua user meskipun belum pernah mengupload course. 
select users.user_id, users.name, users.role, courses.course_name
from users
left join courses
on users.user_id = courses.instructor_id;

-- Tampilkan daftar course beserta nama instructor yang membuat course tersebut. 
select courses.course_name, users.name as instructor_name
from courses
inner join users
on courses.instructor_id = users.user_id;

-- Tampilkan jumlah course yang dibuat oleh masing-masing instructor.
select users.name as instructor_name, count(courses.course_id) as total_course
from users
left join courses
on users.user_id = courses.instructor_id
where users.role = 'instructor'
group by users.user_id, users.name;





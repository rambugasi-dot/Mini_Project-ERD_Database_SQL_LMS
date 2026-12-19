## Primary Keys

Berikut empat tabel DibiEdu LMS dan Primary Key-nya:

Tabel               |	Primary Key	

users               |	user_id	
course_categories	|   category_id
courses             |   course_id
enrollments	        |   enrollment_id	

## Relationships and Cardinality

1. Users (instructor) to Courses: One-to-Many (1:M). One instructor can create multiple courses.
2. Course Categories to Courses: One-to-Many (1:M). One category can contain multiple courses.
3. Users (student) to Enrollments: One-to-Many (1:M). One student can have multiple enrollments.
4. Courses to Enrollments: One-to-Many (1:M). One course can have multiple enrollments.

Students and Courses have a Many-to-Many (M:N) relationship through the Enrollments table.

## Database Implementation (MySQL DDL)

The database schema is implemented using MySQL DDL statements, including:

- CREATE DATABASE
- CREATE TABLE
- PRIMARY KEY
- FOREIGN KEY
- NOT NULL
- AUTO_INCREMENT
- UNIQUE
- DEFAULT
- Data types such as INT, VARCHAR, DECIMAL, and DATE

The SQL implementation is available in the `database/` directory.
use dibiedu_lms;

create table users (
	user_id INT auto_increment primary key,
	name VARCHAR(100) not null,
	email VARCHAR(100) not null unique,
	role ENUM('student', 'instructor') not null,
	created_at DATE not null
);

CREATE TABLE course_categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255)
);

CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    category_id INT,
    instructor_id INT not null,

    FOREIGN KEY (category_id)
        REFERENCES course_categories(category_id),

    FOREIGN KEY (instructor_id)
        REFERENCES users(user_id)
);

CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,

    FOREIGN KEY (student_id)
        REFERENCES users(user_id),

    FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
);
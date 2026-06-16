CREATE DATABASE ddl_test;

USE ddl_test;

CREATE TABLE students(
	student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),
    email VARCHAR(50),
    enrollment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    
);

SELECT * FROM students;

ALTER TABLE students
ADD phone_number VARCHAR(12);

ALTER TABLE students
MODIFY last_name VARCHAR(30) NOT NULL;

ALTER TABLE students
RENAME TO university_student;

CREATE TABLE students_delete(
	student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(20) NOT NULL,
    last_name VARCHAR(20),
    email VARCHAR(20),
    enrollment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    
);

SELECT * FROM students_delete;

DROP TABLE students_delete;

CREATE TABLE courses(
	course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL UNIQUE,
    credits INT CHECK (credits BETWEEN 1 AND 5)
	
);

CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
    
);

TRUNCATE TABLE students;

SELECT * FROM university_student;


ALTER TABLE university_student
DROP COLUMN phone_number;
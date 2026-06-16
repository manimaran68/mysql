USE ddl_test;

CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,  
    first_name VARCHAR(50) NOT NULL,           
    last_name VARCHAR(50),                     
    email VARCHAR(100) UNIQUE,                  
    enrollment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP 
    
);
SELECT * from students;

INSERT INTO students (first_name, last_name, email, enrollment_date) 
VALUES ('John', 'Doe', 'john.doe@example.com', '2024-11-21');

INSERT INTO students (first_name, last_name, email, enrollment_date) 
VALUES 
('Jane', 'Smith', 'jane.smith@example.com', '2024-11-20'),
('Alice', 'Johnson', 'alice.johnson@example.com', '2024-11-19');

UPDATE students 
SET email = 'john.newemail@example.com' 
WHERE student_id = 1;

SET SQL_SAFE_UPDATES = 0;

UPDATE students 
SET last_name = 'Brown', email = 'jane.brown@example.com' 
WHERE first_name = 'Jane';

UPDATE students 
SET enrollment_date = '2024-11-20';

CREATE TABLE archived_students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,  
    first_name VARCHAR(50) NOT NULL,           
    last_name VARCHAR(50),                     
    email VARCHAR(100) UNIQUE,                  
    enrollment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP 
);

SELECT * from students;

INSERT INTO archived_students (student_id, first_name, last_name, email, enrollment_date)
SELECT student_id, first_name, last_name, email, enrollment_date
FROM students
WHERE enrollment_date = '2024-11-22';


SELECT * from students;

SELECT * from archived_students












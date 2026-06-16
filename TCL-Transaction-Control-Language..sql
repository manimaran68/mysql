
SELECT * from students;

START TRANSACTION;

INSERT INTO students (first_name, last_name, email, enrollment_date) 
VALUES ('Anna', 'Taylor', 'anna.taylor@example.com', '2024-11-16');

SAVEPOINT before_update;

UPDATE students 
SET email = 'invalid.email@example.com' 
WHERE student_id = 2;

ROLLBACK TO before_update;

COMMIT;

SELECT * from students;

SET FOREIGN_KEY_CHECKS = 0;

DELETE FROM students WHERE student_id = 1;

SELECT * from students;

SET FOREIGN_KEY_CHECKS = 1;




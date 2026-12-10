SELECT MAX(length)
FROM film;

SELECT rating, COUNT(*), avg(rental_rate)
FROM film
group by rating;


SELECT rating, AVG(rental_rate) AS avg_rate
FROM film
GROUP BY rating
ORDER BY AVG(rental_rate);

SELECT rental_id, SUM(amount) AS total_amount
FROM sakila.payment
GROUP BY rental_id
ORDER BY rental_id;

-- Having adds condition but needs orderby
SELECT rating, COUNT(*)
FROM film
GROUP BY rating
HAVING COUNT(*) >= 200
ORDER BY rating;

-- Nesting
SELECT title, length
FROM film
WHERE film_id IN (SELECT film_id
                  FROM film_category
                  WHERE category_id = 6);
                  
-- Uses primary key and other key and only takes the common things between two tables
SELECT *
FROM `order`
JOIN customer
  ON `order`.customer_id = customer.id;
  
  SELECT *
FROM employee
INNER JOIN pay_grade ON employee.pay_grade_id = pay_grade.id;

SELECT e.id, e.first_name, e.last_name, pg.description, pg.min_val, pg.max_val
FROM employee e
INNER JOIN pay_grade pg ON employee.pay_grade_id = pay_grade.id;

SELECT o.id, o.sold_date, c.name, c.email
FROM `order` o
LEFT JOIN customer c ON o.customer_id = c.id;

INSERT INTO country (country_id, country, last_update)
VALUES (110, "Zimbabwe", NOW());

UPDATE customer
SET first_name = 'PATTY', last_name = 'JOHNSTON'
WHERE customer_id = 2;

SET SQL_SAFE_UPDATES=0;
UPDATE customer
SET first_name = 'PATRICE'
WHERE first_name = 'PATTY';
SET SQL_SAFE_UPDATES=1;


DROP DATABASE IF EXISTS School;

CREATE DATABASE IF NOT EXISTS School;

USE School;

DROP TABLE IF EXISTS StudentCourses;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Students;

CREATE TABLE Students(
    StudentID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
	LastName VARCHAR(50) NOT NULL,
    BirthDate Date,
    EnrollmentDate Date,
    Email VARCHAR(100)
);

CREATE TABLE Courses(
    CourseID INT AUTO_INCREMENT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    CourseDescription TEXT,
    Credits INT NOT NULL
);

CREATE TABLE StudentCourses (
    StudentCourseID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Students (FirstName, LastName, BirthDate, EnrollmentDate, Email)
VALUES
('John', 'Doe', '2000-01-15', '2018-09-01', 'john.doe@example.com'),
('Jane', 'Smith', '1999-04-22', '2018-09-01', 'jane.smith@example.com');

INSERT INTO Courses (CourseName, CourseDescription, Credits)
VALUES
('Introduction to Computer Science', 'A beginner course in computer science', 3),
('Calculus I', 'An introduction to calculus', 4);

INSERT INTO StudentCourses (StudentID, CourseID, EnrollmentDate)
VALUES
(1, 1, '2018-09-01'),
(1, 2, '2018-09-01'),
(2, 1, '2018-09-01');
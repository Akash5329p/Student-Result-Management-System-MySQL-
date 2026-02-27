
-- 						***	Student Result Management System	***

-- SHOW databases;
-- DROP DATABASE db1;
SET AUTOCOMMIT = 0;
CREATE DATABASE db1;
use db1;

-- Creating Table 1 Of Students
CREATE TABLE Student (
SrNo INT AUTO_INCREMENT PRIMARY KEY, Name varchar(150) NOT NULL, Email varchar(120) UNIQUE NOT NULL, Course varchar(120)
);
INSERT INTO Student (Name, Email, Course) VALUES 
('Rohan', 'rohan@gmail.com', 'CS'),('John', 'john@gmail.com', 'IT'),
('Noman', 'noman@gmail.com', 'Civil'),('Rony', 'rony@gmail.com', 'CS'),
('Tomy', 'tomy@gmail.com', 'Civil'),('Tony', 'tony@gmail.com', 'AI'),
('Rohit', 'rohit@gmail.com', 'CS'),('Riya', 'riya@gmail.com', 'CS'),
('Reena', 'reena@gmail.com', 'CS'),('Rony', 'rony2@gmail.com', 'AI'),
('Priyanka', 'priyanka@gmail.com', 'AI'), ('Pihu', 'pihu@gmail.com', 'IT');

-- COMMIT;

-- Creating Table 2 Of Marks
-- DROP TABLE Marks;

CREATE TABLE Marks (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Student_Id INT,				
    English INT NOT NULL,
    Maths INT NOT NULL,
    Science INT NOT NULL,
    History INT NOT NULL,
    CS INT NOT NULL,
    Total_Marks INT 
        GENERATED ALWAYS AS 										-- Sum of All the columns
        (English + Maths + Science + History + CS) STORED,
    Percentage DECIMAL(5,2)											-- Range(-999.99 to 999.99)
        GENERATED ALWAYS AS
        ((English + Maths + Science + History + CS) / 500 * 100) STORED,
    Grade VARCHAR(5),
    FOREIGN KEY (Student_Id) REFERENCES Student(SrNo)  				-- This line is creating the Foreign key and connecting the Two tables
);



INSERT INTO Marks (Student_Id, English, Maths, Science, History, CS)      -- Inserting Marks in the table 
VALUES
(2, 85, 72, 80, 90, 75),
(3, 65, 60, 70, 68, 72),
(4, 92, 88, 90, 94, 91),
(5, 55, 62, 58, 60, 65),
(6, 78, 81, 76, 80, 84),
(7, 89, 90, 85, 88, 92),
(8, 70, 68, 72, 75, 74),
(9, 95, 93, 96, 94, 97),
(10, 60, 58, 62, 65, 61),
(11, 88, 85, 90, 87, 89),
(12, 73, 70, 75, 78, 76);

UPDATE Marks
SET Grade = CASE
    WHEN Total_Marks >= 480 THEN 'A+'
    WHEN Total_Marks >= 450 THEN 'A'
    WHEN Total_Marks >= 420 THEN 'B+'
    WHEN Total_Marks >= 380 THEN 'B'
    WHEN Total_Marks >= 340 THEN 'C+'
    WHEN Total_Marks >= 250 THEN 'C'
    WHEN Total_Marks >= 220 THEN 'D+'
    WHEN Total_Marks >= 180 THEN 'D'
    ELSE 'F'
END;

SELECT * FROM Marks; 
commit;


UPDATE Marks SET science=97 WHERE Id= 11;  -- Checking the calculation of Percentage column by updating value

SELECT * FROM Marks; 
SELECT * FROM Student; 

SELECT 										-- Performing Left Join on the Tables
    s.Name,
    s.Course,
    m.Total_Marks,
    m.Percentage,
    m.Grade
FROM Student s
LEFT JOIN Marks m
ON s.SrNo = m.Student_Id;

Select s.Name, m.Total_Marks 				-- Finding Marks of Any student using their Email
From Student s JOIN Marks m 
ON s.SrNo = m.Student_id 
WHERE  s.Email = 'priyanka@gmail.com';


SELECT s.course, COUNT(*) AS Total_Students  		-- Performing group by clause  
FROM Student s 
GROUP BY s.COURSE; 


Select s.Name, m.Total_Marks AS Highest_Marks 			-- Student with highest marks
From Student s JOIN Marks m ON s.SrNo= m.Student_id 
WHERE m.Total_Marks = (Select Max(Total_Marks) FROM Marks);


-- Topper per course
Select s.Name, s.course,m.Total_Marks as  Highest_score 
From Student s JOIN Marks m ON s.SrNo= m.Student_id 
Where (s.course, m.Total_marks) IN  
(Select s2.course,Max(m2.Total_Marks) 
FROM Student s2 JOIN Marks m2 
ON s2.SrNo= m2.Student_id
Group by s2.course);


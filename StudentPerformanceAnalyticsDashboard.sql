USE StudentPerformanceAnalytics;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50),
    Gender VARCHAR(10),
    MathMarks INT,
    ScienceMarks INT,
    EnglishMarks INT

INSERT INTO Students VALUES
(1,'Asha','Female',85,90,88),
(2,'Rahul','Male',78,82,80),
(3,'Priya','Female',92,95,91),
(4,'Arjun','Male',70,75,72),
(5,'Neha','Female',88,84,90),
(6,'Kiran','Male',80,78,85),
(7,'Anjali','Female',95,92,96),
(8,'Rohit','Male',65,70,68),
(9,'Sneha','Female',89,91,87),
(10,'Vikram','Male',76,79,81),
(11,'Pooja','Female',84,86,88),
(12,'Amit','Male',72,75,78),
(13,'Divya','Female',91,89,93),
(14,'Manoj','Male',68,71,74),
(15,'Kavya','Female',87,90,85),
(16,'Suresh','Male',79,81,83),
(17,'Nisha','Female',94,96,95),
(18,'Deepak','Male',73,76,78),
(19,'Meera','Female',88,87,89),
(20,'Rakesh','Male',82,80,84),
(21,'Shreya','Female',90,92,91),
(22,'Akash','Male',74,77,79),
(23,'Bhavana','Female',86,88,90),
(24,'Chetan','Male',69,72,75),
(25,'Disha','Female',93,94,92),
(26,'Farhan','Male',81,83,85),
(27,'Gauri','Female',89,90,88),
(28,'Harish','Male',77,79,80),
(29,'Isha','Female',91,93,95),
(30,'Jatin','Male',70,73,76),
(31,'Komal','Female',85,87,89),
(32,'Lokesh','Male',78,80,82),
(33,'Manya','Female',92,91,94),
(34,'Nitin','Male',71,74,77),
(35,'Oviya','Female',88,90,92),
(36,'Pranav','Male',83,84,86),
(37,'Riya','Female',94,95,97),
(38,'Sameer','Male',75,78,80),
(39,'Tanvi','Female',87,89,91),
(40,'Umesh','Male',72,74,76),
(41,'Vaishnavi','Female',90,91,93),
(42,'Yash','Male',80,82,84),
(43,'Zara','Female',95,97,96),
(44,'Abhishek','Male',76,78,79),
(45,'Charu','Female',89,91,92),
(46,'Dinesh','Male',73,75,77),
(47,'Esha','Female',93,94,95),
(48,'Ganesh','Male',81,83,85),
(49,'Hema','Female',88,89,90),
(50,'Irfan','Male',77,79,81);

SELECT COUNT(*) AS TotalStudents
FROM Students;

CREATE VIEW StudentReport AS
SELECT
StudentID,
Name,
Gender,
MathMarks,
ScienceMarks,
EnglishMarks,
(MathMarks + ScienceMarks + EnglishMarks) AS TotalMarks,
ROUND((MathMarks + ScienceMarks + EnglishMarks)/3,2) AS Percentage
FROM Students;


SELECT * FROM StudentReport;

SELECT
Name,
ROUND((MathMarks + ScienceMarks + EnglishMarks)/3,2) AS Percentage,
CASE
    WHEN ROUND((MathMarks + ScienceMarks + EnglishMarks)/3,2) >= 90 THEN 'A'
    WHEN ROUND((MathMarks + ScienceMarks + EnglishMarks)/3,2) >= 75 THEN 'B'
    WHEN ROUND((MathMarks + ScienceMarks + EnglishMarks)/3,2) >= 60 THEN 'C'
    ELSE 'D'
END AS Grade
FROM Students; 

SELECT
Name,
(MathMarks + ScienceMarks + EnglishMarks) AS TotalMarks
FROM Students
ORDER BY TotalMarks DESC
LIMIT 5; 

SELECT
AVG(MathMarks) AS AvgMath,
AVG(ScienceMarks) AS AvgScience,
AVG(EnglishMarks) AS AvgEnglish
FROM Students;

SELECT Gender, COUNT(*) AS TotalStudents
FROM Students
GROUP BY Gender; 

SELECT
Name,
(MathMarks + ScienceMarks + EnglishMarks) AS TotalMarks
FROM Students
ORDER BY TotalMarks DESC
LIMIT 1;  

SELECT
Name,
(MathMarks + ScienceMarks + EnglishMarks) AS TotalMarks
FROM Students
ORDER BY TotalMarks ASC
LIMIT 1; 


CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(30)
);

CREATE TABLE Students (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Marks INT,
    Dept_ID INT,
    City VARCHAR(30),
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

INSERT INTO Departments VALUES
(1, 'CSE'),
(2, 'ECE'),
(3, 'EEE'),
(4, 'MECH'),
(5, 'CIVIL');

INSERT INTO Students VALUES
(101, 'Bala', 75, 1, 'Chennai'),
(102, 'Arun', 90, 1, 'Madurai'),
(103, 'Kumar', 65, 2, 'Trichy'),
(104, 'Ravi', 85, 1, 'Salem'),
(105, 'Priya', 95, 3, 'Chennai'),
(106, 'Divya', 80, 2, 'Coimbatore'),
(107, 'Ajay', 55, 4, 'Madurai'),
(108, 'Vijay', 70, 5, 'Trichy');

CREATE VIEW Department_Student_View AS
SELECT Students.Student_Name,
       Departments.Dept_Name
FROM Students
JOIN Departments
ON Students.Dept_ID = Departments.Dept_ID;
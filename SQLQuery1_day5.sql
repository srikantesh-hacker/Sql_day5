CREATE DATABASE TMS_DB;
GO

USE TMS_DB;
GO

CREATE TABLE Learner (
    Learner_ID INT PRIMARY KEY IDENTITY(1,1),
    Learner_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15),
    Date_Of_Birth DATE,
    Gender VARCHAR(10),
    Registration_Date DATE DEFAULT GETDATE()
);

CREATE TABLE Course (
    Course_ID INT PRIMARY KEY IDENTITY(1,1),
    Course_Name VARCHAR(100) NOT NULL UNIQUE,
    Duration_Months INT CHECK (Duration_Months > 0),
    Course_Fee DECIMAL(10,2) CHECK (Course_Fee >= 0),
    Course_Description VARCHAR(255)
);

CREATE TABLE Trainer (
    Trainer_ID INT PRIMARY KEY IDENTITY(1,1),
    Trainer_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15),
    Specialization VARCHAR(100)
);

CREATE TABLE Batch (
    Batch_ID INT PRIMARY KEY IDENTITY(1,1),
    Batch_Name VARCHAR(50) NOT NULL,
    Course_ID INT NOT NULL,
    Trainer_ID INT NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE,
    Batch_Status VARCHAR(20) DEFAULT 'Upcoming',

    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID),
    FOREIGN KEY (Trainer_ID) REFERENCES Trainer(Trainer_ID),

    CHECK (End_Date IS NULL OR End_Date >= Start_Date),
    CHECK (Batch_Status IN ('Upcoming', 'Ongoing', 'Completed'))
);

CREATE TABLE Enrollment (
    Enrollment_ID INT PRIMARY KEY IDENTITY(1,1),
    Learner_ID INT NOT NULL,
    Batch_ID INT NOT NULL,
    Enrollment_Date DATE DEFAULT GETDATE(),
    Enrollment_Status VARCHAR(20) DEFAULT 'Active',

    FOREIGN KEY (Learner_ID) REFERENCES Learner(Learner_ID),
    FOREIGN KEY (Batch_ID) REFERENCES Batch(Batch_ID),

    UNIQUE (Learner_ID, Batch_ID),
    CHECK (Enrollment_Status IN ('Active', 'Completed', 'Cancelled'))
);

CREATE TABLE Attendance (
    Attendance_ID INT PRIMARY KEY IDENTITY(1,1),
    Enrollment_ID INT NOT NULL,
    Attendance_Date DATE NOT NULL,
    Attendance_Status VARCHAR(10) NOT NULL,

    FOREIGN KEY (Enrollment_ID)
    REFERENCES Enrollment(Enrollment_ID),

    CHECK (Attendance_Status IN ('Present', 'Absent', 'Leave')),

    UNIQUE (Enrollment_ID, Attendance_Date)
);

CREATE TABLE Assessment_Score (
    Score_ID INT PRIMARY KEY IDENTITY(1,1),
    Enrollment_ID INT NOT NULL,
    Assessment_Name VARCHAR(100) NOT NULL,
    Score DECIMAL(5,2) CHECK (Score BETWEEN 0 AND 100),
    Assessment_Date DATE DEFAULT GETDATE(),

    FOREIGN KEY (Enrollment_ID)
    REFERENCES Enrollment(Enrollment_ID)
);

INSERT INTO Learner
(Learner_Name, Email, Phone, Date_Of_Birth, Gender)
VALUES
('Amit', 'amit@gmail.com', '9876543210', '2003-05-12', 'Male'),
('Nisha', 'nisha@gmail.com', '9876543211', '2003-08-15', 'Female'),
('Ravi', 'ravi@gmail.com', '9876543212', '2002-11-20', 'Male'),
('Priya', 'priya@gmail.com', '9876543213', '2003-02-10', 'Female'),
('Karthik', 'karthik@gmail.com', '9876543214', '2002-07-25', 'Male');

INSERT INTO Course
(Course_Name, Duration_Months, Course_Fee, Course_Description)
VALUES
('Python', 3, 15000, 'Python Programming'),
('Java', 4, 18000, 'Java Development'),
('SQL', 2, 10000, 'Database Management');

INSERT INTO Trainer
(Trainer_Name, Email, Phone, Specialization)
VALUES
('Bhavna', 'bhavna@gmail.com', '9876500001', 'Python'),
('Amit Kumar', 'amitk@gmail.com', '9876500002', 'Java'),
('Suresh', 'suresh@gmail.com', '9876500003', 'SQL');

INSERT INTO Batch
(Batch_Name, Course_ID, Trainer_ID, Start_Date, End_Date, Batch_Status)
VALUES
('Python-A', 1, 1, '2026-12-01', '2027-02-28', 'Ongoing'),
('Java-A', 2, 2, '2026-12-05', '2027-03-31', 'Ongoing'),
('SQL-A', 3, 3, '2026-12-10', '2027-01-31', 'Ongoing');

INSERT INTO Enrollment
(Learner_ID, Batch_ID)
VALUES
(1, 1),
(2, 1),
(3, 2),
(4, 3),
(5, 2);

INSERT INTO Attendance
(Enrollment_ID, Attendance_Date, Attendance_Status)
VALUES
(1, '2026-12-14', 'Present'),
(2, '2026-12-14', 'Absent'),
(3, '2026-12-14', 'Present'),
(4, '2026-12-14', 'Present'),
(5, '2026-12-14', 'Leave');

INSERT INTO Assessment_Score
(Enrollment_ID, Assessment_Name, Score)
VALUES
(1, 'Python Test', 85),
(2, 'Python Test', 78),
(3, 'Java Test', 90),
(4, 'SQL Test', 88),
(5, 'Java Test', 75);

SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;
SELECT * FROM Assessment_Score;

-- Display learners whose names start with A
SELECT * FROM Learner
WHERE Learner_Name LIKE 'A%';

-- Display female learners
SELECT * FROM Learner
WHERE Gender = 'Female';

-- Display learners registered after a particular date
SELECT * FROM Learner
WHERE Registration_Date >= '2026-12-01';

UPDATE Learner
SET Phone = '9999999999'
WHERE Learner_ID = 1;

INSERT INTO Learner
(Learner_Name, Email, Phone, Gender)
VALUES
('Arun', 'arun@gmail.com', '9876500005', 'Male');

DELETE FROM Learner
WHERE Email = 'arun@gmail.com';

SELECT
    L.Learner_Name,
    C.Course_Name,
    B.Batch_Name,
    T.Trainer_Name
FROM Enrollment E
JOIN Learner L
    ON E.Learner_ID = L.Learner_ID
JOIN Batch B
    ON E.Batch_ID = B.Batch_ID
JOIN Course C
    ON B.Course_ID = C.Course_ID
JOIN Trainer T
    ON B.Trainer_ID = T.Trainer_ID;

    SELECT
    L.Learner_Name,
    A.Attendance_Date,
    A.Attendance_Status,
    S.Assessment_Name,
    S.Score
FROM Enrollment E
JOIN Learner L
    ON E.Learner_ID = L.Learner_ID
LEFT JOIN Attendance A
    ON E.Enrollment_ID = A.Enrollment_ID
LEFT JOIN Assessment_Score S
    ON E.Enrollment_ID = S.Enrollment_ID;

    INSERT INTO Enrollment
(Learner_ID, Batch_ID)
VALUES
(999, 1);
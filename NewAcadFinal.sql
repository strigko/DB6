DROP TABLE IF EXISTS GroupsStudents;
DROP TABLE IF EXISTS GroupsCurators;
DROP TABLE IF EXISTS Curators;
DROP TABLE IF EXISTS GroupsLectures;
DROP TABLE IF EXISTS Lectures;
DROP TABLE IF EXISTS Subjects;
DROP TABLE IF EXISTS Teachers;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Groups;
DROP TABLE IF EXISTS Departments;
DROP TABLE IF EXISTS Faculties;

CREATE TABLE Faculties (
    [Id]    INT           IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Name]  NVARCHAR(100) NOT NULL CHECK ([Name] <> '') UNIQUE
);

CREATE TABLE Departments (
    [Id]          INT           IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Building]    INT           NOT NULL CHECK([Building] BETWEEN 1 AND 5),
    [Financing]   MONEY         NOT NULL DEFAULT 0 CHECK ([Financing] >= 0),
    [Name]        NVARCHAR(100) NOT NULL CHECK ([Name] <> '') UNIQUE,
    [FacultyId]   INT           NOT NULL FOREIGN KEY REFERENCES Faculties(Id)
);

CREATE TABLE Groups (
    [Id]      INT          IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Name]    NVARCHAR(10) NOT NULL CHECK ([Name] <> '') UNIQUE,
    [DepartmentId]  INT    NOT NULL FOREIGN KEY REFERENCES Departments(Id),
    [Year]    INT          NOT NULL CHECK ([Year] BETWEEN 1 AND 5)
);

CREATE TABLE Students(
    [Id]             INT           IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Name]           NVARCHAR(MAX) NOT NULL CHECK ([Name] <> ''),
    [Rating]         INT         NOT NULL CHECK ([Rating] BETWEEN 0 AND 5),
    [Surname]        NVARCHAR(MAX) NOT NULL CHECK ([Surname] <> '')
);

CREATE TABLE Teachers (
    [Id]             INT           IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [IsProfessor]    BIT           NOT NULL DEFAULT(0),
    [Name]           NVARCHAR(MAX) NOT NULL CHECK ([Name] <> ''),
    [Salary]         MONEY         NOT NULL CHECK ([Salary] > 0),
    [Surname]        NVARCHAR(MAX) NOT NULL CHECK ([Surname] <> '')
);

CREATE TABLE Subjects(
	[Id]             INT          IDENTITY(1,1) NOT NULL PRIMARY KEY,
	[Name]           NVARCHAR(100)				NOT NULL CHECK ([Name] <> '') UNIQUE
);

CREATE TABLE Lectures(
	[Id]             INT          IDENTITY(1,1) NOT NULL PRIMARY KEY,
	[Date]           DATE                       NOT NULL CHECK ([Date] < '2026-02-14'),
	[SubjectId]      INT						NOT NULL FOREIGN KEY REFERENCES Subjects(Id),
	[TeacherId]      INT						NOT NULL FOREIGN KEY REFERENCES Teachers(Id)
);

CREATE TABLE GroupsLectures(
	[Id]             INT          IDENTITY(1,1) NOT NULL PRIMARY KEY,
	[GroupId]        INT						NOT NULL FOREIGN KEY REFERENCES Groups(Id),
	[LectureId]      INT                        NOT NULL FOREIGN KEY REFERENCES Lectures(Id)
);

CREATE TABLE Curators(
    [Id]             INT           IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Name]           NVARCHAR(MAX) NOT NULL CHECK ([Name] <> ''),
    [Surname]        NVARCHAR(MAX) NOT NULL CHECK ([Surname] <> '')
);

CREATE TABLE GroupsCurators(
    [Id]             INT          IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [CuratorId]      INT          NOT NULL FOREIGN KEY REFERENCES Curators(Id),
    [GroupId]        INT          NOT NULL FOREIGN KEY REFERENCES Groups(Id)
);

CREATE TABLE GroupsStudents(
    [Id]             INT          IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [GroupId]        INT          NOT NULL FOREIGN KEY REFERENCES Groups(Id),
    [StudentId]      INT          NOT NULL FOREIGN KEY REFERENCES Students(Id)
);

INSERT INTO Faculties (Name) VALUES
('Computer Science'),
('Engineering'),
('Economics'),
('Law'),
('Medicine');

INSERT INTO Departments (Building, Financing, Name, FacultyId) VALUES
(1, 150000, 'Software Engineering', 1),
(2, 120000, 'Artificial Intelligence', 1),
(3, 200000, 'Mechanical Engineering', 2),
(4, 180000, 'Civil Engineering', 2),
(5, 160000, 'Finance', 3),
(1, 140000, 'Marketing', 3),
(2, 130000, 'Criminal Law', 4),
(3, 170000, 'International Law', 4),
(4, 250000, 'Surgery', 5),
(5, 220000, 'Pharmacy', 5);

INSERT INTO Groups (Name, DepartmentId, Year) VALUES
('SE-101', 1, 1),
('SE-201', 1, 2),
('AI-101', 2, 1),
('ME-301', 3, 3),
('CE-201', 4, 2),
('FN-101', 5, 1),
('MK-202', 6, 2),
('CL-401', 7, 4),
('IL-301', 8, 3),
('MD-501', 9, 5);

INSERT INTO Students (Name, Surname, Rating) VALUES
('Ivan','Petrenko',4),
('Oleh','Shevchenko',5),
('Anna','Koval',3),
('Maria','Tkachenko',5),
('Dmytro','Bondarenko',2),
('Olena','Melnyk',4),
('Andrii','Boyko',3),
('Sofia','Kravets',5),
('Maksym','Tkachuk',4),
('Iryna','Moroz',5),
('Yaroslav','Marchenko',2),
('Kateryna','Savchenko',4),
('Denys','Polishchuk',3),
('Alina','Lysenko',5),
('Artem','Kostenko',4),
('Viktoria','Rudenko',5),
('Roman','Danylenko',3),
('Nazar','Hrytsenko',4),
('Veronika','Chumak',5),
('Bogdan','Kozak',2),
('Illia','Mazur',4),
('Tetiana','Shapoval',3),
('Oleksandr','Havryliuk',5),
('Anastasia','Bila',4),
('Vadym','Klymenko',3),
('Kristina','Yurchenko',5),
('Taras','Zakharchuk',4),
('Lilia','Oliinyk',3),
('Serhii','Pavlenko',4),
('Natalia','Horbach',5);

INSERT INTO Teachers (Name, Surname, Salary, IsProfessor) VALUES
('Petro','Ivanov',3000,1),
('Mykhailo','Stepanov',2500,0),
('Olha','Sydorenko',2800,1),
('Vasyl','Romanenko',2200,0),
('Ihor','Kovalenko',3500,1),
('Larysa','Bondar',2400,0),
('Serhiy','Martynenko',2700,0),
('Oksana','Zinchenko',3200,1),
('Volodymyr','Kravchenko',2600,0),
('Yuliia','Shevchuk',2900,1),
('Andriy','Tymoshenko',2100,0),
('Natalia','Klymchuk',3300,1),
('Bohdan','Levchenko',2000,0),
('Tetiana','Hnatiuk',3100,1),
('Ruslan','Omelchenko',2300,0);

INSERT INTO Subjects (Name) VALUES
('Databases'),
('Programming'),
('Algorithms'),
('Physics'),
('Mathematics'),
('Economics Theory'),
('Marketing Basics'),
('Criminal Code'),
('Surgery Practice'),
('Pharmacology');

INSERT INTO Lectures (Date, SubjectId, TeacherId) VALUES
('2025-01-10',1,1),
('2025-01-12',2,2),
('2025-01-15',3,3),
('2025-01-18',4,4),
('2025-01-20',5,5),
('2025-01-22',6,6),
('2025-01-25',7,7),
('2025-01-28',8,8),
('2025-02-01',9,9),
('2025-02-05',10,10),
('2025-02-07',1,11),
('2025-02-08',2,12),
('2025-02-09',3,13),
('2025-02-10',4,14),
('2025-02-11',5,15);

INSERT INTO GroupsLectures (GroupId, LectureId) VALUES
(1,1),(1,2),(2,3),(2,4),(3,5),
(4,6),(5,7),(6,8),(7,9),(8,10),
(9,11),(10,12),(3,13),(4,14),(5,15);

INSERT INTO Curators (Name, Surname) VALUES
('Stepan','Petrov'),
('Iryna','Kovalchuk'),
('Oleh','Bondar'),
('Marina','Tkachenko'),
('Viktor','Shevtsov');

INSERT INTO GroupsCurators (CuratorId, GroupId) VALUES
(1,1),
(1,2),
(2,3),
(2,4),
(3,5),
(3,6),
(4,7),
(4,8),
(5,9),
(5,10);

INSERT INTO GroupsStudents (GroupId, StudentId) VALUES
(1,1),(1,2),(1,3),
(2,4),(2,5),(2,6),
(3,7),(3,8),(3,9),
(4,10),(4,11),(4,12),
(5,13),(5,14),(5,15),
(6,16),(6,17),(6,18),
(7,19),(7,20),(7,21),
(8,22),(8,23),(8,24),
(9,25),(9,26),(9,27),
(10,28),(10,29),(10,30);
-- Create database
CREATE DATABASE studentsql;
GO

USE studentsql;
GO

-- Create students table
CREATE TABLE students (
    id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(50),
    age INT
);
GO

-- Insert sample data
INSERT INTO students (name, age) VALUES ('Alice', 20);
INSERT INTO students (name, age) VALUES ('Bob', 21);
INSERT INTO students (name, age) VALUES ('Charlie', 19);
INSERT INTO students (name, age) VALUES ('Diana', 22);
GO

-- Stored procedure to get student by ID
CREATE PROCEDURE GetStudentByID
    @StudentID INT
AS
BEGIN
    SELECT name, age FROM students WHERE id = @StudentID;
END
GO

-- Stored procedure for Create (Insert)
CREATE PROCEDURE CreateStudent
    @Name NVARCHAR(50),
    @Age INT
AS
BEGIN
    INSERT INTO students (name, age) VALUES (@Name, @Age);
END
GO

-- Stored procedure for Read (Get All)
CREATE PROCEDURE GetAllStudents
AS
BEGIN
    SELECT * FROM students;
END
GO

-- Stored procedure for Update
CREATE PROCEDURE UpdateStudent
    @StudentID INT,
    @Name NVARCHAR(50),
    @Age INT
AS
BEGIN
    UPDATE students SET name = @Name, age = @Age WHERE id = @StudentID;
END
GO

-- Stored procedure for Delete
CREATE PROCEDURE DeleteStudent
    @StudentID INT
AS
BEGIN
    DELETE FROM students WHERE id = @StudentID;
END
GO

-- Stored procedure with transaction executing multiple commands
CREATE PROCEDURE PerformTransaction
AS
BEGIN
    BEGIN TRANSACTION;
    -- Insert a new student
    INSERT INTO students (name, age) VALUES ('Eve', 23);
    -- Update age for student with id 1
    UPDATE students SET age = age + 1 WHERE id = 1;
    -- Commit the transaction
    COMMIT TRANSACTION;
END
GO

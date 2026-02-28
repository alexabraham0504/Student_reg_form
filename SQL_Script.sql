-- =============================================
-- Student Registration System
-- SQL Server Table Creation Script
-- =============================================

-- Create Database (optional - uncomment if needed)
-- CREATE DATABASE StudentDB;
-- GO
-- USE StudentDB;
-- GO

-- Create Students Table
CREATE TABLE Students
(
    Id      INT             PRIMARY KEY IDENTITY(1,1),
    Name    NVARCHAR(100)   NOT NULL,
    Email   NVARCHAR(100)   NOT NULL
);
GO

-- Insert sample data (optional)
INSERT INTO Students (Name, Email) VALUES ('John Doe', 'john.doe@example.com');
INSERT INTO Students (Name, Email) VALUES ('Jane Smith', 'jane.smith@example.com');
GO

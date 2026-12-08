/* ============================================================================
   PROJECT: Student Academic Performance & Retention Analytics
   FILE:    01_schema_and_data_audit.sql
   ENGINE:  Microsoft SQL Server (T-SQL)
   PURPOSE: Database setup, table schema, bulk ingestion, and data quality audit
   ============================================================================ */

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'StudentAnalyticsDB')
BEGIN
    CREATE DATABASE StudentAnalyticsDB;
END;
GO

USE StudentAnalyticsDB;
GO

DROP TABLE IF EXISTS dbo.Students;
GO

CREATE TABLE dbo.Students (
    student_id      VARCHAR(15)   NOT NULL PRIMARY KEY,
    full_name       NVARCHAR(100) NOT NULL,
    email           VARCHAR(120)  NOT NULL UNIQUE,
    course          VARCHAR(60)   NOT NULL,
    academic_year   TINYINT       NOT NULL CHECK (academic_year BETWEEN 1 AND 4),
    marks           TINYINT       NOT NULL CHECK (marks BETWEEN 0 AND 100),
    attendance_pct  TINYINT       NOT NULL CHECK (attendance_pct BETWEEN 0 AND 100),
    city            NVARCHAR(60)  NOT NULL,
    enrolled_on     DATE          NOT NULL
);
GO

-- Bulk Load from CSV (update file path to local directory before execution)
/*
BULK INSERT dbo.Students
FROM 'C:\Portfolio\student-performance-analytics\data\students_200_rows.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);
*/

-- 1. Row Count & Completeness Audit
SELECT
    COUNT(*)                                                AS total_records,
    COUNT(DISTINCT student_id)                              AS unique_ids,
    COUNT(DISTINCT email)                                   AS unique_emails,
    SUM(CASE WHEN marks IS NULL THEN 1 ELSE 0 END)          AS null_marks,
    SUM(CASE WHEN attendance_pct IS NULL THEN 1 ELSE 0 END) AS null_attendance,
    MIN(enrolled_on)                                        AS earliest_enrollment,
    MAX(enrolled_on)                                        AS latest_enrollment
FROM dbo.Students;

-- 2. Domain & Range Validation
SELECT
    MIN(marks) AS min_marks, MAX(marks) AS max_marks,
    MIN(attendance_pct) AS min_att, MAX(attendance_pct) AS max_att,
    COUNT(DISTINCT course) AS total_courses,
    COUNT(DISTINCT city) AS total_cities
FROM dbo.Students;

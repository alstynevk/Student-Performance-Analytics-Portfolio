/* ============================================================================
   PROJECT: Student Academic Performance & Retention Analytics
   FILE:    02_exploratory_and_kpi_queries.sql
   ENGINE:  Microsoft SQL Server (T-SQL)
   PURPOSE: Business KPIs, Window Functions, Cohort Analysis & Risk Flagging
   ============================================================================ */

USE StudentAnalyticsDB;
GO

-- Q1: Executive KPI Snapshot
SELECT
    COUNT(*)                                                                  AS total_students,
    CAST(AVG(CAST(marks AS FLOAT)) AS DECIMAL(5,2))                           AS avg_marks,
    CAST(AVG(CAST(attendance_pct AS FLOAT)) AS DECIMAL(5,2))                  AS avg_attendance_pct,
    CAST(100.0 * SUM(CASE WHEN marks >= 40 THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS pass_rate_pct,
    SUM(CASE WHEN marks < 50 AND attendance_pct < 65 THEN 1 ELSE 0 END)       AS critical_risk_students
FROM dbo.Students;

-- Q2: Course Performance Ranking (CTE + DENSE_RANK)
WITH CourseMetrics AS (
    SELECT
        course,
        COUNT(student_id)                                                  AS total_students,
        CAST(AVG(CAST(marks AS FLOAT)) AS DECIMAL(5,2))                    AS avg_marks,
        CAST(AVG(CAST(attendance_pct AS FLOAT)) AS DECIMAL(5,2))           AS avg_attendance,
        CAST(100.0 * SUM(CASE WHEN marks >= 40 THEN 1 ELSE 0 END)
             / COUNT(*) AS DECIMAL(5,2))                                   AS pass_rate_pct,
        SUM(CASE WHEN marks < 50 AND attendance_pct < 65 THEN 1 ELSE 0 END) AS critical_risk_cnt
    FROM dbo.Students
    GROUP BY course
)
SELECT
    DENSE_RANK() OVER (ORDER BY avg_marks DESC) AS perf_rank,
    course, total_students, avg_marks, avg_attendance, pass_rate_pct, critical_risk_cnt
FROM CourseMetrics
ORDER BY perf_rank;

-- Q3: Academic Year ("Sophomore Slump") Trend
SELECT
    academic_year,
    COUNT(*)                                                 AS students,
    CAST(AVG(CAST(marks AS FLOAT)) AS DECIMAL(5,2))          AS avg_marks,
    CAST(AVG(CAST(attendance_pct AS FLOAT)) AS DECIMAL(5,2)) AS avg_attendance
FROM dbo.Students
GROUP BY academic_year
ORDER BY academic_year;

-- Q4: Enrollment Cohort Trend with Running Cumulative Enrollment
WITH CohortStats AS (
    SELECT
        YEAR(enrolled_on) AS enroll_year,
        COUNT(*)          AS new_students,
        CAST(AVG(CAST(marks AS FLOAT)) AS DECIMAL(5,2)) AS avg_marks
    FROM dbo.Students
    GROUP BY YEAR(enrolled_on)
)
SELECT
    enroll_year,
    new_students,
    SUM(new_students) OVER (ORDER BY enroll_year ROWS UNBOUNDED PRECEDING) AS cumulative_students,
    avg_marks
FROM CohortStats
ORDER BY enroll_year;

-- Q5: Student Risk Tier Segmentation (Power BI / Intervention View)
CREATE OR ALTER VIEW dbo.vw_StudentRiskSegmentation AS
SELECT
    student_id,
    full_name,
    course,
    academic_year,
    marks,
    attendance_pct,
    city,
    enrolled_on,
    CASE
        WHEN marks < 50 AND attendance_pct < 65 THEN 'Critical Risk'
        WHEN marks < 50 OR attendance_pct < 65  THEN 'Watchlist'
        WHEN marks >= 80 AND attendance_pct >= 80 THEN 'Honors'
        ELSE 'On Track'
    END AS risk_tier,
    CASE WHEN marks >= 40 THEN 'Pass' ELSE 'Fail' END AS pass_status
FROM dbo.Students;
GO

-- Q6: Top 3 Performers per Course (ROW_NUMBER)
WITH RankedStudents AS (
    SELECT
        student_id, full_name, course, marks, attendance_pct,
        ROW_NUMBER() OVER (PARTITION BY course ORDER BY marks DESC, attendance_pct DESC) AS course_rank
    FROM dbo.Students
)
SELECT course, course_rank, student_id, full_name, marks, attendance_pct
FROM RankedStudents
WHERE course_rank <= 3
ORDER BY course, course_rank;

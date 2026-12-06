# University Database Management System

A SQL-based University Database Management System developed using **SQLite**. This project manages university departments, students, courses, enrollments, and academic marks through relational database tables and SQL queries.

## Project Overview

The purpose of this project is to practice database design, data management, and SQL querying using a university-based database.

## Database Structure

The project contains five relational tables:

1. **Departments** – Stores department information.
2. **Students** – Stores student details, email addresses, CGPA, and department IDs.
3. **Courses** – Stores course names, credit hours, and department IDs.
4. **Enrollments** – Records students enrolled in different courses.
5. **Marks** – Stores students' marks for enrolled courses.

## Database Relationships

- Each department can have multiple students.
- Each department can offer multiple courses.
- Students can enroll in multiple courses.
- Each enrollment can have a corresponding marks record.

Primary keys and foreign keys are used to establish relationships between tables.

## SQL Concepts Practiced

This project includes **69 SQL queries** covering:

- CREATE TABLE and INSERT INTO
- SELECT, WHERE, and ORDER BY
- Aggregate functions: COUNT, SUM, AVG, MIN, MAX
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Subqueries and correlated subqueries
- NULL value handling
- Duplicate record detection
- RANK(), DENSE_RANK(), and ROW_NUMBER()
- Data filtering and sorting

## Project Files

| File | Description |
|---|---|
| `university_database.sql` | Database tables and sample data |
| `sql_queries.sql` | SQL queries practiced  |

## Tools Used

- SQLite
- SQLite Online
- GitHub

## Learning Outcomes

Through this project, I practiced:

- Designing relational databases.
- Creating tables with primary and foreign keys.
- Managing related data across multiple tables.
- Writing basic, intermediate, and advanced SQL queries.
- Analyzing academic data using joins, subqueries, and aggregate functions.
- Using SQL window functions for ranking.

## Author

**Areeba Fatima**  
BS Computer Engineering Student  
University of Engineering and Technology (UET), Lahore

GitHub: [AreebaFatima-15](https://github.com/AreebaFatima-15)

---

*This project was developed as part of my practical learning in SQL and Database Management Systems.*

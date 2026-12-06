
PRAGMA foreign_keys = ON;

-- =====================================
-- UNIVERSITY DATABASE MANAGEMENT SYSTEM
-- =====================================

-- 1. CREATE TABLES

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name TEXT NOT NULL UNIQUE,
    building TEXT
);

CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL,
    email TEXT UNIQUE,
    cgpa REAL,
    dept_id INTEGER,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT NOT NULL,
    credit_hours INTEGER,
    dept_id INTEGER,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE enrollments (
    enrollment_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    course_id INTEGER,
    semester TEXT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    UNIQUE (student_id, course_id)
);

CREATE TABLE marks (
    mark_id INTEGER PRIMARY KEY,
    enrollment_id INTEGER UNIQUE,
    marks_obtained REAL,
    total_marks REAL,
    FOREIGN KEY (enrollment_id)
        REFERENCES enrollments(enrollment_id)
);

-- 2. INSERT DEPARTMENTS

INSERT INTO departments VALUES
(1, 'Computer Engineering', 'CE Block'),
(2, 'Electrical Engineering', 'EE Block'),
(3, 'Mechanical Engineering', 'ME Block'),
(4, 'Civil Engineering', 'Civil Block'),
(5, 'Software Engineering', 'SE Block');

-- 3. INSERT STUDENTS

INSERT INTO students VALUES
(1, 'Ali Ahmed', 'ali@gmail.com', 3.80, 1),
(2, 'Sara Khan', 'sara@gmail.com', 3.90, 1),
(3, 'Usman Malik', 'usman@gmail.com', 3.20, 1),
(4, 'Ayesha Noor', 'ayesha@gmail.com', 3.65, 1),
(5, 'Hamza Tariq', 'hamza@gmail.com', 3.40, 2),
(6, 'Fatima Ali', 'fatima@gmail.com', 3.85, 2),
(7, 'Ahmed Raza', 'ahmed@gmail.com', 3.10, 2),
(8, 'Zainab Shah', 'zainab@gmail.com', 3.70, 3),
(9, 'Bilal Khan', 'bilal@gmail.com', 2.90, 3),
(10, 'Hira Aslam', 'hira@gmail.com', 3.95, 3),
(11, 'Danish Iqbal', 'danish@gmail.com', 3.30, 4),
(12, 'Maham Riaz', 'maham@gmail.com', 3.75, 4),
(13, 'Saad Ahmed', 'saad@gmail.com', 3.50, 4),
(14, 'Noor Fatima', 'noor@gmail.com', 3.88, 5),
(15, 'Omar Hassan', 'omar@gmail.com', 3.15, 5);

-- 4. INSERT COURSES

INSERT INTO courses VALUES
(1, 'Object Oriented Programming', 3, 1),
(2, 'Database Systems', 3, 1),
(3, 'Digital Logic Design', 3, 1),
(4, 'Circuit Analysis', 3, 2),
(5, 'Power Systems', 3, 2),
(6, 'Thermodynamics', 3, 3),
(7, 'Structural Engineering', 3, 4),
(8, 'Software Engineering', 3, 5);

-- 5. INSERT ENROLLMENTS

INSERT INTO enrollments VALUES
(1, 1, 1, 'Fall 2026'),
(2, 1, 2, 'Fall 2026'),
(3, 2, 1, 'Fall 2026'),
(4, 2, 3, 'Fall 2026'),
(5, 3, 1, 'Fall 2026'),
(6, 4, 2, 'Fall 2026'),
(7, 4, 3, 'Fall 2026'),
(8, 5, 4, 'Fall 2026'),
(9, 5, 5, 'Fall 2026'),
(10, 6, 4, 'Fall 2026'),
(11, 7, 5, 'Fall 2026'),
(12, 8, 6, 'Fall 2026'),
(13, 9, 6, 'Fall 2026'),
(14, 10, 6, 'Fall 2026'),
(15, 11, 7, 'Fall 2026'),
(16, 12, 7, 'Fall 2026'),
(17, 13, 7, 'Fall 2026'),
(18, 14, 8, 'Fall 2026'),
(19, 15, 8, 'Fall 2026'),
(20, 3, 2, 'Fall 2026');

-- 6. INSERT MARKS

INSERT INTO marks VALUES
(1, 1, 85, 100),
(2, 2, 90, 100),
(3, 3, 92, 100),
(4, 4, 78, 100),
(5, 5, 65, 100),
(6, 6, 88, 100),
(7, 7, 82, 100),
(8, 8, 75, 100),
(9, 9, 80, 100),
(10, 10, 95, 100),
(11, 11, 72, 100),
(12, 12, 89, 100),
(13, 13, 68, 100),
(14, 14, 96, 100),
(15, 15, 77, 100),
(16, 16, 91, 100),
(17, 17, 84, 100),
(18, 18, 93, 100),
(19, 19, 70, 100),
(20, 20, 87, 100);

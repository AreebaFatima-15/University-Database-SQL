-- =========================================
-- UNIVERSITY DATABASE PROJECT
-- BASIC SQL QUERIES (1–15)
-- =========================================

-- 1. Students with CGPA greater than 3.5
SELECT * FROM students
WHERE cgpa > 3.5;

-- 2. Students from Computer Engineering
SELECT * FROM students
WHERE dept_id = 1;

-- 3. Average CGPA of all students
SELECT AVG(cgpa) AS average_cgpa
FROM students;

-- 4. Highest CGPA
SELECT MAX(cgpa) AS highest_cgpa
FROM students;

-- 5. Lowest CGPA
SELECT MIN(cgpa) AS lowest_cgpa
FROM students;

-- 6. Count students by department
SELECT dept_id, COUNT(*) AS total_students
FROM students
GROUP BY dept_id;

-- 7. Average marks by course
SELECT e.course_id, AVG(m.marks_obtained) AS average_marks
FROM enrollments e
JOIN marks m ON e.enrollment_id = m.enrollment_id
GROUP BY e.course_id;

-- 8. Students with marks greater than 80
SELECT s.student_name, m.marks_obtained
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
WHERE m.marks_obtained > 80;

-- 9. Students with their department names
SELECT s.student_name, d.dept_name
FROM students s
JOIN departments d ON s.dept_id = d.dept_id;

-- 10. Students with their enrolled courses
SELECT s.student_name, c.course_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;

-- 11. Students with their marks
SELECT s.student_name, m.marks_obtained
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN marks m ON e.enrollment_id = m.enrollment_id;

-- 12. Courses with number of enrolled students
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id;

-- 13. Departments with more than 3 students
SELECT dept_id, COUNT(*) AS total_students
FROM students
GROUP BY dept_id
HAVING COUNT(*) > 3;

-- 14. Students who have no enrollment
SELECT s.*
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- 15. Top 3 students according to marks
SELECT s.student_name, m.marks_obtained
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
ORDER BY m.marks_obtained DESC
LIMIT 3;
-- =========================================
-- INTERMEDIATE SQL QUERIES (16–30)
-- =========================================

-- 16. Student name and department name
SELECT s.student_name, d.dept_name
FROM students s
JOIN departments d ON s.dept_id = d.dept_id;

-- 17. Student name and enrolled course
SELECT s.student_name, c.course_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;

-- 18. Student, course and marks
SELECT s.student_name, c.course_name, m.marks_obtained
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
JOIN marks m ON e.enrollment_id = m.enrollment_id;

-- 19. Course and number of enrolled students
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id;

-- 20. Department and number of students
SELECT d.dept_name, COUNT(s.student_id) AS total_students
FROM departments d
LEFT JOIN students s ON d.dept_id = s.dept_id
GROUP BY d.dept_id;

-- 21. Average marks for each course
SELECT c.course_name, AVG(m.marks_obtained) AS average_marks
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
GROUP BY c.course_id;

-- 22. Highest marks for each course
SELECT c.course_name, MAX(m.marks_obtained) AS highest_marks
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
GROUP BY c.course_id;

-- 23. Lowest marks for each course
SELECT c.course_name, MIN(m.marks_obtained) AS lowest_marks
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
GROUP BY c.course_id;

-- 24. Number of students in each course
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id;

-- 25. Average CGPA by department
SELECT d.dept_name, AVG(s.cgpa) AS average_cgpa
FROM departments d
JOIN students s ON d.dept_id = s.dept_id
GROUP BY d.dept_id;

-- 26. Students with CGPA above overall average
SELECT student_name, cgpa
FROM students
WHERE cgpa > (SELECT AVG(cgpa) FROM students);

-- 27. Students who scored above 80
SELECT DISTINCT s.student_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
WHERE m.marks_obtained > 80;

-- 28. Courses with more than 2 students
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id
HAVING COUNT(e.student_id) > 2;

-- 29. Departments with average CGPA above 3.0
SELECT d.dept_name, AVG(s.cgpa) AS average_cgpa
FROM departments d
JOIN students s ON d.dept_id = s.dept_id
GROUP BY d.dept_id
HAVING AVG(s.cgpa) > 3.0;

-- 30. Top 5 students by marks
SELECT s.student_name, m.marks_obtained
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
ORDER BY m.marks_obtained DESC
LIMIT 5;

-- =========================================
-- ADVANCED SQL QUERIES (31–49)
-- =========================================

-- 31. Students who have no enrollments
SELECT s.*
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- 32. Courses with zero enrollments
SELECT c.*
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
WHERE e.enrollment_id IS NULL;

-- 33. Department with the most students
SELECT d.dept_name, COUNT(s.student_id) AS total_students
FROM departments d
LEFT JOIN students s ON d.dept_id = s.dept_id
GROUP BY d.dept_id
ORDER BY total_students DESC
LIMIT 1;

-- 34. Total number of courses for each student
SELECT s.student_name, COUNT(e.course_id) AS total_courses
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id;

-- 35. Average marks of each student
SELECT s.student_name, AVG(m.marks_obtained) AS average_marks
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
GROUP BY s.student_id;

-- 36. Courses with average marks above 75
SELECT c.course_name, AVG(m.marks_obtained) AS average_marks
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
GROUP BY c.course_id
HAVING AVG(m.marks_obtained) > 75;

-- 37. Students who scored above their course average
SELECT s.student_name, c.course_name, m.marks_obtained
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
WHERE m.marks_obtained > (
    SELECT AVG(m2.marks_obtained)
    FROM enrollments e2
    JOIN marks m2 ON e2.enrollment_id = m2.enrollment_id
    WHERE e2.course_id = e.course_id
);

-- 38. Top student in each course
SELECT c.course_name, s.student_name, m.marks_obtained
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
JOIN students s ON e.student_id = s.student_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
WHERE m.marks_obtained = (
    SELECT MAX(m2.marks_obtained)
    FROM enrollments e2
    JOIN marks m2 ON e2.enrollment_id = m2.enrollment_id
    WHERE e2.course_id = c.course_id
);

-- 39. Departments where every student has CGPA above 3.0
SELECT d.dept_name
FROM departments d
JOIN students s ON d.dept_id = s.dept_id
GROUP BY d.dept_id
HAVING MIN(s.cgpa) > 3.0;

-- 40. Students with no marks recorded
SELECT DISTINCT s.student_id, s.student_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
LEFT JOIN marks m ON e.enrollment_id = m.enrollment_id
WHERE m.mark_id IS NULL;

-- 41. Students enrolled in more than 2 courses
SELECT s.student_name, COUNT(e.course_id) AS total_courses
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id
HAVING COUNT(e.course_id) > 2;

-- 42. Average marks of each student
SELECT s.student_name, AVG(m.marks_obtained) AS average_marks
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
GROUP BY s.student_id;

-- 43. Student with highest overall average
SELECT s.student_name, AVG(m.marks_obtained) AS average_marks
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
GROUP BY s.student_id
ORDER BY average_marks DESC
LIMIT 1;

-- 44. Course with highest average marks
SELECT c.course_name, AVG(m.marks_obtained) AS average_marks
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
GROUP BY c.course_id
ORDER BY average_marks DESC
LIMIT 1;

-- 45. Departments with more than 3 students
SELECT d.dept_name, COUNT(s.student_id) AS total_students
FROM departments d
JOIN students s ON d.dept_id = s.dept_id
GROUP BY d.dept_id
HAVING COUNT(s.student_id) > 3;

-- 46. Students whose average marks are above 80
SELECT s.student_name, AVG(m.marks_obtained) AS average_marks
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
GROUP BY s.student_id
HAVING AVG(m.marks_obtained) > 80;

-- 47. Number of students in each course
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id;

-- 48. Students enrolled in all courses offered by their department
SELECT s.student_name
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM courses c
    WHERE c.dept_id = s.dept_id
    AND NOT EXISTS (
        SELECT 1
        FROM enrollments e
        WHERE e.student_id = s.student_id
        AND e.course_id = c.course_id
    )
);

-- 49. Rank students by CGPA within each department
SELECT
    student_name,
    dept_id,
    cgpa,
    RANK() OVER (
        PARTITION BY dept_id
        ORDER BY cgpa DESC
    ) AS department_rank
FROM students;
-- =========================================
-- ADVANCED SQL QUERIES (50–69)
-- =========================================

-- 50. Second-highest CGPA
SELECT MAX(cgpa) AS second_highest_cgpa
FROM students
WHERE cgpa < (SELECT MAX(cgpa) FROM students);

-- 51. Top 3 students by CGPA
SELECT student_name, cgpa
FROM students
ORDER BY cgpa DESC
LIMIT 3;

-- 52. Students who scored above average marks
SELECT s.student_name, m.marks_obtained
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
WHERE m.marks_obtained > (
    SELECT AVG(marks_obtained) FROM marks
);

-- 53. Average marks for each course
SELECT c.course_name, AVG(m.marks_obtained) AS average_marks
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
GROUP BY c.course_id;

-- 54. Courses with no students
SELECT c.course_name
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
WHERE e.enrollment_id IS NULL;

-- 55. Department with highest average CGPA
SELECT d.dept_name, AVG(s.cgpa) AS average_cgpa
FROM departments d
JOIN students s ON d.dept_id = s.dept_id
GROUP BY d.dept_id
ORDER BY average_cgpa DESC
LIMIT 1;

-- 56. Students enrolled in multiple courses
SELECT s.student_name, COUNT(e.course_id) AS total_courses
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id
HAVING COUNT(e.course_id) > 1;

-- 57. Students with highest marks in each course
SELECT c.course_name, s.student_name, m.marks_obtained
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
JOIN students s ON e.student_id = s.student_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
WHERE m.marks_obtained = (
    SELECT MAX(m2.marks_obtained)
    FROM enrollments e2
    JOIN marks m2 ON e2.enrollment_id = m2.enrollment_id
    WHERE e2.course_id = c.course_id
);

-- 58. Total marks obtained by each student
SELECT s.student_name, SUM(m.marks_obtained) AS total_marks
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
GROUP BY s.student_id;

-- 59. Students whose CGPA is above their department average
SELECT s.student_name, s.cgpa, d.dept_name
FROM students s
JOIN departments d ON s.dept_id = d.dept_id
WHERE s.cgpa > (
    SELECT AVG(s2.cgpa)
    FROM students s2
    WHERE s2.dept_id = s.dept_id
);

-- 60. Duplicate email addresses
SELECT email, COUNT(*) AS occurrences
FROM students
GROUP BY email
HAVING COUNT(*) > 1;

-- 61. Rank students according to marks using RANK()
SELECT
    s.student_name,
    m.marks_obtained,
    RANK() OVER (ORDER BY m.marks_obtained DESC) AS marks_rank
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN marks m ON e.enrollment_id = m.enrollment_id;

-- 62. Students who have never enrolled in a course
SELECT s.student_name
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM enrollments e
    WHERE e.student_id = s.student_id
);

-- 63. Course with highest enrollment
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id
ORDER BY total_students DESC
LIMIT 1;

-- 64. Each department's average CGPA
SELECT d.dept_name, AVG(s.cgpa) AS average_cgpa
FROM departments d
JOIN students s ON d.dept_id = s.dept_id
GROUP BY d.dept_id;

-- 65. Students scoring above their course average
SELECT s.student_name, c.course_name, m.marks_obtained
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
JOIN marks m ON e.enrollment_id = m.enrollment_id
WHERE m.marks_obtained > (
    SELECT AVG(m2.marks_obtained)
    FROM enrollments e2
    JOIN marks m2 ON e2.enrollment_id = m2.enrollment_id
    WHERE e2.course_id = e.course_id
);

-- 66. Find duplicate student records
SELECT student_name, email, COUNT(*) AS occurrences
FROM students
GROUP BY student_name, email
HAVING COUNT(*) > 1;

-- 67. Second-highest marks in each course
SELECT course_name, marks_obtained
FROM (
    SELECT
        c.course_name,
        m.marks_obtained,
        DENSE_RANK() OVER (
            PARTITION BY c.course_id
            ORDER BY m.marks_obtained DESC
        ) AS marks_rank
    FROM courses c
    JOIN enrollments e ON c.course_id = e.course_id
    JOIN marks m ON e.enrollment_id = m.enrollment_id
)
WHERE marks_rank = 2;

-- 68. Rank students within each department
SELECT
    student_name,
    dept_id,
    cgpa,
    ROW_NUMBER() OVER (
        PARTITION BY dept_id
        ORDER BY cgpa DESC
    ) AS department_rank
FROM students;

-- 69. Departments with no students
SELECT d.dept_name
FROM departments d
LEFT JOIN students s ON d.dept_id = s.dept_id
WHERE s.student_id IS NULL;

-- Name: Buadu Nana Yaw Gyimah
-- ID: 22459957
-- CPEN 211 Project 1, University Course Registration System
--
-- Script 04, the queries for Task 4
--
-- TA Dave, please highlight one query at a time and press F5. If you run the whole
-- file together pgAdmin only shows the last result.

-- Query 1: All students in a particular department
-- The student table has no department, so I go through the programme.
SELECT s.student_id, s.first_name, s.last_name, s.level, p.programme_name
FROM student s
JOIN programme  p ON p.programme_id  = s.programme_id
JOIN department d ON d.department_id = p.department_id
WHERE d.department_name = 'Computer Engineering'
ORDER BY s.last_name, s.first_name;

-- Query 2: All courses offered by a department
SELECT c.course_code, c.course_title, c.credit_hours
FROM course c
JOIN department d ON d.department_id = c.department_id
WHERE d.department_name = 'Computer Engineering'
ORDER BY c.course_code;

-- Query 3: All courses registered by a particular student
SELECT sem.academic_year, sem.semester_number, c.course_code, c.course_title,
       o.section, r.registered_on
FROM course_registration r
JOIN course_offering o ON o.offering_id   = r.offering_id
JOIN course          c ON c.course_id     = o.course_id
JOIN semester      sem ON sem.semester_id = o.semester_id
WHERE r.student_id = '10900001'
ORDER BY sem.start_date, c.course_code;

-- Query 4: Number of students registered for each course
-- LEFT JOIN so a course with nobody in it still shows as 0. DISTINCT so a
-- student who retook the course is counted once.
SELECT c.course_code, c.course_title,
       COUNT(DISTINCT r.student_id) AS students_registered
FROM course c
LEFT JOIN course_offering     o ON o.course_id   = c.course_id
LEFT JOIN course_registration r ON r.offering_id = o.offering_id
GROUP BY c.course_id, c.course_code, c.course_title
ORDER BY students_registered DESC, c.course_code;

-- Query 5: Lecturers and the courses they teach
-- LEFT JOIN so lecturers with no course still come up.
SELECT l.title || ' ' || l.first_name || ' ' || l.last_name AS lecturer,
       d.department_code AS dept,
       COALESCE(STRING_AGG(DISTINCT c.course_code, ', '), 'No course assigned') AS courses
FROM lecturer l
JOIN department d ON d.department_id = l.department_id
LEFT JOIN course_offering o ON o.lecturer_id = l.lecturer_id
LEFT JOIN course          c ON c.course_id   = o.course_id
GROUP BY l.lecturer_id, l.title, l.first_name, l.last_name, d.department_code
ORDER BY l.last_name;

-- Query 6: Students who have not registered for any course
SELECT s.student_id, s.first_name, s.last_name, s.level
FROM student s
WHERE NOT EXISTS (
    SELECT 1 FROM course_registration r WHERE r.student_id = s.student_id
)
ORDER BY s.student_id;

-- Query 7a: Students registered for more than three courses in total
-- The count only exists after grouping, so it has to be HAVING and not WHERE.
SELECT s.student_id, s.first_name, s.last_name,
       COUNT(DISTINCT o.course_id) AS courses_registered
FROM student s
JOIN course_registration r ON r.student_id  = s.student_id
JOIN course_offering     o ON o.offering_id = r.offering_id
GROUP BY s.student_id, s.first_name, s.last_name
HAVING COUNT(DISTINCT o.course_id) > 3
ORDER BY courses_registered DESC, s.student_id;

-- Query 7b: The same question asked within a single semester
SELECT s.student_id, s.first_name, s.last_name,
       sem.academic_year, sem.semester_number,
       COUNT(*) AS courses_registered
FROM student s
JOIN course_registration r ON r.student_id    = s.student_id
JOIN course_offering     o ON o.offering_id   = r.offering_id
JOIN semester          sem ON sem.semester_id = o.semester_id
GROUP BY s.student_id, s.first_name, s.last_name, sem.semester_id
HAVING COUNT(*) > 3
ORDER BY s.student_id;

-- Query 8: Average score for each course
-- LEFT JOIN so a course with no results yet is listed with an empty average and
-- not left out.
SELECT c.course_code, c.course_title,
       COUNT(ar.score)         AS results,
       ROUND(AVG(ar.score), 2) AS average_score
FROM course c
LEFT JOIN course_offering     o  ON o.course_id        = c.course_id
LEFT JOIN course_registration r  ON r.offering_id      = o.offering_id
LEFT JOIN academic_result     ar ON ar.registration_id = r.registration_id
GROUP BY c.course_id, c.course_code, c.course_title
ORDER BY average_score DESC NULLS LAST, c.course_code;

-- Query 9: Student with the highest score in each course
-- The subquery gets the highest score for that course. I didn't use LIMIT 1
-- because it would drop one of the students when there is a tie.
SELECT c.course_code, s.student_id, s.first_name, s.last_name, ar.score
FROM academic_result ar
JOIN course_registration r ON r.registration_id = ar.registration_id
JOIN course_offering     o ON o.offering_id     = r.offering_id
JOIN course              c ON c.course_id       = o.course_id
JOIN student             s ON s.student_id      = r.student_id
WHERE ar.score = (
    SELECT MAX(ar2.score)
    FROM academic_result ar2
    JOIN course_registration r2 ON r2.registration_id = ar2.registration_id
    JOIN course_offering     o2 ON o2.offering_id     = r2.offering_id
    WHERE o2.course_id = o.course_id
)
ORDER BY c.course_code, s.student_id;

-- Query 10a: Academic transcript for one student
-- Courses with no result yet show as "In progress".
SELECT sem.academic_year, sem.semester_number AS sem,
       c.course_code, c.course_title, c.credit_hours AS credits,
       ar.score,
       COALESCE(g.grade, 'In progress') AS grade,
       g.grade_point
FROM course_registration r
JOIN course_offering o   ON o.offering_id     = r.offering_id
JOIN course c            ON c.course_id       = o.course_id
JOIN semester sem        ON sem.semester_id   = o.semester_id
LEFT JOIN academic_result ar ON ar.registration_id = r.registration_id
LEFT JOIN grade_scale g      ON ar.score BETWEEN g.min_score AND g.max_score
WHERE r.student_id = '10900004'
ORDER BY sem.start_date, c.course_code;

-- Query 10b: Transcript summary, with GPA per semester and cumulative GPA
-- GPA is the total of (credits x grade point) divided by the total credits
WITH semester_totals AS (
    SELECT sem.academic_year, sem.semester_number, sem.start_date,
           SUM(c.credit_hours)                 AS credits,
           SUM(c.credit_hours * g.grade_point) AS points
    FROM course_registration r
    JOIN course_offering o  ON o.offering_id     = r.offering_id
    JOIN course c           ON c.course_id       = o.course_id
    JOIN semester sem       ON sem.semester_id   = o.semester_id
    JOIN academic_result ar ON ar.registration_id = r.registration_id
    JOIN grade_scale g      ON ar.score BETWEEN g.min_score AND g.max_score
    WHERE r.student_id = '10900004'
    GROUP BY sem.semester_id
)
SELECT academic_year, semester_number AS sem, credits,
       ROUND(points / credits, 2) AS semester_gpa,
       ROUND(SUM(points)  OVER (ORDER BY start_date)
           / SUM(credits) OVER (ORDER BY start_date), 2) AS cumulative_gpa
FROM semester_totals
ORDER BY start_date;

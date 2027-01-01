-- Name: Buadu Nana Yaw Gyimah
-- ID: 22459957
-- CPEN 211 Project 1, University Course Registration System
--
-- Script 05, the function, view and trigger for Task 5
--
-- TA Dave, please run this whole file before 06_tests.sql, the tests need it.

-- A. Function: courses registered by a student
DROP FUNCTION IF EXISTS get_student_courses(VARCHAR);

CREATE FUNCTION get_student_courses(p_student_id VARCHAR)
RETURNS TABLE (
    academic_year   CHAR(9),
    semester_number SMALLINT,
    course_code     VARCHAR,
    course_title    VARCHAR,
    credit_hours    SMALLINT
)
LANGUAGE plpgsql
STABLE
AS $$
BEGIN
    -- A wrong ID gives an error. A real student with no courses just gives no rows.
    IF NOT EXISTS (SELECT 1 FROM student s WHERE s.student_id = p_student_id) THEN
        RAISE EXCEPTION 'Student % does not exist', p_student_id;
    END IF;

    RETURN QUERY
    SELECT sem.academic_year, sem.semester_number,
           c.course_code, c.course_title, c.credit_hours
    FROM course_registration r
    JOIN course_offering o ON o.offering_id   = r.offering_id
    JOIN course          c ON c.course_id     = o.course_id
    JOIN semester      sem ON sem.semester_id = o.semester_id
    WHERE r.student_id = p_student_id
    ORDER BY sem.start_date, c.course_code;
END;
$$;

-- B. View: students, their courses and their results
-- LEFT JOINs so students with no courses and courses with no result still show.
CREATE OR REPLACE VIEW student_academic_record AS
SELECT s.student_id,
       s.first_name || ' ' || s.last_name AS student_name,
       s.level,
       p.programme_name,
       d.department_name,
       sem.academic_year,
       sem.semester_number,
       c.course_code,
       c.course_title,
       c.credit_hours,
       ar.score,
       g.grade,
       g.grade_point
FROM student s
JOIN programme  p ON p.programme_id  = s.programme_id
JOIN department d ON d.department_id = p.department_id
LEFT JOIN course_registration r  ON r.student_id       = s.student_id
LEFT JOIN course_offering     o  ON o.offering_id      = r.offering_id
LEFT JOIN course              c  ON c.course_id        = o.course_id
LEFT JOIN semester          sem  ON sem.semester_id    = o.semester_id
LEFT JOIN academic_result     ar ON ar.registration_id = r.registration_id
LEFT JOIN grade_scale         g  ON ar.score BETWEEN g.min_score AND g.max_score;

-- C. Trigger: one registration per course per semester
-- UNIQUE (student_id, offering_id) already stops someone picking the same class
-- twice. The problem is sections. A and B of one course are different offerings,
-- so UNIQUE lets both through. The trigger checks the actual course and semester
-- so both cases are stopped.
CREATE OR REPLACE FUNCTION prevent_duplicate_registration()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    v_course_id   INTEGER;
    v_semester_id INTEGER;
    v_course_code VARCHAR;
BEGIN
    -- Lock the student first, so if two people register the same student at the
    -- same time the second one waits for the first. It is an UPDATE that changes
    -- nothing, and not SELECT ... FOR UPDATE, because of REPEATABLE READ. There the
    -- second transaction can't see what the first one added, so a plain lock lets
    -- the duplicate in. After an UPDATE PostgreSQL stops it with a serialization
    -- error, and the program tries again.
    UPDATE student SET level = level WHERE student_id = NEW.student_id;

    SELECT o.course_id, o.semester_id, c.course_code
    INTO v_course_id, v_semester_id, v_course_code
    FROM course_offering o
    JOIN course c ON c.course_id = o.course_id
    WHERE o.offering_id = NEW.offering_id;

    IF EXISTS (
        SELECT 1
        FROM course_registration r
        JOIN course_offering o ON o.offering_id = r.offering_id
        WHERE r.student_id    = NEW.student_id
          AND o.course_id     = v_course_id
          AND o.semester_id   = v_semester_id
          AND r.registration_id <> NEW.registration_id  -- skip the row we are editing
    ) THEN
        RAISE EXCEPTION 'Student % is already registered for % this semester',
            NEW.student_id, v_course_code
            USING ERRCODE = 'unique_violation';
    END IF;

    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_prevent_duplicate_registration ON course_registration;

CREATE TRIGGER trg_prevent_duplicate_registration
BEFORE INSERT OR UPDATE OF student_id, offering_id ON course_registration
FOR EACH ROW
EXECUTE FUNCTION prevent_duplicate_registration();

-- The same rule from the other side. Nobody is registering here, but changing the
-- course or semester of a class that already has students could leave one of them
-- with the same course twice, and the trigger above would never see it.
CREATE OR REPLACE FUNCTION protect_offering_with_students()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF (NEW.course_id, NEW.semester_id) IS DISTINCT FROM (OLD.course_id, OLD.semester_id)
       AND EXISTS (SELECT 1 FROM course_registration WHERE offering_id = OLD.offering_id) THEN
        RAISE EXCEPTION 'Offering % already has students, so its course and semester cannot change',
            OLD.offering_id
            USING ERRCODE = 'check_violation';
    END IF;
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_protect_offering ON course_offering;

CREATE TRIGGER trg_protect_offering
BEFORE UPDATE OF course_id, semester_id ON course_offering
FOR EACH ROW
EXECUTE FUNCTION protect_offering_with_students();

-- Demonstration: function and view
SELECT * FROM get_student_courses('10900001');

SELECT student_name, course_code, academic_year, semester_number, score, grade
FROM student_academic_record
WHERE student_id = '10900004'
ORDER BY academic_year, semester_number, course_code;

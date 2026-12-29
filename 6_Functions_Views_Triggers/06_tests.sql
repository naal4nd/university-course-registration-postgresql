-- Name: Buadu Nana Yaw Gyimah
-- ID: 22459957
-- CPEN 211 Project 1, University Course Registration System
--
-- Script 06, testing the trigger, the function and the constraints
--
-- TA Dave, you can run this as many times as you like. Each test tries something,
-- writes down what happened and then undoes it, so the sample data stays the same.

DROP TABLE IF EXISTS pg_temp.test_result;

CREATE TEMP TABLE test_result (
    test_no  INTEGER GENERATED ALWAYS AS IDENTITY,
    test     TEXT,
    expected TEXT,
    actual   TEXT,
    message  TEXT
);

-- Tries a statement and saves whether it went through. When it does go through I
-- raise an error on purpose, because that makes PostgreSQL undo it.
CREATE OR REPLACE PROCEDURE pg_temp.run_test(p_test TEXT, p_expected TEXT, p_sql TEXT)
LANGUAGE plpgsql AS $$
DECLARE
    v_actual  TEXT;
    v_message TEXT;
BEGIN
    BEGIN
        EXECUTE p_sql;
        RAISE EXCEPTION 'undo this test';
    EXCEPTION WHEN OTHERS THEN
        IF SQLERRM = 'undo this test' THEN
            v_actual := 'ACCEPTED';  v_message := '';
        ELSE
            v_actual := 'REJECTED';  v_message := SQLERRM;
        END IF;
    END;
    INSERT INTO test_result (test, expected, actual, message)
    VALUES (p_test, p_expected, v_actual, v_message);
END;
$$;

-- Student 10900026 is already in CPEN 211 section B for semester 3.
CALL pg_temp.run_test('Trigger: same section twice', 'REJECTED',
    $q$INSERT INTO course_registration (student_id, offering_id)
       SELECT '10900026', offering_id FROM course_offering
       WHERE course_id = 3 AND semester_id = 3 AND section = 'B'$q$);

CALL pg_temp.run_test('Trigger: other section, same semester', 'REJECTED',
    $q$INSERT INTO course_registration (student_id, offering_id)
       SELECT '10900026', offering_id FROM course_offering
       WHERE course_id = 3 AND semester_id = 3 AND section = 'A'$q$);

-- Student 10900028 has no courses, so these two should go through.
CALL pg_temp.run_test('Trigger: first registration', 'ACCEPTED',
    $q$INSERT INTO course_registration (student_id, offering_id)
       SELECT '10900028', offering_id FROM course_offering
       WHERE course_id = 3 AND semester_id = 1$q$);

CALL pg_temp.run_test('Trigger: retake in a later semester', 'ACCEPTED',
    $q$INSERT INTO course_registration (student_id, offering_id)
       SELECT '10900028', offering_id FROM course_offering
       WHERE course_id = 3 AND semester_id = 1;
       INSERT INTO course_registration (student_id, offering_id)
       SELECT '10900028', offering_id FROM course_offering
       WHERE course_id = 3 AND semester_id = 3 AND section = 'A'$q$);

CALL pg_temp.run_test('Function: unknown student ID', 'REJECTED',
    $q$SELECT * FROM get_student_courses('99999999')$q$);

CALL pg_temp.run_test('CHECK: score above 100', 'REJECTED',
    $q$UPDATE academic_result SET score = 105 WHERE registration_id = 1$q$);

CALL pg_temp.run_test('UNIQUE: repeated student email', 'REJECTED',
    $q$UPDATE student SET email = (SELECT email FROM student WHERE student_id = '10900001')
       WHERE student_id = '10900002'$q$);

CALL pg_temp.run_test('NOT NULL: student without a last name', 'REJECTED',
    $q$UPDATE student SET last_name = NULL WHERE student_id = '10900002'$q$);

CALL pg_temp.run_test('FOREIGN KEY: programme does not exist', 'REJECTED',
    $q$UPDATE student SET programme_id = 999 WHERE student_id = '10900002'$q$);

SELECT test_no, test, expected, actual,
       CASE WHEN expected = actual THEN 'PASS' ELSE 'FAIL' END AS outcome,
       message
FROM test_result
ORDER BY test_no;

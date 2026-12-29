# University Course Registration Database

A PostgreSQL database that replaces scattered department spreadsheets with one place for students, courses, lecturers, registrations and results. Built for CPEN 211 Database System Design at the University of Ghana.

![ER diagram](2_ER_Diagram/ER_Diagram.png)

## What it does

- **Stops duplicate registrations.** A trigger refuses a student who tries to take the same course twice in one semester, even in a different section. A UNIQUE constraint alone would let that through.
- **Produces transcripts.** Two queries give a student's grades and the GPA for each semester, with the cumulative GPA as a running total.
- **Keeps one copy of each fact.** The ten tables are normalized to Third Normal Form, and the report walks through each step.
- **Tests itself.** Nine checks cover the trigger, the function and the constraints, and all of them pass.

## Skills shown

Relational modelling, E/R diagrams, normalization (1NF to 3NF), joins, subqueries, CTEs, window functions, PL/pgSQL functions and triggers, views, constraints and testing.

## Run it

You need PostgreSQL 12 or newer.

    git clone https://github.com/naal4nd/university-course-registration-postgresql.git
    cd university-course-registration-postgresql
    psql -U postgres -f run_all.sql

This creates `university_db` with 30 students, 15 courses, 152 registrations and 92 results, then runs the queries and the tests.

Then try to break it. This student already takes CPEN 211 in another section, so the trigger refuses:

    INSERT INTO course_registration (student_id, offering_id)
    VALUES ('10900002', 17);

![The trigger refusing a duplicate registration](8_Screenshots/17_trigger_blocks_duplicate.png)

## Where to look

- [Table definitions](3_Database_Creation/02_create_tables.sql)
- [The ten queries](5_SQL_Queries/04_queries.sql)
- [Function, view and trigger](6_Functions_Views_Triggers/05_functions_views_triggers.sql)
- [Tests](6_Functions_Views_Triggers/06_tests.sql)
- [Guide for the teaching assistant](PLEASE_READ_TA_DAVID.md)

All students, lecturers and scores are made up.

## Related project

[Hospital Management and Patient Records](https://github.com/naal4nd/hospital-management-postgresql), with transactions, indexing, access control and a web app.

## Feedback

Spotted something I could model better? Open an issue. I am a Computer Engineering student at the University of Ghana and I am looking to improve.

**Buadu Nana Yaw Gyimah**

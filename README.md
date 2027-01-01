# University Course Registration Database

A student takes CPEN 211 in section A. Can they also be put in section B? A `UNIQUE` constraint says yes, because those are two different classes. This database says no, even when two people try it at the same moment.

![152 course titles becoming 15, and two sessions racing for one student](demo.gif)

**[Watch the project film](https://github.com/naal4nd/hospital-management-postgresql/blob/main/10_Demonstration_Video/Project_Film.mp4)** (2 minutes, with sound). The first 40 seconds are about this database.

> **This is a school project.** I built it for CPEN 211 Database System Design at the University of Ghana, where I study Computer Engineering. All students, lecturers and scores are made up.

## What it does

It replaces department spreadsheets with one PostgreSQL database for students, programmes, courses, lecturers, registrations and results.

- **One course, once a semester.** A trigger compares the course and not just the class. It holds when two sessions race each other, at all three isolation levels I [tested](6_Functions_Views_Triggers/07_concurrency_test.py).
- **Transcripts with a GPA.** Two queries give the grades, the GPA for each semester and the running total.
- **Every fact in one place.** Ten tables in Third Normal Form. Across the sample data a course title would have been typed 152 times in a flat table, and here it is stored 15 times.
- **It tests itself.** Sixteen checks cover the triggers, the function and the constraints, and they undo whatever they change.

![ER diagram](2_ER_Diagram/ER_Diagram.png)

![Sixteen tests passing](8_Screenshots/18_all_tests_pass.png)

## What changed in version 2

The version I submitted passed its tests. Then I ran two registrations at once under `REPEATABLE READ`, and the student ended up in both sections. The trigger was locking the student, but the second session couldn't see what the first had added. The fix is one line, and the [changelog](CHANGELOG.md) explains why it works, along with the smaller problems I found.

## Run it

You need PostgreSQL 12 or newer.

    git clone https://github.com/naal4nd/university-course-registration-postgresql.git
    cd university-course-registration-postgresql
    psql -U postgres -f run_all.sql

This creates `university_db` with 30 students, 15 courses, 152 registrations and 92 results, then runs the queries and the tests. To see the race:

    pip install "psycopg[binary]"
    python 6_Functions_Views_Triggers/07_concurrency_test.py

Or try to break it by hand. This student is already in CPEN 211, in another section:

    INSERT INTO course_registration (student_id, offering_id)
    VALUES ('10900002', 17);

## Where to look

- [Table definitions](3_Database_Creation/02_create_tables.sql)
- [The ten queries](5_SQL_Queries/04_queries.sql)
- [Function, view and triggers](6_Functions_Views_Triggers/05_functions_views_triggers.sql)
- [Normalization report](7_Normalization_Report/Database_Normalization_Report.docx)
- [Guide for the teaching assistant](PLEASE_READ_TA_DAVID.md)

It doesn't check prerequisites or maximum credits, because the assignment didn't ask for them.

## Also from this course

[Accra Hospital Records](https://github.com/naal4nd/hospital-management-postgresql), with locking, indexing, row-level security and a website.

Spotted something I could model better? Open an issue.

**Buadu Nana Yaw Gyimah**

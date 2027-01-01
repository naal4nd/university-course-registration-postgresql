# PLEASE READ, TA DAVE

**Project 1: University Course Registration System**

Name: Buadu Nana Yaw Gyimah. ID: 22459957. Course: CPEN 211, Database System Design.

Hello TA Dave. This document shows you where everything is, in the order of the question paper, so you can mark it without searching through the folders. Everything you need to read first is in here. Each task below has its marks from the question paper, the file to open and what to look for.

## If You Have Ten Minutes

1. Open **ER_Diagram_Lecture_Notation.png** in 2_ER_Diagram. It is drawn the way we were taught in Week 3.
2. Open **Database_Requirements_Document.docx** in 1_Requirements_Document. It explains the design and how I resolved the many-to-many relationships.
3. Look through **8_Screenshots** from 01 to 19. They follow the order I ran the scripts.
4. Look at **18_all_tests_pass.png**. It shows sixteen tests on the triggers, the function and the constraints, and all of them passed.

## What the System Does

It keeps students, lecturers, programmes, courses, registrations and results for a university, in ten tables.

- **No course twice in a semester.** A student can't register for two sections of the same course in one semester, even if two people try it at the same moment.
- **Every title is stored once.** The 152 registrations point to 15 courses, so a title is corrected in one place.
- **Grades come from the score.** The grade bands are in their own table and can't overlap.

## Where to Find Each Task

**Task 1. Entities and attributes (10 marks)**

- Open: Database_Requirements_Document.docx, sections 2 and 3
- What you will see: All seven areas in the question, with the purpose and attributes of each entity

**Task 2. ER diagram (15 marks)**

- Open: 2_ER_Diagram, and section 4 of the requirements document
- What you will see: The diagram in the lecture notation, the same design with primary and foreign keys, and the one pgAdmin made. Section 4.3 explains the many-to-many relationships.

**Task 3. Database and data (20 marks)**

- Open: 02_create_tables.sql and 03_insert_data.sql, screenshots 01 to 03
- What you will see: Ten tables with keys and constraints, and record counts above the minimum

**Task 4. Ten queries (25 marks)**

- Open: 04_queries.sql, screenshots 04 to 15
- What you will see: One screenshot for each query with its result. Query 7 and Query 10 have two parts.

**Task 5. Function, view and trigger (15 marks)**

- Open: 05_functions_views_triggers.sql, screenshots 16 to 19
- What you will see: The function and the view returning results, and the trigger refusing a duplicate registration

**Task 6. Normalization (15 marks)**

- Open: Database_Normalization_Report.docx
- What you will see: The functional dependencies, then 1NF, 2NF and 3NF one step at a time on a real example

## How to Run It

It needs PostgreSQL 12 or newer. I used version 18 with pgAdmin 4.

1. Open the Query Tool on the **postgres** database, open 01_create_database.sql and press F5.
2. Refresh the list of databases, click **university_db** and open a new Query Tool there.
3. Run 02, 03, 04, 05 and 06 in that order. In 04, please highlight one query at a time, because pgAdmin only shows the last result.

From the command line, this does everything at once from the project folder:

    psql -U postgres -f run_all.sql

It creates university_db, so drop that first if you already have one.

## Something to Try

Run this after script 05. Student 10900002 is already taking CPEN 211 in section B this semester, and this tries to put them in section A as well. A UNIQUE constraint would allow it, but the trigger refuses it.

    INSERT INTO course_registration (student_id, offering_id)
    VALUES ('10900002', 17);

## What Changed Since the First Version

The first version passed its own ten tests. I then looked for problems those tests didn't cover. All of these are fixed, and the ten queries still give the same results on the sample data.

- **Two sessions at once:** under REPEATABLE READ, two sessions could register one student for two sections of the same course. The trigger now updates the student row, so the second session is refused. 07_concurrency_test.py checks this at three isolation levels.
- **Changing a class:** changing the course of a class that already had students could give someone the same course twice. The trigger trg_protect_offering refuses it (tests 11 and 12).
- **Grade bands:** two bands could overlap, so a score could have two grades. An EXCLUDE constraint stops it (test 13).
- **Academic years and semesters:** 2025/2099 was accepted, and two semesters could overlap. Both are refused (tests 14 and 15).
- **Blank names:** a name made of spaces was accepted. It is now refused (test 16).
- **Query 8:** a course with no results was left out of the list. It now shows with an empty average.
- **Reports:** the requirements and normalization reports now explain why this rule needs a trigger and not a UNIQUE constraint.

No table, column or relationship was added or removed, so the diagrams are the same.

## Good to Know

- All the students, lecturers and scores are made up.
- Screenshots 02, 12, 18 and 19 were taken on PostgreSQL 16 on Linux after the corrections. The others are from my laptop.
- The things the design does not cover, such as prerequisites and maximum credits, are listed in section 7 of the requirements document.

Thank you for taking the time to go through my work.

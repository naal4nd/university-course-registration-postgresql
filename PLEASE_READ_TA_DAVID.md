# PLEASE READ, TA DAVE

**Project 1: University Course Registration System**

Name: Buadu Nana Yaw Gyimah. ID: 22459957. Course: CPEN 211, Database System Design.

Hello TA Dave. This page shows you where everything is, in the order of the question paper, so you can mark it without searching through the folders. Each task below has its marks from the question paper, the file to open and what to look for.

## If You Have Ten Minutes

1. Open **ER_Diagram_Lecture_Notation.png** in 2_ER_Diagram. It is drawn the way we were taught in Week 3.
2. Open **Database_Requirements_Document.docx** in 1_Requirements_Document. It explains the design and how I resolved the many-to-many relationships.
3. Look through **8_Screenshots** from 01 to 19. They follow the order I ran the scripts.
4. Look at **18_all_tests_pass.png**. It shows sixteen tests on the triggers, the function and the constraints, and all of them passed.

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

## Good to Know

- All the students, lecturers and scores are made up.
- This is the corrected version. CHANGELOG.md lists what changed since the first one and why.
- Screenshots 02, 12, 18 and 19 were taken on PostgreSQL 16 on Linux after the corrections. The others are from my laptop.
- The things the design does not cover, such as prerequisites and maximum credits, are listed in section 7 of the requirements document.

Thank you for taking the time to go through my work.

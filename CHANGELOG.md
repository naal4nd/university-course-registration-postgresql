# Changelog

CPEN 211 Project 1, University Course Registration System.

## Version 2, 1 January 2027

The first version passed its own ten tests. These are the problems those tests didn't look for. Everything was checked on PostgreSQL 16, and the ten queries still give the same results on the sample data.

| File | Original problem | What changed | Why | Checked |
|---|---|---|---|---|
| 05_functions_views_triggers.sql | Under `REPEATABLE READ`, two sessions could register one student for two sections of the same course | The trigger updates the student row without changing it, where it used to only lock it | The second session can't see the first one's row, so a lock isn't enough. After an update PostgreSQL raises a serialization error | PASS, 07_concurrency_test.py at three isolation levels |
| 05_functions_views_triggers.sql | Changing the course of a class that had students could give a student the same course twice | New trigger `trg_protect_offering` | The registration trigger never runs when only the class changes | PASS, tests 11 and 12 |
| 02_create_tables.sql | Grade bands could overlap | `EXCLUDE` constraint on the score range | A score in two bands shows twice on a transcript and counts twice in the GPA | PASS, test 13 |
| 02_create_tables.sql | 2025/2099 was accepted as an academic year | `CHECK` that the second year follows the first | The pattern only checked for digits | PASS, test 14 |
| 02_create_tables.sql | Two semesters could overlap | `EXCLUDE` constraint on the dates | A date should belong to one semester at most | PASS, test 15 |
| 02_create_tables.sql | A name of spaces was accepted for students and lecturers | `CHECK` with `TRIM` | `NOT NULL` doesn't stop it | PASS, test 16 |
| 04_queries.sql, query 8 | A course with no results disappeared from the list | `LEFT JOIN`, with empty averages last | It hides courses that are waiting for results | PASS, same output on the sample data |
| 06_tests.sql | Ten tests | Sixteen tests | Covers the new rules | PASS, 16 of 16 |
| 07_concurrency_test.py | Did not exist | New | The first version claimed to handle two users but had no test for it | PASS |
| Requirements and normalization reports | Did not mention the rule {student, course, semester} → offering or why it needs a trigger | Explained, with the trade-off against 3NF | It is the reason the trigger exists | Read against the scripts |
| 2_ER_Diagram/ER_Diagram.mmd | The diagram could not be edited | Mermaid source added | No table or relationship changed, so the drawings are still right | Rendered |

No table, column or relationship was added or removed.

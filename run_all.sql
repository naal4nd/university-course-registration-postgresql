-- Name: Buadu Nana Yaw Gyimah
-- ID: 22459957
-- CPEN 211 Project 1, University Course Registration System
--
-- TA Dave, this runs all the scripts at once, but only from the command line:
--   psql -U postgres -f run_all.sql
-- It won't work in pgAdmin because \i and \c belong to psql. In pgAdmin please
-- open the numbered scripts one after the other.
\set ON_ERROR_STOP on
\encoding UTF8
\pset pager off
\i 3_Database_Creation/01_create_database.sql
\c university_db
\i 3_Database_Creation/02_create_tables.sql
\i 4_Insert_Statements/03_insert_data.sql
\i 5_SQL_Queries/04_queries.sql
\i 6_Functions_Views_Triggers/05_functions_views_triggers.sql
\i 6_Functions_Views_Triggers/06_tests.sql

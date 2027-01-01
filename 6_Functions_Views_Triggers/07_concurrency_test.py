"""CPEN 211 Project 1

Two people register the same student for CPEN 211 at the same moment, one in
section A and one in section B. Only one of them may succeed.

Needs: pip install "psycopg[binary]". Set PGPASSWORD first, then:
    python 07_concurrency_test.py
It uses student 10900028, who has no courses, and removes what it added.
"""
import os
import sys
import threading
import time

import psycopg

DSN = dict(host=os.getenv("PGHOST", "localhost"), user=os.getenv("PGUSER", "postgres"),
           dbname="university_db")
STUDENT = "10900028"
INSERT = """INSERT INTO course_registration (student_id, offering_id)
            SELECT %s, offering_id FROM course_offering
            WHERE course_id = 3 AND semester_id = 3 AND section = %s"""


def clean():
    with psycopg.connect(**DSN) as conn:
        conn.execute("DELETE FROM course_registration WHERE student_id = %s", [STUDENT])


def run(level):
    clean()
    a, b = psycopg.connect(**DSN), psycopg.connect(**DSN)
    for conn in (a, b):
        conn.isolation_level = level
        conn.execute("SELECT COUNT(*) FROM course_registration")  # both take their snapshot
    a.execute(INSERT, [STUDENT, "A"])
    result = []

    def second():
        try:
            b.execute(INSERT, [STUDENT, "B"])
            b.commit()
            result.append("ACCEPTED")
        except psycopg.Error as error:
            b.rollback()
            result.append("refused: " + error.diag.message_primary)

    thread = threading.Thread(target=second)
    thread.start()
    time.sleep(0.4)  # B is waiting by now
    a.commit()
    thread.join()
    with psycopg.connect(**DSN) as conn:
        rows = conn.execute("SELECT COUNT(*) FROM course_registration WHERE student_id = %s",
                            [STUDENT]).fetchone()[0]
    a.close()
    b.close()
    print(f"{'PASS' if rows == 1 else 'FAIL'}  {level.name:<16} registrations saved: {rows}   B was {result[0]}")
    return rows == 1


if __name__ == "__main__":
    levels = psycopg.IsolationLevel
    outcome = [run(x) for x in (levels.READ_COMMITTED, levels.REPEATABLE_READ, levels.SERIALIZABLE)]
    clean()
    sys.exit(0 if all(outcome) else 1)

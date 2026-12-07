# StudySync — MAC 250 final project

A proposed Python application for managing college study groups and session attendance. This project implements the database backend, not a Python frontend.

## Run the database
Use SQLite (or DB Browser for SQLite). Create a new empty database and execute `studysync.sql` once. In the SQLite CLI: `sqlite3 studysync.db < studysync.sql`. Run each SELECT individually to inspect its result grid.

## Design and 3NF
- Students and courses store independent facts; their alternate keys are email and course_code.
- Study groups reference one course; study sessions reference one group.
- group_members resolves the student/group many-to-many relationship. joined_on depends on both key columns.
- attendance resolves the student/session many-to-many relationship. attendance_status depends on both key columns.
- All values are atomic (1NF); non-key attributes depend on the whole key (2NF); no non-key attribute determines another non-key attribute (3NF), under the stated business rules.
- All columns are required. All foreign keys are INTEGER. Composite keys prevent duplicate memberships and attendance records.
- Business rule: attendance should be recorded only for group members; this cross-table rule is enforced by the proposed application, not by this schema. Attendance percentages cover recorded statuses only, not all members or all possible sessions.
- SQLite uses type affinity rather than enforcing VARCHAR length or DATE format; the app should validate those values.

## Verified sample results

### Group popularity

| course_code | group_name | member_count |
| --- | --- | --- |
| MAC250 | SQL Lab | 3 |
| MAT150 | Math Circle | 1 |
| MAC237 | Systems Review | 1 |

### Student participation

| full_name | recorded_sessions | sessions_attended |
| --- | --- | --- |
| Maya Chen | 2 | 2 |
| Sam Patel | 1 | 1 |
| Alex Rivera | 0 | 0 |
| Jordan Lee | 1 | 0 |
| Taylor Kim | 1 | 0 |

### Attendance rate by group

| group_name | recorded_attendance | attendance_pct |
| --- | --- | --- |
| Systems Review | 1 | 100.0 |
| SQL Lab | 3 | 66.7 |
| Math Circle | 1 | 0.0 |

## ERD submission
Import `studysync.dbml` into dbdiagram.io and use its PDF export for the exact visual canvas requested by the instructor. The included PDF is an independently rendered equivalent diagram, not a dbdiagram.io export.

## GitHub
Create a public repository named `studysync-db`, upload the deliverables, commit, and copy its URL. No remote repository has been created.

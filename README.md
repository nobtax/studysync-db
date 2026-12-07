# StudySync

StudySync is a relational database backend for a college study group management application. It manages students, courses, group memberships, study sessions, and attendance. The database is implemented in SQLite and designed for integration with a Python application.

## Database schema

| Table | Purpose |
| --- | --- |
| `students` | Student profiles and unique email addresses |
| `courses` | Course codes and names |
| `study_groups` | Study groups associated with courses |
| `group_members` | Student memberships and joining dates |
| `study_sessions` | Session dates and topics |
| `attendance` | Attendance status for each student and session |

The schema follows Third Normal Form (3NF). The `group_members` and `attendance` junction tables resolve many-to-many relationships using composite primary keys. Primary keys, foreign keys, unique constraints, and required fields maintain relational integrity.

## Analytical queries

The database includes 25 sample records and three analytical queries:

1. **Group popularity:** Counts registered members per study group.
2. **Student participation:** Measures recorded and attended sessions per student.
3. **Attendance rates:** Calculates the percentage of recorded attendance marked present for each group.

## Project files

- `studysync.dbml` — Database schema in DBML format.
- `studysync_erd.pdf` — Entity-relationship diagram.
- `studysync.sql` — Table definitions, sample data, and analytical queries.
- `studysync_presentation.pptx` — Application and database design overview.

## Running the database

Execute `studysync.sql` in a new SQLite database using the SQLite command-line interface or DB Browser for SQLite.

```bash
sqlite3 studysync.db < studysync.sql
```

The script creates all six tables, populates the sample data, and executes the analytical queries. Foreign key enforcement is enabled in the script.

## Scope

This project implements the database layer rather than a user interface. The application layer is responsible for validating membership before recording attendance. Attendance percentages are based on recorded attendance statuses.

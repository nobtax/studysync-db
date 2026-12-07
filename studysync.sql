-- StudySync | SQLite | Run once in an empty database.
PRAGMA foreign_keys = ON;
BEGIN;

-- PHASE 2: DDL
CREATE TABLE students (
  student_id INTEGER NOT NULL PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE courses (
  course_id INTEGER NOT NULL PRIMARY KEY,
  course_code VARCHAR(20) NOT NULL UNIQUE,
  course_name VARCHAR(100) NOT NULL
);

CREATE TABLE study_groups (
  group_id INTEGER NOT NULL PRIMARY KEY,
  course_id INTEGER NOT NULL,
  group_name VARCHAR(100) NOT NULL,
  FOREIGN KEY (course_id) REFERENCES courses (course_id)
);

CREATE TABLE group_members (
  group_id INTEGER NOT NULL,
  student_id INTEGER NOT NULL,
  joined_on DATE NOT NULL,
  PRIMARY KEY (group_id, student_id),
  FOREIGN KEY (group_id) REFERENCES study_groups (group_id),
  FOREIGN KEY (student_id) REFERENCES students (student_id)
);

CREATE TABLE study_sessions (
  session_id INTEGER NOT NULL PRIMARY KEY,
  group_id INTEGER NOT NULL,
  session_date DATE NOT NULL,
  topic VARCHAR(100) NOT NULL,
  FOREIGN KEY (group_id) REFERENCES study_groups (group_id)
);

CREATE TABLE attendance (
  session_id INTEGER NOT NULL,
  student_id INTEGER NOT NULL,
  attendance_status VARCHAR(10) NOT NULL,
  PRIMARY KEY (session_id, student_id),
  CHECK (attendance_status IN ('Present', 'Absent')),
  FOREIGN KEY (session_id) REFERENCES study_sessions (session_id),
  FOREIGN KEY (student_id) REFERENCES students (student_id)
);

-- PHASE 3: Sample data
INSERT INTO students (student_id, full_name, email) VALUES
  (1, 'Maya Chen', 'maya@example.com'),
  (2, 'Jordan Lee', 'jordan@example.com'),
  (3, 'Alex Rivera', 'alex@example.com'),
  (4, 'Sam Patel', 'sam@example.com'),
  (5, 'Taylor Kim', 'taylor@example.com');

INSERT INTO courses (course_id, course_code, course_name) VALUES
  (1, 'MAC250', 'Database Systems'),
  (2, 'MAC237', 'Computer Systems'),
  (3, 'MAT150', 'College Mathematics');

INSERT INTO study_groups (group_id, course_id, group_name) VALUES
  (1, 1, 'SQL Lab'),
  (2, 2, 'Systems Review'),
  (3, 3, 'Math Circle');

INSERT INTO group_members (group_id, student_id, joined_on) VALUES
  (1, 1, '2026-11-01'),
  (1, 2, '2026-11-01'),
  (1, 3, '2026-11-02'),
  (2, 4, '2026-11-02'),
  (3, 5, '2026-11-03');

INSERT INTO study_sessions (session_id, group_id, session_date, topic) VALUES
  (1, 1, '2026-11-10', 'SQL joins'),
  (2, 1, '2026-11-17', 'Normalization'),
  (3, 2, '2026-11-12', 'Operating systems'),
  (4, 3, '2026-11-13', 'Linear equations');

INSERT INTO attendance (session_id, student_id, attendance_status) VALUES
  (1, 1, 'Present'),
  (1, 2, 'Absent'),
  (2, 1, 'Present'),
  (3, 4, 'Present'),
  (4, 5, 'Absent');
COMMIT;

-- Analytical queries
-- Query 1: Group popularity
SELECT c.course_code, g.group_name, COUNT(m.student_id) AS member_count
FROM study_groups AS g
JOIN courses AS c ON c.course_id = g.course_id
LEFT JOIN group_members AS m ON m.group_id = g.group_id
GROUP BY c.course_code, g.group_id, g.group_name
ORDER BY member_count DESC, g.group_name;

-- Query 2: Student participation
SELECT s.full_name, COUNT(a.session_id) AS recorded_sessions,
       SUM(CASE WHEN a.attendance_status = 'Present' THEN 1 ELSE 0 END) AS sessions_attended
FROM students AS s
LEFT JOIN attendance AS a ON a.student_id = s.student_id
GROUP BY s.student_id, s.full_name
ORDER BY sessions_attended DESC, s.full_name;

-- Query 3: Attendance rate by group
SELECT g.group_name, COUNT(a.student_id) AS recorded_attendance,
       ROUND(100.0 * SUM(CASE WHEN a.attendance_status = 'Present' THEN 1 ELSE 0 END)
             / NULLIF(COUNT(a.student_id), 0), 1) AS attendance_pct
FROM study_groups AS g
LEFT JOIN study_sessions AS ss ON ss.group_id = g.group_id
LEFT JOIN attendance AS a ON a.session_id = ss.session_id
GROUP BY g.group_id, g.group_name
ORDER BY attendance_pct DESC, g.group_name;

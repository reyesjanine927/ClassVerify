-- Supabase seed based on the user's exported MySQL db_project.sql.
-- The first six Attendance_Log rows below are copied from that export.
-- Rows 7-15 are labeled sample/demo attendance added for the Week 18
-- requirement of at least 15 realistic rows; they are not verified check-ins.

INSERT INTO instructor (instructor_id, instructor_name) VALUES
  ('INS-001', 'Dr. Joni Neil B. Capucao');

INSERT INTO room (room_no, building_name) VALUES
  ('IITRM7', 'Institute of Information Technology'),
  ('R27 Comlab', 'Institute of Information Technology');

INSERT INTO student (student_id, barcode, student_name, section, photo_url) VALUES
  ('202410111', 'BARCODE-001234567', 'Jane R. Parone', 'BSIT-3A', 'uploads/checkin_190469adfedc6b74.jpg'),
  ('202410123', 'BARCODE-001234568', 'Jr C. John', 'BSIT-3A', NULL),
  ('202410182', 'BARCODE-012345678', 'Ma. Jasmine P. Reyes', 'BSIT-3A', NULL),
  ('202410405', 'BARCODE-001234555', 'Kim', 'BSIT-3A', 'uploads/checkin_3e3fa6188d36952f.jpg'),
  ('202410440', 'BARCODE-987654321', 'Jimrex Bengoa. Lorenzana', 'BSIT-3A', NULL),
  ('202410491', 'BARCODE-123456789', 'Ma. Janine P. Reyes', 'BSIT-3A', 'uploads/checkin_b060aa8fa939a63a.jpg');

-- IM1 schedule details use the class timetable supplied by the student.
INSERT INTO schedule (schedule_id, subject_code, subject_title, day_of_week, time_start, time_end, room_no, instructor_id, is_active) VALUES
  ('SCH-1001', 'IM1', 'Advanced Database Systems', 'Tuesday', '10:00:00', '12:00:00', 'R27 Comlab', 'INS-001', TRUE);

-- Attendance rows 1-6 are copied from db_project.sql; rows 7-15 are clearly
-- synthetic practice data using existing students and the original schedule.
INSERT INTO attendance_log (log_id, student_id, schedule_id, scan_time, photo_url, attendance_status) VALUES
  (1, '202410440', 'SCH-1001', '2026-11-02 01:57:42+00', 'http://localhost/photos/jimrex_proof.jpg', 'Present'),
  (2, '202410182', 'SCH-1001', '2026-12-12 06:05:50+00', 'uploads/checkin_d3bd6b0d3f8a48c9.jpg', 'Late'),
  (3, '202410111', 'SCH-1001', '2026-12-12 07:06:13+00', 'uploads/checkin_190469adfedc6b74.jpg', 'Late'),
  (4, '202410491', 'SCH-1001', '2026-12-12 09:04:08+00', 'uploads/checkin_f65474b9fc9b3e89.jpg', 'Late'),
  (5, '202410491', 'SCH-1001', '2026-12-12 09:28:33+00', 'uploads/checkin_b060aa8fa939a63a.jpg', 'Late'),
  (6, '202410405', 'SCH-1001', '2026-12-12 12:22:58+00', 'uploads/checkin_3e3fa6188d36952f.jpg', 'Late'),
  (7, '202410123', 'SCH-1001', '2026-11-04 00:01:12+00', '/demo/sample-evidence-07.jpg', 'Present'),
  (8, '202410182', 'SCH-1001', '2026-11-11 00:13:20+00', '/demo/sample-evidence-08.jpg', 'Late'),
  (9, '202410111', 'SCH-1001', '2026-11-18 00:04:06+00', '/demo/sample-evidence-09.jpg', 'Present'),
  (10, '202410405', 'SCH-1001', '2026-11-25 00:19:44+00', '/demo/sample-evidence-10.jpg', 'Late'),
  (11, '202410440', 'SCH-1001', '2026-12-02 00:02:37+00', '/demo/sample-evidence-11.jpg', 'Present'),
  (12, '202410491', 'SCH-1001', '2026-12-03 00:05:55+00', '/demo/sample-evidence-12.jpg', 'Present'),
  (13, '202410123', 'SCH-1001', '2026-12-05 00:16:21+00', '/demo/sample-evidence-13.jpg', 'Late'),
  (14, '202410182', 'SCH-1001', '2026-12-09 00:03:18+00', '/demo/sample-evidence-14.jpg', 'Present'),
  (15, '202410405', 'SCH-1001', '2026-12-10 00:22:07+00', '/demo/sample-evidence-15.jpg', 'Late');

SELECT setval(pg_get_serial_sequence('attendance_log', 'log_id'),
              COALESCE((SELECT MAX(log_id) FROM attendance_log), 1));

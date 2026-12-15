-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.4.3 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- Dumping structure for table classverify_db.attendance_log
CREATE TABLE IF NOT EXISTS `attendance_log` (
  `Log_ID` int NOT NULL AUTO_INCREMENT,
  `Student_ID` varchar(20) NOT NULL,
  `Schedule_ID` varchar(20) NOT NULL,
  `Scan_Time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `Photo_URL` varchar(255) NOT NULL,
  `Attendance_Status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Log_ID`),
  KEY `Student_ID` (`Student_ID`),
  KEY `Schedule_ID` (`Schedule_ID`),
  KEY `idx_attendance_status` (`Attendance_Status`,`Schedule_ID`),
  CONSTRAINT `attendance_log_ibfk_1` FOREIGN KEY (`Student_ID`) REFERENCES `student` (`Student_ID`) ON DELETE CASCADE,
  CONSTRAINT `attendance_log_ibfk_2` FOREIGN KEY (`Schedule_ID`) REFERENCES `schedule` (`Schedule_ID`) ON DELETE CASCADE,
  CONSTRAINT `attendance_log_chk_1` CHECK ((`Attendance_Status` in (_utf8mb4'Present',_utf8mb4'Late')))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table classverify_db.attendance_log: ~5 rows (approximately)
INSERT INTO `attendance_log` (`Log_ID`, `Student_ID`, `Schedule_ID`, `Scan_Time`, `Photo_URL`, `Attendance_Status`) VALUES
	(1, '202410440', 'SCH-1001', '2026-11-02 01:57:42', 'http://localhost/photos/jimrex_proof.jpg', 'Present'),
	(2, '202410182', 'SCH-1001', '2026-12-12 06:05:50', 'uploads/checkin_d3bd6b0d3f8a48c9.jpg', 'Late'),
	(3, '202410111', 'SCH-1001', '2026-12-12 07:06:13', 'uploads/checkin_190469adfedc6b74.jpg', 'Late'),
	(4, '202410491', 'SCH-1001', '2026-12-12 09:04:08', 'uploads/checkin_f65474b9fc9b3e89.jpg', 'Late'),
	(5, '202410491', 'SCH-1001', '2026-12-12 09:28:33', 'uploads/checkin_b060aa8fa939a63a.jpg', 'Late'),
	(6, '202410405', 'SCH-1001', '2026-12-12 12:22:58', 'uploads/checkin_3e3fa6188d36952f.jpg', 'Late');

-- Dumping structure for table classverify_db.instructor
CREATE TABLE IF NOT EXISTS `instructor` (
  `Instructor_ID` varchar(20) NOT NULL,
  `Instructor_Name` varchar(100) NOT NULL,
  PRIMARY KEY (`Instructor_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table classverify_db.instructor: ~0 rows (approximately)
INSERT INTO `instructor` (`Instructor_ID`, `Instructor_Name`) VALUES
	('INS-001', 'Dr. Joni Neil B. Capucao');

-- Dumping structure for table classverify_db.room
CREATE TABLE IF NOT EXISTS `room` (
  `Room_No` varchar(20) NOT NULL,
  `Building_Name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`Room_No`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table classverify_db.room: ~0 rows (approximately)
INSERT INTO `room` (`Room_No`, `Building_Name`) VALUES
	('IITRM7', 'Institute of Information Technology');

-- Dumping structure for table classverify_db.schedule
CREATE TABLE IF NOT EXISTS `schedule` (
  `Schedule_ID` varchar(20) NOT NULL,
  `Subject_Code` varchar(50) NOT NULL,
  `Time_Start` time NOT NULL,
  `Room_No` varchar(20) DEFAULT NULL,
  `Instructor_ID` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Schedule_ID`),
  KEY `Room_No` (`Room_No`),
  KEY `Instructor_ID` (`Instructor_ID`),
  CONSTRAINT `schedule_ibfk_1` FOREIGN KEY (`Room_No`) REFERENCES `room` (`Room_No`) ON DELETE RESTRICT,
  CONSTRAINT `schedule_ibfk_2` FOREIGN KEY (`Instructor_ID`) REFERENCES `instructor` (`Instructor_ID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table classverify_db.schedule: ~0 rows (approximately)
INSERT INTO `schedule` (`Schedule_ID`, `Subject_Code`, `Time_Start`, `Room_No`, `Instructor_ID`) VALUES
	('SCH-1001', 'IM1', '08:00:00', 'IITRM7', 'INS-001');

-- Dumping structure for table classverify_db.student
CREATE TABLE IF NOT EXISTS `student` (
  `Student_ID` varchar(20) NOT NULL,
  `Barcode` varchar(50) NOT NULL,
  `Student_Name` varchar(100) NOT NULL,
  `Section` varchar(20) DEFAULT NULL,
  `Photo_URL` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Student_ID`),
  UNIQUE KEY `Barcode` (`Barcode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table classverify_db.student: ~6 rows (approximately)
INSERT INTO `student` (`Student_ID`, `Barcode`, `Student_Name`, `Section`, `Photo_URL`) VALUES
	('202410111', 'BARCODE-001234567', 'Jane R. Parone', 'BSIT-3A', 'uploads/checkin_190469adfedc6b74.jpg'),
	('202410123', 'BARCODE-001234568', 'Jr C. John', 'BSIT-3A', NULL),
	('202410182', 'BARCODE-012345678', 'Ma. Jasmine P. Reyes', 'BSIT-3A', NULL),
	('202410405', 'BARCODE-001234555', 'Kim', 'BSIT-3A', 'uploads/checkin_3e3fa6188d36952f.jpg'),
	('202410440', 'BARCODE-987654321', 'Jimrex Bengoa. Lorenzana', 'BSIT-3A', NULL),
	('202410491', 'BARCODE-123456789', 'Ma. Janine P. Reyes', 'BSIT-3A', 'uploads/checkin_b060aa8fa939a63a.jpg');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;

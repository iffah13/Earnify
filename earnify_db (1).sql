-- phpMyAdmin SQL Dump
-- version 5.1.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Nov 27, 2026 at 03:05 PM
-- Server version: 10.4.24-MariaDB
-- PHP Version: 8.1.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `earnify_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `adminID` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`adminID`, `username`, `password`) VALUES
(1, 'admin', '123');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `jobID` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `department` varchar(100) NOT NULL,
  `salary` varchar(100) DEFAULT NULL,
  `postedDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(50) DEFAULT 'OPEN',
  `recruiterID` int(11) NOT NULL,
  `latitude` double DEFAULT NULL,
  `longitude` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `jobs`
--

INSERT INTO `jobs` (`jobID`, `title`, `description`, `location`, `department`, `salary`, `postedDate`, `status`, `recruiterID`, `latitude`, `longitude`) VALUES
(2, 'PAKAR IT', 'membangunkan aplikasi website', 'TTDI', 'Jabatan IT', '2000-4000', '2026-06-07 16:00:00', 'OPEN', 2, NULL, NULL),
(4, 'BACKEND WEB', 'Melaksanakan tugas backend\r\n', 'SELANGOR', 'Jabatan IT', '8000', '2026-06-09 16:00:00', 'Open', 2, NULL, NULL),
(5, 'SOFTWARE  DEVELOPER', 'Provide technical support, maintain company system, troubleshoot hardware and software issue', 'CIMB Group', 'Information Technology', 'RM 3,000 - RM 4,500', '2026-06-09 16:00:00', 'OPEN', 2, NULL, NULL),
(6, 'UI DESIGN', 'menguruskan bahagian ui design', 'Maybank Tower', 'Jabatan Teknologi', '8000', '2026-06-10 16:00:00', 'Closed', 2, NULL, NULL),
(7, 'Operator', 'cuti sabtu ahad', 'adabi', 'department powerrcate', '2000', '2026-06-16 16:00:00', 'Open', 2, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `job_applications`
--

CREATE TABLE `job_applications` (
  `applicationID` int(11) NOT NULL,
  `jobID` int(11) NOT NULL,
  `studentID` int(11) NOT NULL,
  `applyDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(50) DEFAULT 'PENDING'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `job_applications`
--

INSERT INTO `job_applications` (`applicationID`, `jobID`, `studentID`, `applyDate`, `status`) VALUES
(32, 4, 1, '2026-06-10 13:59:40', 'ACCEPTED'),
(34, 2, 1, '2026-06-10 13:59:52', 'REJECTED'),
(35, 2, 1, '2026-06-13 16:01:47', 'PENDING'),
(36, 2, 1, '2026-06-13 16:02:01', 'ACCEPTED'),
(37, 2, 1, '2026-06-14 18:27:41', 'PENDING'),
(39, 7, 3, '2026-06-16 18:21:21', 'REJECTED'),
(40, 4, 1, '2026-11-27 13:35:02', 'PENDING');

-- --------------------------------------------------------

--
-- Table structure for table `recruiter`
--

CREATE TABLE `recruiter` (
  `userID` int(11) NOT NULL,
  `companyName` varchar(255) NOT NULL,
  `companyEmail` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `recruiter`
--

INSERT INTO `recruiter` (`userID`, `companyName`, `companyEmail`) VALUES
(2, 'WangiSdnBhd', 'Wangi@syarikat.com');

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `reportID` int(11) NOT NULL,
  `reportDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `reportType` varchar(50) NOT NULL,
  `description` text NOT NULL,
  `solutionStatus` varchar(50) DEFAULT 'Pending',
  `studentID` int(11) NOT NULL,
  `adminComment` text DEFAULT NULL,
  `adminID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `reports`
--

INSERT INTO `reports` (`reportID`, `reportDate`, `reportType`, `description`, `solutionStatus`, `studentID`, `adminComment`, `adminID`) VALUES
(4, '2026-06-08 07:48:54', 'Lain-lain', 'system tak berfungsi dengan baik', 'RESOLVED', 2, '', 4),
(9, '2026-06-14 12:22:08', 'Bug', 'help', 'RESOLVED', 1, '', 4),
(13, '2026-06-15 03:34:24', 'Bug', 'sistem selalu sangat bug', 'PENDING', 1, NULL, NULL),
(14, '2026-06-16 14:58:04', 'Resume', 'document selalu crash', 'PENDING', 1, NULL, NULL),
(15, '2026-06-16 14:59:26', 'Suggestion', 'please adakan warna darkmode', 'IN PROGRESS', 2, NULL, 4),
(17, '2026-06-16 18:21:49', 'Resume', 'document crash\r\n', 'RESOLVED', 3, NULL, 4);

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `userID` int(11) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `skills` text DEFAULT NULL,
  `resume` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`userID`, `phone`, `address`, `skills`, `resume`) VALUES
(1, '01234567990', 'Rawang', 'Programming', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `userID` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`userID`, `name`, `email`, `password`, `role`) VALUES
(1, 'AININ SOFIYA BINTI A RASHID', 'ainin@gmail.com', 'stud123', 'Student'),
(2, 'NURUL AFIQAH IFFAH BINTI ISMAIL', 'iffah@gmail.com', 'rec123', 'Recruiter'),
(3, 'NUR AMEERA BALQIS', 'ameera@gmail.com', 'ameera123', 'Student'),
(4, 'System Admin', 'admin@mail.com', '123', 'Admin');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`adminID`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`jobID`),
  ADD KEY `recruiterID` (`recruiterID`);

--
-- Indexes for table `job_applications`
--
ALTER TABLE `job_applications`
  ADD PRIMARY KEY (`applicationID`),
  ADD KEY `jobID` (`jobID`),
  ADD KEY `studentID` (`studentID`);

--
-- Indexes for table `recruiter`
--
ALTER TABLE `recruiter`
  ADD PRIMARY KEY (`userID`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`reportID`),
  ADD KEY `studentID` (`studentID`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`userID`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`userID`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `adminID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `jobID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `job_applications`
--
ALTER TABLE `job_applications`
  MODIFY `applicationID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `reportID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `userID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `jobs`
--
ALTER TABLE `jobs`
  ADD CONSTRAINT `jobs_ibfk_1` FOREIGN KEY (`recruiterID`) REFERENCES `users` (`userID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `job_applications`
--
ALTER TABLE `job_applications`
  ADD CONSTRAINT `job_applications_ibfk_1` FOREIGN KEY (`jobID`) REFERENCES `jobs` (`jobID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `job_applications_ibfk_2` FOREIGN KEY (`studentID`) REFERENCES `users` (`userID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recruiter`
--
ALTER TABLE `recruiter`
  ADD CONSTRAINT `recruiter_ibfk_1` FOREIGN KEY (`userID`) REFERENCES `users` (`userID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `reports`
--
ALTER TABLE `reports`
  ADD CONSTRAINT `reports_ibfk_1` FOREIGN KEY (`studentID`) REFERENCES `users` (`userID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `student`
--
ALTER TABLE `student`
  ADD CONSTRAINT `student_ibfk_1` FOREIGN KEY (`userID`) REFERENCES `users` (`userID`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

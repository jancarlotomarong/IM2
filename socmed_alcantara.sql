-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 18, 2026 at 07:45 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `socmed_alcantara`
--

-- --------------------------------------------------------

--
-- Table structure for table `account`
--

CREATE TABLE `account` (
  `aid` int(11) NOT NULL,
  `email` varchar(128) NOT NULL,
  `firstname` varchar(128) NOT NULL,
  `lastname` varchar(128) NOT NULL,
  `password` varchar(512) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `account`
--

INSERT INTO `account` (`aid`, `email`, `firstname`, `lastname`, `password`) VALUES
(1, 'account@web.com', 'Jan Carlo', 'Alcantara', '123456789'),
(2, 'alcantara@gmail.com', 'Jan Carlo', 'Alcantara', '123456789'),
(3, 'alcantara@gmail.com', 'Jan Carlo', 'Alcantara', '123456789'),
(4, 'alcantara@gmail.com', 'Alcantara', 'Alcantara', '123456789'),
(5, 'alcantara@gmail.com', 'Jan Carlo', 'Alcantara', '123456'),
(16, 'alcantara@gmail.com', 'Jan Carlo', 'Alcantara', '123456'),
(17, 'alcantara@gmail.com', 'Jan Carlo', 'Alcantara', '123456'),
(18, 'alcantara@gmail.com', 'Jan Carlo', 'Alcantara', '123456'),
(19, 'alcantara@gmail.com', 'Jan Carlo', 'Alcantara', '123456'),
(20, 'alcantara@gmail.com', 'Jan Carlo', 'Alcantara', '123456'),
(21, 'alcantara@gmail.com', 'Jan Carlo', 'Alcantara', '123456'),
(22, 'alcantara@gmail.com', 'Jan Carlo', 'Alcantara', '123456'),
(23, 'alcantara@gmail.com', 'Jan Carlo', 'Alcantara', '123456'),
(24, 'alcantara@gmail.com', 'Jan Carlo', 'Alcantara', '123456'),
(25, 'alcantara@gmail.com', 'Jan Carlo', 'Alcantara', '123456'),
(26, 'aa@aa', 'aa', 'bb', '123123'),
(27, 'alcantara@gmail.com', 'Jan Carlo', 'Alcantara', '123456'),
(28, 'alcantara@gmail.com', 'Jan Carlo', 'Alcantara', '123456'),
(29, 'alcantara@gmail.com', 'Jan Carlo', 'Alcantara', '123456'),
(30, 'alcantara@gmail.com', 'Jan Carlo', 'Alcantara', '123456'),
(31, 'alcantara@gmail.com', 'Jan Carlo', 'Alcantara', '123456'),
(32, 'alcantara@gmail.com', 'Jan Carlo', 'Alcantara', '123456'),
(33, 'alcantara@gmail.com', 'Jan Carlo', 'Alcantara', '123456'),
(34, 'carl@carl', 'carl', 'carl', '32145'),
(37, 'carl@carl', 'Jan Carlo', 'Alcantara', '13245'),
(38, '', '', '', ''),
(39, '', '', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `post`
--

CREATE TABLE `post` (
  `pid` int(11) NOT NULL,
  `aid` int(11) NOT NULL,
  `content` text NOT NULL,
  `post_date` date NOT NULL,
  `post_time` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `post`
--

INSERT INTO `post` (`pid`, `aid`, `content`, `post_date`, `post_time`) VALUES
(1, 1, 'Hello!', '2025-12-01', '14:10:10'),
(2, 37, 'Hi!', '2026-03-04', '14:26:20'),
(3, 37, 'Hello!', '2026-03-04', '14:29:21'),
(39, 37, 'cute paran', '2026-03-17', '16:35:14'),
(45, 37, 'Cute philip\r\nCute Mark\r\nCute Vinmark\r\nCute vaughn', '2026-03-18', '14:10:38');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `account`
--
ALTER TABLE `account`
  ADD PRIMARY KEY (`aid`);

--
-- Indexes for table `post`
--
ALTER TABLE `post`
  ADD PRIMARY KEY (`pid`),
  ADD KEY `aid` (`aid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `account`
--
ALTER TABLE `account`
  MODIFY `aid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `post`
--
ALTER TABLE `post`
  MODIFY `pid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `post`
--
ALTER TABLE `post`
  ADD CONSTRAINT `post_ibfk_1` FOREIGN KEY (`aid`) REFERENCES `account` (`aid`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

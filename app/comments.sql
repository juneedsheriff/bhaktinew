-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 28, 2026 at 07:21 AM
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
-- Database: `bhakti`
--

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `index_id` int(11) NOT NULL,
  `temple_id` int(11) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `type` enum('india','abroad','iconic','icon-cate') DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `is_approved` tinyint(4) NOT NULL,
  `log_date` varchar(70) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `comments`
--

INSERT INTO `comments` (`index_id`, `temple_id`, `name`, `type`, `comment`, `is_approved`, `log_date`) VALUES
(1, 37, 'radh', 'india', 'hghgh', 1, '26-02-2025 18:24 PM'),
(2, 3, 'radh', 'iconic', 'fhgdghj', 1, '26-02-2025 21:36 PM'),
(3, 13, 'dsf', 'icon-cate', 'sdfsdfd', 1, '28-02-2025 16:40 PM'),
(4, 13, 'Test', 'icon-cate', 'test', 1, '28-02-2025 16:48 PM'),
(5, 13, 'Test12', 'icon-cate', 'test112', 1, '28-02-2025 16:48 PM'),
(6, 3, 'swaetha', 'iconic', 'fhgdghj', 1, '26-02-2025 21:36 PM'),
(7, 7, 'ram', 'india', 'jai ram', 0, '19-02-2026 15:37 PM'),
(8, 7, 'admin', 'india', '11111', 0, '20-02-2026 14:45 PM'),
(9, 7, 'abc', 'india', 'test', 0, '22-02-2026 20:09 PM'),
(10, 7, 'Suit Room Single A/c', 'india', 'hello', 1, '26-02-2026 16:24 PM');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`index_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `index_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

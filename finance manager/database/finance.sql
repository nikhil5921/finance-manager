-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 11, 2025 at 06:07 AM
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
-- Database: `finance`
--

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `type` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `user_id`, `name`, `type`) VALUES
(4, 1, 'Shopping', 'expense'),
(5, 1, 'Entertainment', 'expense'),
(6, 1, 'Health', 'expense'),
(7, 1, 'Utilities', 'expense'),
(8, 1, 'Others', 'expense'),
(9, 1, 'Salary', 'income'),
(10, 1, 'Business', 'income'),
(11, 1, 'Investment', 'income'),
(16, 1, 'Transport', 'expense'),
(18, 1, 'Rent', 'expense'),
(19, 1, 'food', 'expense'),
(20, 3, 'Food', 'expense'),
(21, 3, 'Transport', 'expense'),
(22, 3, 'Rent', 'expense'),
(23, 3, 'Shopping', 'expense'),
(24, 3, 'Entertainment', 'expense'),
(25, 3, 'Health', 'expense'),
(26, 3, 'Utilities', 'expense'),
(27, 3, 'Others', 'expense'),
(28, 3, 'Salary', 'income'),
(29, 3, 'Business', 'income'),
(30, 3, 'Investment', 'income');

-- --------------------------------------------------------

--
-- Table structure for table `transaction`
--

CREATE TABLE `transaction` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `amount` float NOT NULL,
  `type` varchar(10) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `description` varchar(200) DEFAULT NULL,
  `date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transaction`
--

INSERT INTO `transaction` (`id`, `user_id`, `amount`, `type`, `category`, `description`, `date`) VALUES
(1, 1, 1200.5, 'income', 'Salary', 'Demo Salary transaction', '2025-09-01'),
(2, 1, 300.75, 'expense', 'Food', 'Demo Food transaction', '2025-09-02'),
(3, 1, 950, 'income', 'Business', 'Demo Business transaction', '2025-09-03'),
(4, 1, 150.25, 'expense', 'Transport', 'Demo Transport transaction', '2025-09-04'),
(5, 1, 700, 'income', 'Investment', 'Demo Investment transaction', '2025-09-05'),
(6, 1, 200, 'expense', 'Shopping', 'Demo Shopping transaction', '2025-09-06'),
(7, 1, 1100, 'income', 'Salary', 'Demo Salary transaction', '2025-09-07'),
(8, 1, 250.5, 'expense', 'Entertainment', 'Demo Entertainment transaction', '2025-09-08'),
(9, 1, 500, 'income', 'Business', 'Demo Business transaction', '2025-09-09'),
(10, 1, 180.75, 'expense', 'Health', 'Demo Health transaction', '2025-09-10'),
(11, 1, 1250, 'income', 'Salary', 'Demo Salary transaction', '2025-09-11'),
(12, 1, 300, 'expense', 'Rent', 'Demo Rent transaction', '2025-09-12'),
(13, 1, 800, 'income', 'Investment', 'Demo Investment transaction', '2025-09-13'),
(14, 1, 220, 'expense', 'Utilities', 'Demo Utilities transaction', '2025-09-14'),
(15, 1, 950, 'income', 'Business', 'Demo Business transaction', '2025-09-15'),
(16, 1, 160.5, 'expense', 'Food', 'Demo Food transaction', '2025-09-16'),
(17, 1, 1200, 'income', 'Salary', 'Demo Salary transaction', '2025-09-17'),
(18, 1, 210, 'expense', 'Shopping', 'Demo Shopping transaction', '2025-09-18'),
(19, 1, 700.5, 'income', 'Investment', 'Demo Investment transaction', '2025-09-19'),
(20, 1, 190, 'expense', 'Transport', 'Demo Transport transaction', '2025-09-20'),
(21, 1, 1000, 'income', 'Business', 'Demo Business transaction', '2025-09-21'),
(22, 1, 300, 'expense', 'Entertainment', 'Demo Entertainment transaction', '2025-09-22'),
(23, 1, 1150, 'income', 'Salary', 'Demo Salary transaction', '2025-09-23'),
(24, 1, 220, 'expense', 'Health', 'Demo Health transaction', '2025-09-24'),
(25, 1, 800, 'income', 'Investment', 'Demo Investment transaction', '2025-09-25'),
(26, 1, 250, 'expense', 'Food', 'Demo Food transaction', '2025-09-26'),
(27, 1, 900, 'income', 'Business', 'Demo Business transaction', '2025-09-27'),
(28, 1, 200, 'expense', 'Rent', 'Demo Rent transaction', '2025-09-28'),
(29, 1, 1300, 'income', 'Salary', 'Demo Salary transaction', '2025-09-29'),
(30, 1, 150, 'expense', 'Transport', 'Demo Transport transaction', '2025-09-30'),
(31, 1, 750, 'income', 'Investment', 'Demo Investment transaction', '2025-08-25'),
(32, 1, 180, 'expense', 'Utilities', 'Demo Utilities transaction', '2025-08-26'),
(33, 1, 950, 'income', 'Business', 'Demo Business transaction', '2025-08-27'),
(34, 1, 210, 'expense', 'Shopping', 'Demo Shopping transaction', '2025-08-28'),
(35, 1, 1200, 'income', 'Salary', 'Demo Salary transaction', '2025-08-29'),
(36, 1, 250, 'expense', 'Entertainment', 'Demo Entertainment transaction', '2025-08-30'),
(37, 1, 800, 'income', 'Investment', 'Demo Investment transaction', '2025-08-31'),
(38, 1, 190, 'expense', 'Health', 'Demo Health transaction', '2025-09-01'),
(39, 1, 1100, 'income', 'Business', 'Demo Business transaction', '2025-09-02'),
(40, 1, 200, 'expense', 'Food', 'Demo Food transaction', '2025-09-03'),
(41, 1, 1250, 'income', 'Salary', 'Demo Salary transaction', '2025-09-04'),
(42, 1, 220, 'expense', 'Rent', 'Demo Rent transaction', '2025-09-05'),
(43, 1, 900, 'income', 'Investment', 'Demo Investment transaction', '2025-09-06'),
(44, 1, 180, 'expense', 'Transport', 'Demo Transport transaction', '2025-09-07'),
(45, 1, 1000, 'income', 'Business', 'Demo Business transaction', '2025-09-08'),
(46, 1, 230, 'expense', 'Shopping', 'Demo Shopping transaction', '2025-09-09'),
(47, 1, 1150, 'income', 'Salary', 'Demo Salary transaction', '2025-09-10'),
(48, 1, 200, 'expense', 'Utilities', 'Demo Utilities transaction', '2025-09-11'),
(49, 1, 800, 'income', 'Investment', 'Demo Investment transaction', '2025-09-12'),
(50, 1, 150, 'expense', 'Entertainment', 'Demo Entertainment transaction', '2025-09-13'),
(51, 1, 453, 'expense', 'Food', '', '2025-09-11'),
(52, 1, 200, 'expense', 'food', 'dinner', '2025-09-03'),
(53, 1, 120, 'expense', 'Transport', 'bus travel', '2025-09-06'),
(54, 1, 3000, 'income', 'Salary', 'from compony', '2025-09-05');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `username` varchar(80) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `username`, `password`) VALUES
(1, 'nikhil', 'scrypt:32768:8:1$BJnlfcQeq3pdMZjx$e07c521226fb19e690db455f13c77114512c1a9ad70f99e2471b767d8075c171bd3e1ba3573a5dbb9d9c851301815a5d10bc3924608a1248d029b15cd4fd456b'),
(3, 'nik', 'scrypt:32768:8:1$brNs0q1D2Sg0I35x$bfc5a2b9bc00fcb20af7563a64edf7344b4ec4c74d5c87890552984d26f71a56cae1652c1248ae1fd045702e1823f7917e5aaac7e25c6c279ff95d6ca6fc7e9b');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`,`name`);

--
-- Indexes for table `transaction`
--
ALTER TABLE `transaction`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `transaction`
--
ALTER TABLE `transaction`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `category`
--
ALTER TABLE `category`
  ADD CONSTRAINT `category_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transaction`
--
ALTER TABLE `transaction`
  ADD CONSTRAINT `transaction_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

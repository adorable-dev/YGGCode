-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 02, 2026 at 02:24 AM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ygg`
--

-- --------------------------------------------------------

--
-- Table structure for table `actions_staff`
--

CREATE TABLE `actions_staff` (
  `id` int(11) NOT NULL,
  `action_details` varchar(255) DEFAULT NULL,
  `type` smallint(11) DEFAULT NULL,
  `target_id` int(11) DEFAULT NULL,
  `user` int(11) DEFAULT NULL,
  `previous_state` int(11) DEFAULT NULL,
  `to_state` int(11) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `note` text DEFAULT NULL,
  `date` int(11) DEFAULT NULL,
  `comments_count` int(11) DEFAULT 0,
  `is_open` smallint(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `actions_staff`
--

INSERT INTO `actions_staff` (`id`, `action_details`, `type`, `target_id`, `user`, `previous_state`, `to_state`, `details`, `note`, `date`, `comments_count`, `is_open`) VALUES
(1, NULL, 1, 1, 3, NULL, 2, NULL, 'fff', 1767312139, 0, 0),
(2, NULL, 1, 1, 3, 2, 3, NULL, 'nul', 1767312658, 0, 0),
(3, NULL, 1, 1, 3, 3, 2, NULL, 'bloqué', 1767313578, 0, 0),
(4, 'add_sanction', 2, 4, 3, NULL, NULL, NULL, 'il fou la merde', 1767316042, 0, 0),
(5, 'add_sanction', 2, 4, 3, NULL, NULL, NULL, 'Aretter pas de foutre la merde', 1767316113, 0, 0),
(6, NULL, 1, 1, 3, 2, 3, NULL, 'doublon ', 1767316814, 0, 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `actions_staff`
--
ALTER TABLE `actions_staff`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_index` (`user`),
  ADD KEY `target_id_index` (`target_id`),
  ADD KEY `date_index` (`date`),
  ADD KEY `type_index` (`type`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `actions_staff`
--
ALTER TABLE `actions_staff`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

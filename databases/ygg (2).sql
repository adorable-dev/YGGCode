-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 04, 2026 at 11:53 PM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 8.2.12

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
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `rank` smallint(6) NOT NULL DEFAULT 0,
  `nickname` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `pass` text NOT NULL,
  `salt` text DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `age` varchar(11) NOT NULL,
  `gender` smallint(6) NOT NULL,
  `country` varchar(255) NOT NULL,
  `profile_desc` text NOT NULL,
  `join_date` int(11) DEFAULT NULL,
  `last_activity_date` int(11) NOT NULL DEFAULT 0,
  `last_comment_date` int(11) DEFAULT 0,
  `passkey` varchar(255) DEFAULT NULL,
  `reset_token` varchar(40) NOT NULL,
  `notified` int(11) NOT NULL DEFAULT 0,
  `ban` smallint(6) NOT NULL DEFAULT 0,
  `ban_reason` text NOT NULL,
  `allow_porn` smallint(6) NOT NULL DEFAULT 0,
  `view_disabled_announce` smallint(6) DEFAULT 0,
  `torrent_pass` varchar(32) NOT NULL,
  `torrent_pass_version` int(11) NOT NULL DEFAULT 0,
  `can_leech` tinyint(4) NOT NULL DEFAULT 1,
  `downloaded` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `uploaded` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `download_multiplier` float NOT NULL DEFAULT 1,
  `upload_multiplier` float NOT NULL DEFAULT 1,
  `end_freeleech` int(11) NOT NULL DEFAULT 0,
  `favourites` text DEFAULT NULL,
  `last_comment_timestamp` int(11) DEFAULT 0,
  `downloads` text DEFAULT NULL,
  `is_valid` smallint(6) DEFAULT 0,
  `token_validation` varchar(255) DEFAULT NULL,
  `notifications` int(11) DEFAULT 0,
  `validations` text DEFAULT NULL,
  `flagged` int(11) DEFAULT 0,
  `sanctions` text DEFAULT NULL,
  `forum_id` int(11) DEFAULT 0,
  `settings` text DEFAULT NULL,
  `ignored` text DEFAULT NULL,
  `count_pm` int(11) DEFAULT 0,
  `unread_pm` int(11) DEFAULT 0,
  `status_auto_messages` text DEFAULT NULL,
  `unread_auto_pm` int(11) NOT NULL DEFAULT 0,
  `tokens` int(11) NOT NULL DEFAULT 0,
  `is_donator` smallint(6) DEFAULT 0,
  `tracker_id` smallint(6) DEFAULT -1,
  `adult_content_banned` tinyint(1) NOT NULL DEFAULT 0,
  `premium_until` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `rank`, `nickname`, `email`, `pass`, `salt`, `avatar`, `age`, `gender`, `country`, `profile_desc`, `join_date`, `last_activity_date`, `last_comment_date`, `passkey`, `reset_token`, `notified`, `ban`, `ban_reason`, `allow_porn`, `view_disabled_announce`, `torrent_pass`, `torrent_pass_version`, `can_leech`, `downloaded`, `uploaded`, `download_multiplier`, `upload_multiplier`, `end_freeleech`, `favourites`, `last_comment_timestamp`, `downloads`, `is_valid`, `token_validation`, `notifications`, `validations`, `flagged`, `sanctions`, `forum_id`, `settings`, `ignored`, `count_pm`, `unread_pm`, `status_auto_messages`, `unread_auto_pm`, `tokens`, `is_donator`, `tracker_id`, `adult_content_banned`, `premium_until`) VALUES
(3, 1, 'Kono_yaro', 'kanekissou@gmail.com', '81f20cd1d90dcd59c42b2b896d80a0c5aca16193a8be2e51c0c81ec46657fd283bc95d68f0ae25e9acacf41fffb53b21c51209c536fa336a843ac999c4e3abe4', '20abd8f949a37d88dd71df953134185ee873d38ded452247e30a213bc9210f05cab86aca87b39aabab29ef65a7e97820222e6979db149828f31923c984420d07', NULL, '', 0, '', '', 1561901466, 1767342706, 0, NULL, '', 0, 0, '', 0, 0, 'Ji3tnk7907sXRVNJCJhekVeVKjprWmC0', 0, 1, 553802751286, 18355226853699, 0, 1, 1770211401, '[\"686388\",\"1267713\"]', 1767342195, '{\"torrent_1089371\":1742095023,\"torrent_653104\":1742096853,\"torrent_802363\":1742097419,\"torrent_78352\":1742098367,\"torrent_907140\":1742098854,\"torrent_52522\":1742098887,\"torrent_367732\":1742099077,\"torrent_1\":1766278193}', 1, NULL, 0, '{\"torrent_1128483\":\"2\"}', 0, NULL, 337752, '{\"pm\":{\"enable\":true,\"condition_sender_age\":\"2weeks\"},\"enable_at_content\":false,\"anonymous_upload\":false,\"disable_history\":false,\"restrict_comments\":false}', NULL, 1, 0, '{\"message_16\":1695928498}', 1, 1, 1, 1, 0, -1),
(4, 2, 'Adminaro', 'valhalla21@protonmail.commmm', '6b8bb9d321a5397c95b3f0a319aa03e5', '', NULL, '', 0, '', '', 1765635451, 0, 0, NULL, '', 0, 0, '', 0, 0, 'edWcrHESefsfF55CqamM4S6DixB5mwf8', 0, 1, 1073741274, 10737412740, 1, 1, 0, NULL, 0, NULL, 0, 'f486246ea41e0a59393287cbc498d954', 5, NULL, 0, '{\"sanction_3\":\"oo\",\"sanction_4\":\"oo\",\"sanction_5\":\"oo\"}', 0, '{\"pm\":{\"enable\":true,\"condition_sender_age\":\"2weeks\"},\"enable_at_content\":false}', NULL, 0, 0, NULL, 0, 0, 0, -1, 0, -1);

-- --------------------------------------------------------

--
-- Table structure for table `xbt_files`
--

CREATE TABLE `xbt_files` (
  `fid` int(11) NOT NULL,
  `info_hash` binary(20) NOT NULL,
  `leechers` int(11) NOT NULL DEFAULT 0,
  `seeders` int(11) NOT NULL DEFAULT 0,
  `completed` int(11) NOT NULL DEFAULT 0,
  `flags` int(11) NOT NULL DEFAULT 0,
  `mtime` int(11) NOT NULL,
  `ctime` int(11) NOT NULL,
  `download_multiplier` float NOT NULL DEFAULT 1,
  `upload_multiplier` float NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nickname` (`nickname`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `rank` (`rank`),
  ADD KEY `stats_index` (`uploaded`,`downloaded`),
  ADD KEY `token_validation` (`token_validation`),
  ADD KEY `reset_token` (`reset_token`);

--
-- Indexes for table `xbt_files`
--
ALTER TABLE `xbt_files`
  ADD PRIMARY KEY (`fid`),
  ADD UNIQUE KEY `info_hash` (`info_hash`),
  ADD KEY `info_hash_2` (`info_hash`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `xbt_files`
--
ALTER TABLE `xbt_files`
  MODIFY `fid` int(11) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

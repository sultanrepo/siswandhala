-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 30, 2026 at 08:21 AM
-- Server version: 10.11.20-MariaDB
-- PHP Version: 8.6.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `phatak2`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `fails` int(11) DEFAULT 0,
  `locked_until` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `password`, `fails`, `locked_until`) VALUES
(1, 'sultan@phatak.com', '$2y$12$.UH2bUMSxi0XE1fDz2MTxe2SLd4/NBUpiGNIraP95.E8p8aGqcI42', 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `directions`
--

CREATE TABLE `directions` (
  `train_no` varchar(10) NOT NULL,
  `dir` char(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `directions`
--

INSERT INTO `directions` (`train_no`, `dir`) VALUES
('15078', 'W'),
('15565', 'E'),
('55038', 'NONE'),
('55111', 'E');

-- --------------------------------------------------------

--
-- Table structure for table `gate_log`
--

CREATE TABLE `gate_log` (
  `id` int(11) NOT NULL,
  `at` datetime DEFAULT NULL,
  `state` varchar(8) DEFAULT NULL,
  `source` varchar(30) DEFAULT NULL,
  `trains` varchar(500) DEFAULT NULL,
  `train_count` int(11) DEFAULT NULL,
  `data_age_sec` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `gate_log`
--

INSERT INTO `gate_log` (`id`, `at`, `state`, `source`, `trains`, `train_count`, `data_age_sec`) VALUES
(1, '2026-12-28 22:15:08', 'open', 'train timings', '', 0, 47),
(2, '2026-12-28 22:33:24', 'open', 'people at the gate', '', 0, 523),
(3, '2026-12-28 22:36:08', 'soon', 'train timings', '', 0, 74),
(4, '2026-12-28 22:41:08', 'open', 'people at the gate', '', 0, 374),
(5, '2026-12-28 22:42:08', 'closed', 'train timings', '15133', 1, 434),
(6, '2026-12-28 22:45:13', 'open', 'train timings', '', 0, -4),
(7, '2026-12-29 04:36:48', 'unknown', 'train timings', '', 0, 18218),
(8, '2026-12-29 09:47:56', 'open', 'train timings', '', 0, 2),
(9, '2026-12-29 09:53:28', 'open', 'people at the gate', '', 0, 330),
(10, '2026-12-29 10:02:24', 'open', 'train timings', '', 0, 238),
(11, '2026-12-29 10:16:24', 'soon', 'train timings', '', 0, 474),
(12, '2026-12-29 10:21:00', 'closed', 'train timings', '15280, 15028', 2, 132),
(13, '2026-12-29 10:39:05', 'open', 'train timings', '', 0, 37),
(14, '2026-12-29 10:44:16', 'soon', 'train timings', '', 0, 38),
(15, '2026-12-29 10:49:00', 'closed', 'train timings', '15028, 15708, 15707', 3, 22),
(16, '2026-12-29 11:06:31', 'unsure', 'train timings', '', 0, -2),
(17, '2026-12-29 11:10:42', 'open', 'train timings', '', 0, -1),
(18, '2026-12-29 11:33:02', 'soon', 'train timings', '', 0, 12),
(19, '2026-12-29 11:36:00', 'closed', 'train timings', '14006, 55112', 2, 56),
(20, '2026-12-29 11:37:04', 'soon', 'train timings', '', 0, -1),
(21, '2026-12-29 11:38:00', 'unsure', 'train timings', '', 0, 57),
(22, '2026-12-29 11:39:04', 'closed', 'train timings', '14006, 55112', 2, -1),
(23, '2026-12-29 11:41:05', 'unsure', 'train timings', '', 0, -2),
(24, '2026-12-29 11:45:22', 'closed', 'train timings', '14006, 55112', 2, -2),
(25, '2026-12-29 11:51:06', 'unsure', 'train timings', '', 0, 87),
(26, '2026-12-29 11:54:06', 'closed', 'train timings', '55112, 15651', 2, 19),
(27, '2026-12-29 11:55:47', 'unsure', 'train timings', '', 0, -1),
(28, '2026-12-29 11:58:15', 'closed', 'train timings', '55112, 15651', 2, -2),
(29, '2026-12-29 12:02:27', 'unsure', 'train timings', '', 0, -1),
(30, '2026-12-29 12:06:27', 'closed', 'train timings', '55112', 1, -1),
(31, '2026-12-29 12:07:06', 'unsure', 'train timings', '', 0, 39),
(32, '2026-12-29 12:15:06', 'closed', 'train timings', '55112, 55056, 15651', 3, 39),
(33, '2026-12-29 12:23:06', 'unsure', 'train timings', '', 0, 38),
(34, '2026-12-29 12:24:30', 'closed', 'train timings', '55056, 15651', 2, -1),
(35, '2026-12-29 12:30:24', 'unsure', 'train timings', '', 0, 86),
(36, '2026-12-29 12:39:36', 'closed', 'train timings', '15651, 55056', 2, -1),
(37, '2026-12-29 12:41:36', 'unsure', 'train timings', '', 0, -1),
(38, '2026-12-29 12:43:48', 'soon', 'train position', '', 0, -1),
(39, '2026-12-29 12:45:48', 'closed', 'train position', '15651', 1, -1),
(40, '2026-12-29 12:50:23', 'open', 'train timings', '', 0, -1),
(41, '2026-12-29 13:00:26', 'soon', 'train timings', '', 0, -1),
(42, '2026-12-29 13:02:26', 'open', 'train timings', '', 0, -1),
(43, '2026-12-29 13:04:27', 'soon', 'train timings', '', 0, -2),
(44, '2026-12-29 13:05:05', 'closed', 'train timings', '15027', 1, 39),
(45, '2026-12-29 13:21:12', 'unsure', 'train timings', '', 0, -1),
(46, '2026-12-29 13:23:13', 'closed', 'train timings', '15048', 1, -1),
(47, '2026-12-29 13:25:05', 'open', 'train timings', '', 0, 114),
(48, '2026-12-29 13:39:04', 'soon', 'train timings', '', 0, 98),
(49, '2026-12-29 13:39:28', 'open', 'train timings', '', 0, -1),
(50, '2026-12-29 13:40:04', 'soon', 'train timings', '', 0, 39),
(51, '2026-12-29 13:41:27', 'closed', 'train timings', '12565', 1, -2),
(52, '2026-12-29 13:45:30', 'soon', 'train position', '', 0, -2),
(53, '2026-12-29 13:49:28', 'closed', 'train timings', '12565', 1, -1),
(54, '2026-12-29 13:54:06', 'closed', 'train position', '12565', 1, 38),
(55, '2026-12-29 13:55:27', 'open', 'train timings', '', 0, 2),
(56, '2026-12-29 14:17:24', 'soon', 'train timings', '', 0, 196),
(57, '2026-12-29 14:22:24', 'closed', 'train timings', '02569', 1, 496),
(58, '2026-12-29 14:30:24', 'open', 'train timings', '', 0, 976),
(59, '2026-12-29 14:51:24', 'soon', 'train timings', '', 0, 2236),
(60, '2026-12-29 14:56:24', 'unsure', 'train timings', '', 0, 2536),
(61, '2026-12-29 15:04:07', 'open', 'train timings', '', 0, 2999),
(62, '2026-12-29 15:08:24', 'soon', 'train timings', '', 0, 3256),
(63, '2026-12-29 15:13:24', 'closed', 'train timings', '13019', 1, 3556),
(64, '2026-12-29 15:21:24', 'open', 'train timings', '', 0, 4036),
(65, '2026-12-29 17:58:14', 'unknown', 'train timings', '', 0, 13446),
(66, '2026-12-29 17:59:12', 'open', 'train timings', '', 0, 2),
(67, '2026-12-29 18:04:04', 'soon', 'train timings', '', 0, 37),
(68, '2026-12-29 18:10:24', 'closed', 'train timings', '55055', 1, 118),
(69, '2026-12-29 18:10:26', 'soon', 'train timings', '', 0, -1),
(70, '2026-12-29 18:12:02', 'closed', 'train position', '55055', 1, 95),
(71, '2026-12-29 18:12:26', 'soon', 'train timings', '', 0, -2),
(72, '2026-12-29 18:14:27', 'closed', 'train position', '55055', 1, 118),
(73, '2026-12-29 18:14:27', 'closed', 'train timings', '55055', 1, 2),
(74, '2026-12-29 18:16:31', 'closed', 'train position', '55055, 22583', 2, -2),
(75, '2026-12-29 18:18:27', 'closed', 'train timings', '55055, 22583', 2, -1),
(76, '2026-12-29 18:20:26', 'soon', 'train timings', '', 0, -1),
(77, '2026-12-29 18:21:00', 'closed', 'train timings', '22583', 1, 35),
(78, '2026-12-29 18:30:26', 'open', 'train timings', '', 0, -2),
(79, '2026-12-29 18:48:24', 'soon', 'train timings', '', 0, 1078),
(80, '2026-12-29 18:53:24', 'closed', 'train timings', '55106', 1, 1378),
(81, '2026-12-29 19:01:24', 'open', 'train timings', '', 0, 1858),
(82, '2026-12-30 08:22:31', 'unknown', 'train timings', '', 0, 49925),
(83, '2026-12-30 08:23:24', 'closed', 'train timings', '75204', 1, 1),
(84, '2026-12-30 08:25:51', 'unsure', 'train timings', '', 0, -2),
(85, '2026-12-30 08:27:51', 'closed', 'train timings', '75204', 1, -2),
(86, '2026-12-30 08:29:51', 'open', 'train timings', '', 0, -2),
(87, '2026-12-30 08:43:25', 'soon', 'train timings', '', 0, 299),
(88, '2026-12-30 08:49:00', 'closed', 'train timings', '55102', 1, 69),
(89, '2026-12-30 08:57:25', 'unsure', 'train timings', '', 0, 298),
(90, '2026-12-30 09:03:27', 'open', 'train timings', '', 0, 660),
(91, '2026-12-30 09:08:25', 'soon', 'train timings', '', 0, 958),
(92, '2026-12-30 09:13:25', 'unsure', 'train timings', '', 0, 1258),
(93, '2026-12-30 09:21:25', 'closed', 'another train close behind', '55105, 14005', 2, 1738),
(94, '2026-12-30 09:22:25', 'closed', 'train timings', '55105, 14005', 2, 1798),
(95, '2026-12-30 09:30:25', 'open', 'train timings', '', 0, 2278),
(96, '2026-12-30 09:53:10', 'soon', 'train timings', '', 0, 3643),
(97, '2026-12-30 09:58:25', 'closed', 'train timings', '15028, 02564', 2, 3958),
(98, '2026-12-30 10:06:25', 'unsure', 'train timings', '', 0, 4438),
(99, '2026-12-30 10:12:25', 'open', 'train timings', '', 0, 4798),
(100, '2026-12-30 10:28:25', 'soon', 'train timings', '', 0, 5758),
(101, '2026-12-30 10:33:25', 'closed', 'train timings', '15708', 1, 6058),
(102, '2026-12-30 10:41:25', 'open', 'train timings', '', 0, 6538),
(103, '2026-12-30 10:47:25', 'soon', 'train timings', '', 0, 6898),
(104, '2026-12-30 10:52:25', 'closed', 'train timings', '18182', 1, 7198),
(105, '2026-12-30 10:53:25', 'unknown', 'train timings', '', 0, 7258);

-- --------------------------------------------------------

--
-- Table structure for table `observations`
--

CREATE TABLE `observations` (
  `id` int(11) NOT NULL,
  `at` datetime DEFAULT NULL,
  `actual` varchar(8) DEFAULT NULL,
  `reason` varchar(20) DEFAULT NULL,
  `predicted` varchar(8) DEFAULT NULL,
  `trains` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `observations`
--

INSERT INTO `observations` (`id`, `at`, `actual`, `reason`, `predicted`, `trains`) VALUES
(1, '2026-12-28 22:33:05', 'open', 'user', 'open', ''),
(2, '2026-12-28 22:33:14', 'open', 'user', 'open', ''),
(3, '2026-12-28 22:33:16', 'closed', 'user', 'open', ''),
(4, '2026-12-28 22:33:17', 'open', 'user', 'open', '');

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `id` int(11) NOT NULL,
  `status` varchar(6) DEFAULT NULL,
  `device` char(64) DEFAULT NULL,
  `ip` char(64) DEFAULT NULL,
  `created_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `reports`
--

INSERT INTO `reports` (`id`, `status`, `device`, `ip`, `created_at`) VALUES
(1, 'open', '97ead217549d38aa846c709a5756db2b461b5b1e5f7089c8c2051a37fc9909d9', 'eff8e7ca506627fe15dda5e0e512fcaad70b6d520f37cc76597fdb4f2d83a1a3', 1798450066),
(2, 'open', '97ead217549d38aa846c709a5756db2b461b5b1e5f7089c8c2051a37fc9909d9', 'eff8e7ca506627fe15dda5e0e512fcaad70b6d520f37cc76597fdb4f2d83a1a3', 1798477404),
(3, 'open', '97ead217549d38aa846c709a5756db2b461b5b1e5f7089c8c2051a37fc9909d9', 'eff8e7ca506627fe15dda5e0e512fcaad70b6d520f37cc76597fdb4f2d83a1a3', 1798518207);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `k` varchar(40) NOT NULL,
  `v` mediumtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`k`, `v`) VALUES
('alt_route', ''),
('api_error', ''),
('api_key', 'rg_ac64586774404b31a4867b6e6b92f8ab'),
('api_on', '0'),
('api_url', 'https://api.railradar.in/v1/stations/SV/live?hours=8&includeIntermediate=true'),
('cache', '[{\"train\":{\"number\":\"55102\",\"name\":\"Mau - Chhapra Kacheri Passenger\",\"type\":\"Passenger\",\"source\":\"MAU\",\"destination\":\"CI\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":18,\"arrival\":\"08:25\",\"departure\":\"08:30\",\"day\":1,\"departureDay\":1,\"distance\":116.6,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"at-station\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T08:47:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T08:52:00+05:30\",\"delayMinutes\":22,\"stalled\":false}},{\"train\":{\"number\":\"55105\",\"name\":\"Chhapra Kacheri - Thawe Passenger\",\"type\":\"Passenger\",\"source\":\"CI\",\"destination\":\"THE\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":24,\"arrival\":\"09:00\",\"departure\":\"09:05\",\"day\":1,\"departureDay\":1,\"distance\":100,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T09:21:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T09:26:00+05:30\",\"delayMinutes\":21,\"stalled\":true}},{\"train\":{\"number\":\"14005\",\"name\":\"Lichchavi Express\",\"type\":\"Mail\\/Express\",\"source\":\"SMI\",\"destination\":\"ANVT\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":43,\"arrival\":\"09:30\",\"departure\":\"09:35\",\"day\":1,\"departureDay\":1,\"distance\":239.4,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T09:30:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T09:35:00+05:30\",\"delayMinutes\":0,\"stalled\":false}},{\"train\":{\"number\":\"15028\",\"name\":\"Maurya Express\",\"type\":\"Mail\\/Express\",\"source\":\"GKP\",\"destination\":\"SBP\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":18,\"arrival\":\"09:45\",\"departure\":\"09:50\",\"day\":1,\"departureDay\":1,\"distance\":118.6,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T09:56:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T10:01:00+05:30\",\"delayMinutes\":11,\"stalled\":false}},{\"train\":{\"number\":\"02564\",\"name\":\"Barauni Special Fare Clone Special\",\"type\":\"Train on Demand\",\"source\":\"NDLS\",\"destination\":\"BJU\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":143,\"arrival\":\"09:08\",\"departure\":\"09:10\",\"day\":2,\"departureDay\":2,\"distance\":904.7,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T10:05:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T10:07:00+05:30\",\"delayMinutes\":57,\"stalled\":true}},{\"train\":{\"number\":\"15708\",\"name\":\"Amrapali Express\",\"type\":\"Mail\\/Express\",\"source\":\"ASR\",\"destination\":\"KIR\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":210,\"arrival\":\"10:25\",\"departure\":\"10:35\",\"day\":2,\"departureDay\":2,\"distance\":1347.6,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T10:26:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T10:36:00+05:30\",\"delayMinutes\":1,\"stalled\":false}},{\"train\":{\"number\":\"18182\",\"name\":\"Thawe - Tatanagar Express\",\"type\":\"Mail\\/Express\",\"source\":\"THE\",\"destination\":\"TATA\",\"runDays\":[\"wed\",\"thu\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":5,\"arrival\":\"10:45\",\"departure\":\"10:55\",\"day\":1,\"departureDay\":1,\"distance\":28.1,\"isHalt\":true,\"platform\":\"2\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T10:45:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T10:55:00+05:30\",\"delayMinutes\":0,\"stalled\":false}},{\"train\":{\"number\":\"14006\",\"name\":\"Lichchavi Express\",\"type\":\"Mail\\/Express\",\"source\":\"ANVT\",\"destination\":\"SMI\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":147,\"arrival\":\"11:03\",\"departure\":\"11:08\",\"day\":2,\"departureDay\":2,\"distance\":956.8,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T10:57:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T11:08:00+05:30\",\"delayMinutes\":-6,\"held\":true,\"stalled\":false}},{\"train\":{\"number\":\"15566\",\"name\":\"Vaishali Express\",\"type\":\"Mail\\/Express\",\"source\":\"NDLS\",\"destination\":\"LLP\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":143,\"arrival\":\"11:25\",\"departure\":\"11:30\",\"day\":2,\"departureDay\":2,\"distance\":904.7,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T11:08:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T11:30:00+05:30\",\"delayMinutes\":-17,\"held\":true,\"stalled\":false}},{\"train\":{\"number\":\"55112\",\"name\":\"Thawe - Mashrakh Passenger\",\"type\":\"Passenger\",\"source\":\"THE\",\"destination\":\"MHC\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":5,\"arrival\":\"11:15\",\"departure\":\"11:20\",\"day\":1,\"departureDay\":1,\"distance\":28.1,\"isHalt\":true,\"platform\":\"2\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T11:15:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T11:20:00+05:30\",\"delayMinutes\":0,\"stalled\":false}},{\"train\":{\"number\":\"15707\",\"name\":\"Amrapali Express\",\"type\":\"Mail\\/Express\",\"source\":\"KIR\",\"destination\":\"ASR\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":85,\"arrival\":\"09:40\",\"departure\":\"09:50\",\"day\":2,\"departureDay\":2,\"distance\":457.6,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T11:44:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T11:54:00+05:30\",\"delayMinutes\":124,\"stalled\":false}},{\"train\":{\"number\":\"55036\",\"name\":\"Gorakhpur Cantt. - Siwan Passenger\",\"type\":\"Passenger\",\"source\":\"GKC\",\"destination\":\"SV\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":27,\"arrival\":\"10:15\",\"departure\":null,\"day\":1,\"departureDay\":1,\"distance\":161.7,\"isHalt\":true,\"platform\":\"4\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T11:52:00+05:30\",\"delayMinutes\":97,\"stalled\":false}},{\"train\":{\"number\":\"55056\",\"name\":\"Gorakhpur - Chhapra Passenger\",\"type\":\"Passenger\",\"source\":\"GKP\",\"destination\":\"CPR\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":18,\"arrival\":\"12:30\",\"departure\":\"12:35\",\"day\":1,\"departureDay\":1,\"distance\":118.6,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T12:30:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T12:35:00+05:30\",\"delayMinutes\":0,\"stalled\":false}},{\"train\":{\"number\":\"55037\",\"name\":\"Siwan - Thawe Passenger\",\"type\":\"Passenger\",\"source\":\"SV\",\"destination\":\"THE\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":1,\"arrival\":null,\"departure\":\"12:35\",\"day\":1,\"departureDay\":1,\"distance\":0,\"isHalt\":true,\"platform\":\"4\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-30\",\"expectedDepartureTime\":\"2026-12-30T12:35:00+05:30\",\"delayMinutes\":0,\"stalled\":false}},{\"train\":{\"number\":\"02569\",\"name\":\"New Delhi Special Fare Clone Special\",\"type\":\"Train on Demand\",\"source\":\"DBG\",\"destination\":\"NDLS\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":50,\"arrival\":\"12:18\",\"departure\":\"12:20\",\"day\":1,\"departureDay\":1,\"distance\":264.3,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T12:55:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T12:57:00+05:30\",\"delayMinutes\":37,\"stalled\":true}},{\"train\":{\"number\":\"15027\",\"name\":\"Maurya Express\",\"type\":\"Mail\\/Express\",\"source\":\"SBP\",\"destination\":\"GKP\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":203,\"arrival\":\"13:00\",\"departure\":\"13:05\",\"day\":2,\"departureDay\":2,\"distance\":1051.2,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T13:32:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T13:37:00+05:30\",\"delayMinutes\":32,\"stalled\":true}},{\"train\":{\"number\":\"12565\",\"name\":\"Bihar Sampark Kranti Express\",\"type\":\"Superfast Express\",\"source\":\"DBG\",\"destination\":\"NDLS\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":50,\"arrival\":\"13:40\",\"departure\":\"13:45\",\"day\":1,\"departureDay\":1,\"distance\":264.3,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T13:41:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T13:46:00+05:30\",\"delayMinutes\":1,\"stalled\":true}},{\"train\":{\"number\":\"02563\",\"name\":\"New Delhi Special Fare Clone Special\",\"type\":\"Train on Demand\",\"source\":\"BJU\",\"destination\":\"NDLS\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":54,\"arrival\":\"13:10\",\"departure\":\"13:12\",\"day\":1,\"departureDay\":1,\"distance\":277.6,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T13:43:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T13:45:00+05:30\",\"delayMinutes\":33,\"stalled\":true}},{\"train\":{\"number\":\"14674\",\"name\":\"Shaheed Express\",\"type\":\"Mail\\/Express\",\"source\":\"ASR\",\"destination\":\"JYG\",\"runDays\":[\"tue\",\"thu\",\"fri\",\"sun\"]},\"stop\":{\"sequence\":197,\"arrival\":\"14:40\",\"departure\":\"14:45\",\"day\":2,\"departureDay\":2,\"distance\":1238,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T14:29:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T14:45:00+05:30\",\"delayMinutes\":-11,\"held\":true,\"stalled\":false}},{\"train\":{\"number\":\"15565\",\"name\":\"Vaishali Express\",\"type\":\"Mail\\/Express\",\"source\":\"LLP\",\"destination\":\"NDLS\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":92,\"arrival\":\"14:35\",\"departure\":\"14:40\",\"day\":1,\"departureDay\":1,\"distance\":468,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T14:49:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T14:54:00+05:30\",\"delayMinutes\":14,\"stalled\":false}},{\"train\":{\"number\":\"55038\",\"name\":\"Thawe - Siwan Passenger\",\"type\":\"Passenger\",\"source\":\"THE\",\"destination\":\"SV\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":5,\"arrival\":\"14:50\",\"departure\":null,\"day\":1,\"departureDay\":1,\"distance\":28.1,\"isHalt\":true,\"platform\":\"4\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T14:50:00+05:30\",\"delayMinutes\":0,\"stalled\":false}},{\"train\":{\"number\":\"13019\",\"name\":\"Bagh Express\",\"type\":\"Mail\\/Express\",\"source\":\"HWH\",\"destination\":\"KGM\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":169,\"arrival\":\"14:43\",\"departure\":\"14:48\",\"day\":2,\"departureDay\":2,\"distance\":738.2,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T15:03:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T15:08:00+05:30\",\"delayMinutes\":20,\"stalled\":true}},{\"train\":{\"number\":\"14673\",\"name\":\"Shaheed Express\",\"type\":\"Mail\\/Express\",\"source\":\"JYG\",\"destination\":\"ASR\",\"runDays\":[\"mon\",\"wed\",\"thu\",\"sat\"]},\"stop\":{\"sequence\":65,\"arrival\":\"15:30\",\"departure\":\"15:35\",\"day\":1,\"departureDay\":1,\"distance\":332.2,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T16:05:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T16:10:00+05:30\",\"delayMinutes\":35,\"stalled\":true}},{\"train\":{\"number\":\"18181\",\"name\":\"Tatanagar - Thawe Express\",\"type\":\"Mail\\/Express\",\"source\":\"TATA\",\"destination\":\"THE\",\"runDays\":[\"mon\",\"tue\",\"thu\",\"fri\"]},\"stop\":{\"sequence\":139,\"arrival\":\"16:20\",\"departure\":\"16:25\",\"day\":2,\"departureDay\":2,\"distance\":690.4,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T16:26:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T16:31:00+05:30\",\"delayMinutes\":6,\"stalled\":false}},{\"train\":{\"number\":\"55111\",\"name\":\"Mashrakh - Thawe Passenger\",\"type\":\"Passenger\",\"source\":\"MHC\",\"destination\":\"THE\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":10,\"arrival\":\"16:45\",\"departure\":\"16:50\",\"day\":1,\"departureDay\":1,\"distance\":60.1,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T16:45:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T16:50:00+05:30\",\"delayMinutes\":0,\"stalled\":false}},{\"train\":{\"number\":\"15034\",\"name\":\"Patliputra Express\",\"type\":\"Mail\\/Express\",\"source\":\"LJN\",\"destination\":\"PPTA\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"fri\",\"sat\"]},\"stop\":{\"sequence\":65,\"arrival\":\"12:00\",\"departure\":\"12:05\",\"day\":1,\"departureDay\":1,\"distance\":395.7,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"cancelled\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T12:00:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T12:05:00+05:30\",\"stalled\":false}},{\"train\":{\"number\":\"15077\",\"name\":\"Gomti Nagar Express\",\"type\":\"Mail\\/Express\",\"source\":\"KYQ\",\"destination\":\"GTNR\",\"runDays\":[\"tue\"]},\"stop\":{\"sequence\":160,\"arrival\":\"16:30\",\"departure\":\"16:35\",\"day\":2,\"departureDay\":2,\"distance\":998.5,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T18:28:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T18:33:00+05:30\",\"delayMinutes\":118,\"stalled\":true}},{\"train\":{\"number\":\"13020\",\"name\":\"Bagh Express\",\"type\":\"Mail\\/Express\",\"source\":\"KGM\",\"destination\":\"HWH\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":117,\"arrival\":\"15:15\",\"departure\":\"15:20\",\"day\":2,\"departureDay\":2,\"distance\":776.1,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"cancelled\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T15:15:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T15:20:00+05:30\",\"stalled\":false}}]'),
('east', 'CPR,CI,PNBE,PPTA,HJP,MFP,BJU,JYG,HWH,KYQ,MHC,SMI,SPJ,DBG,SHC,BGP,KIR,NJP,GHY,DBRG,NTSK,AGTL,SCL,ASN,KOAA,SDAH,GODA,MLDT,TATA,RNC,HTE,SEE'),
('emergency', 'National Emergency|112|Both sides\nAmbulance|102|Both sides\nSidra Hospital | 8969474964 | Market side\nNisha Nursing Home | 6254785484 | Residential side'),
('e_after', '0'),
('e_before', '8'),
('fetched', '1798600947'),
('name', 'Siwan Station Phatak'),
('override', ''),
('override_until', '1798475628'),
('pos', '{\"no\":\"55055\",\"tried\":1798548388,\"p\":{\"name\":\"Pachrukhi\",\"km\":1.2,\"at\":1798548375,\"left\":true,\"near\":true}}'),
('refresh', '2'),
('sponsor', 'Sponsored by ABC Coaching Centre, Station Road'),
('tried', '1798600945'),
('west', 'GKP,DEOS,BTT,LJN,LKO,GD,ASR,KGM,GKC,GTNR,NHK,MAU,THE,CPJ,ANVT,NDLS,DLI,FZR,CDG,JAT,SVDK,GWL,JP,UDZ,ADI,OKHA,BDTS,LTT,CSMT,PUNE,ERS'),
('w_after', '5'),
('w_before', '3');

-- --------------------------------------------------------

--
-- Table structure for table `train_log`
--

CREATE TABLE `train_log` (
  `run_date` date NOT NULL,
  `train_no` varchar(10) NOT NULL,
  `name` varchar(120) DEFAULT NULL,
  `dir` char(4) DEFAULT NULL,
  `expected_arr` datetime DEFAULT NULL,
  `expected_dep` datetime DEFAULT NULL,
  `delay_min` int(11) DEFAULT NULL,
  `close_at` datetime DEFAULT NULL,
  `open_at` datetime DEFAULT NULL,
  `raw` mediumtext DEFAULT NULL,
  `first_seen` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `train_log`
--

INSERT INTO `train_log` (`run_date`, `train_no`, `name`, `dir`, `expected_arr`, `expected_dep`, `delay_min`, `close_at`, `open_at`, `raw`, `first_seen`, `updated_at`) VALUES
('2026-12-28', '12203', 'Saharsa - Amritsar Garib Rath Express', 'E', '2026-12-29 01:46:00', '2026-12-29 01:51:00', 211, '2026-12-29 01:38:00', '2026-12-29 01:46:00', '{\"train\":{\"number\":\"12203\",\"name\":\"Saharsa - Amritsar Garib Rath Express\",\"type\":\"Garib Rath Express\",\"source\":\"SHC\",\"destination\":\"ASR\",\"runDays\":[\"mon\",\"thu\",\"sun\"]},\"stop\":{\"sequence\":75,\"arrival\":\"22:15\",\"departure\":\"22:20\",\"day\":1,\"departureDay\":1,\"distance\":384.3,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-29T01:46:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T01:51:00+05:30\",\"delayMinutes\":211}}', '2026-12-28 22:24:41', '2026-12-28 23:33:11'),
('2026-12-28', '14693', 'Saharsa - Amritsar Garib Rath Express', 'E', '2026-12-28 22:15:00', '2026-12-28 22:20:00', 0, '2026-12-28 22:07:00', '2026-12-28 22:15:00', '{\"train\":{\"number\":\"14693\",\"name\":\"Saharsa - Amritsar Garib Rath Express\",\"type\":\"Garib Rath Express\",\"source\":\"SHC\",\"destination\":\"ASR\",\"runDays\":[\"mon\",\"thu\",\"sun\"]},\"stop\":{\"sequence\":72,\"arrival\":\"22:15\",\"departure\":\"22:20\",\"day\":1,\"departureDay\":1,\"distance\":384.3,\"isHalt\":true,\"platform\":null},\"live\":{\"type\":\"scheduled\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-28T22:15:00+05:30\",\"expectedDepartureTime\":\"2026-12-28T22:20:00+05:30\"}}', '2026-12-28 22:24:42', '2026-12-28 22:24:42'),
('2026-12-28', '15133', 'Chhapra - Anand Vihar Amrit Bharat Express', 'E', '2026-12-28 22:44:00', '2026-12-28 22:49:00', -6, '2026-12-28 22:36:00', '2026-12-28 22:44:00', '{\"train\":{\"number\":\"15133\",\"name\":\"Chhapra - Anand Vihar Amrit Bharat Express\",\"type\":\"Amrit Bharat Express\",\"source\":\"CPR\",\"destination\":\"ANVT\",\"runDays\":[\"mon\",\"thu\"]},\"stop\":{\"sequence\":10,\"arrival\":\"22:50\",\"departure\":\"22:55\",\"day\":1,\"departureDay\":1,\"distance\":61.3,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-28T22:44:00+05:30\",\"expectedDepartureTime\":\"2026-12-28T22:49:00+05:30\",\"delayMinutes\":-6}}', '2026-12-28 22:24:41', '2026-12-28 22:45:13'),
('2026-12-28', '15909', 'Avadh Assam Express', 'E', '2026-12-29 01:02:00', '2026-12-29 01:07:00', 257, '2026-12-29 00:54:00', '2026-12-29 01:02:00', '{\"train\":{\"number\":\"15909\",\"name\":\"Avadh Assam Express\",\"type\":\"Mail\\/Express\",\"source\":\"DBRG\",\"destination\":\"LGH\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":256,\"arrival\":\"20:45\",\"departure\":\"20:50\",\"day\":2,\"departureDay\":2,\"distance\":1626.1,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-27\",\"expectedArrivalTime\":\"2026-12-29T01:02:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T01:07:00+05:30\",\"delayMinutes\":257}}', '2026-12-28 22:24:41', '2026-12-28 22:45:13'),
('2026-12-28', '55121', 'Samastipur - Siwan Passenger', 'E', '2026-12-29 01:26:00', '2026-12-29 01:26:00', 101, '2026-12-29 01:18:00', '2026-12-29 01:26:00', '{\"train\":{\"number\":\"55121\",\"name\":\"Samastipur - Siwan Passenger\",\"type\":\"Passenger\",\"source\":\"SPJ\",\"destination\":\"SV\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":43,\"arrival\":\"23:45\",\"departure\":null,\"day\":1,\"departureDay\":1,\"distance\":226.9,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-29T01:26:00+05:30\",\"delayMinutes\":101}}', '2026-12-28 22:24:41', '2026-12-28 23:33:11'),
('2026-12-29', '02563', 'New Delhi Special Fare Clone Special', 'E', '2026-12-29 15:52:00', '2026-12-29 15:54:00', 162, '2026-12-29 15:44:00', '2026-12-29 15:52:00', '{\"train\":{\"number\":\"02563\",\"name\":\"New Delhi Special Fare Clone Special\",\"type\":\"Train on Demand\",\"source\":\"BJU\",\"destination\":\"NDLS\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":54,\"arrival\":\"13:10\",\"departure\":\"13:12\",\"day\":1,\"departureDay\":1,\"distance\":277.6,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-29T15:52:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T15:54:00+05:30\",\"delayMinutes\":162,\"stalled\":false}}', '2026-12-29 09:47:55', '2026-12-29 14:14:09'),
('2026-12-29', '02564', 'Barauni Special Fare Clone Special', 'W', '2026-12-29 13:47:00', '2026-12-29 13:49:00', 279, '2026-12-29 13:46:00', '2026-12-29 13:54:00', '{\"train\":{\"number\":\"02564\",\"name\":\"Barauni Special Fare Clone Special\",\"type\":\"Train on Demand\",\"source\":\"NDLS\",\"destination\":\"BJU\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":143,\"arrival\":\"09:08\",\"departure\":\"09:10\",\"day\":2,\"departureDay\":2,\"distance\":904.7,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-29T13:47:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T13:49:00+05:30\",\"delayMinutes\":279,\"stalled\":true}}', '2026-12-29 09:47:55', '2026-12-29 11:08:42'),
('2026-12-29', '02569', 'New Delhi Special Fare Clone Special', 'E', '2026-12-29 14:30:00', '2026-12-29 14:32:00', 132, '2026-12-29 14:22:00', '2026-12-29 14:30:00', '{\"train\":{\"number\":\"02569\",\"name\":\"New Delhi Special Fare Clone Special\",\"type\":\"Train on Demand\",\"source\":\"DBG\",\"destination\":\"NDLS\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":50,\"arrival\":\"12:18\",\"departure\":\"12:20\",\"day\":1,\"departureDay\":1,\"distance\":264.3,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-29T14:30:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T14:32:00+05:30\",\"delayMinutes\":132,\"stalled\":false}}', '2026-12-29 09:47:55', '2026-12-29 14:14:09'),
('2026-12-29', '02570', 'Darbhanga Special Fare Clone Special', 'W', '2026-12-29 09:17:00', '2026-12-29 09:19:00', 397, '2026-12-29 09:16:00', '2026-12-29 09:24:00', '{\"train\":{\"number\":\"02570\",\"name\":\"Darbhanga Special Fare Clone Special\",\"type\":\"Train on Demand\",\"source\":\"NDLS\",\"destination\":\"DBG\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":143,\"arrival\":\"02:40\",\"departure\":\"02:42\",\"day\":2,\"departureDay\":2,\"distance\":904.7,\"isHalt\":true,\"platform\":\"2\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-29T09:17:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T09:19:00+05:30\",\"delayMinutes\":397}}', '2026-12-28 22:24:41', '2026-12-28 23:33:11'),
('2026-12-29', '11124', 'Barauni - Gwalior Mail', 'E', '2026-12-29 02:39:00', '2026-12-29 02:44:00', 69, '2026-12-29 02:31:00', '2026-12-29 02:39:00', '{\"train\":{\"number\":\"11124\",\"name\":\"Barauni - Gwalior Mail\",\"type\":\"Mail\\/Express\",\"source\":\"BJU\",\"destination\":\"GWL\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":54,\"arrival\":\"01:30\",\"departure\":\"01:35\",\"day\":2,\"departureDay\":2,\"distance\":277.6,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-29T02:39:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T02:44:00+05:30\",\"delayMinutes\":69}}', '2026-12-28 22:24:41', '2026-12-28 23:33:11'),
('2026-12-29', '12521', 'Ernakulam Junction. Rapti Sagar Express', 'E', '2026-12-29 04:13:00', '2026-12-29 04:18:00', 18, '2026-12-29 04:05:00', '2026-12-29 04:13:00', '{\"train\":{\"number\":\"12521\",\"name\":\"Ernakulam Junction. Rapti Sagar Express\",\"type\":\"Superfast Express\",\"source\":\"BJU\",\"destination\":\"ERS\",\"runDays\":[\"mon\"]},\"stop\":{\"sequence\":54,\"arrival\":\"03:55\",\"departure\":\"04:00\",\"day\":2,\"departureDay\":2,\"distance\":277.6,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-29T04:13:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T04:18:00+05:30\",\"delayMinutes\":18}}', '2026-12-28 22:24:42', '2026-12-28 23:33:12'),
('2026-12-29', '12565', 'Bihar Sampark Kranti Express', 'E', '2026-12-29 13:55:00', '2026-12-29 14:02:08', 17, '2026-12-29 13:47:00', '2026-12-29 13:55:00', '{\"train\":{\"number\":\"12565\",\"name\":\"Bihar Sampark Kranti Express\",\"type\":\"Superfast Express\",\"source\":\"DBG\",\"destination\":\"NDLS\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":50,\"arrival\":\"13:40\",\"departure\":\"13:45\",\"day\":1,\"departureDay\":1,\"distance\":264.3,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"departed\",\"startDate\":\"2026-12-29\",\"departedAt\":\"2026-12-29T14:02:08+05:30\",\"expectedArrivalTime\":\"2026-12-29T13:55:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T14:00:00+05:30\",\"delayMinutes\":17,\"stalled\":false}}', '2026-12-29 09:47:55', '2026-12-29 14:14:10'),
('2026-12-29', '12566', 'Bihar Sampark Kranti Express', 'W', '2026-12-29 03:15:00', '2026-12-29 03:20:00', 25, '2026-12-29 03:17:00', '2026-12-29 03:25:00', '{\"train\":{\"number\":\"12566\",\"name\":\"Bihar Sampark Kranti Express\",\"type\":\"Superfast Express\",\"source\":\"NDLS\",\"destination\":\"DBG\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":143,\"arrival\":\"02:50\",\"departure\":\"02:55\",\"day\":2,\"departureDay\":2,\"distance\":904.7,\"isHalt\":true,\"platform\":\"2\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-29T03:15:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T03:20:00+05:30\",\"delayMinutes\":25}}', '2026-12-28 22:24:42', '2026-12-28 23:33:12'),
('2026-12-29', '13019', 'Bagh Express', 'E', '2026-12-29 15:21:00', '2026-12-29 15:26:00', 38, '2026-12-29 15:13:00', '2026-12-29 15:21:00', '{\"train\":{\"number\":\"13019\",\"name\":\"Bagh Express\",\"type\":\"Mail\\/Express\",\"source\":\"HWH\",\"destination\":\"KGM\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":169,\"arrival\":\"14:43\",\"departure\":\"14:48\",\"day\":2,\"departureDay\":2,\"distance\":738.2,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-29T15:21:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T15:26:00+05:30\",\"delayMinutes\":38,\"stalled\":false}}', '2026-12-29 09:47:55', '2026-12-29 14:14:09'),
('2026-12-29', '13020', 'Bagh Express', 'W', '2026-12-29 15:32:00', '2026-12-29 15:37:00', 17, '2026-12-29 15:34:00', '2026-12-29 15:42:00', '{\"train\":{\"number\":\"13020\",\"name\":\"Bagh Express\",\"type\":\"Mail\\/Express\",\"source\":\"KGM\",\"destination\":\"HWH\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":117,\"arrival\":\"15:15\",\"departure\":\"15:20\",\"day\":2,\"departureDay\":2,\"distance\":776.1,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-29T15:32:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T15:37:00+05:30\",\"delayMinutes\":17,\"stalled\":false}}', '2026-12-29 09:47:55', '2026-12-29 14:14:09'),
('2026-12-29', '14005', 'Lichchavi Express', 'E', '2026-12-29 09:50:00', '2026-12-29 09:55:00', 20, '2026-12-29 09:42:00', '2026-12-29 09:50:00', '{\"train\":{\"number\":\"14005\",\"name\":\"Lichchavi Express\",\"type\":\"Mail\\/Express\",\"source\":\"SMI\",\"destination\":\"ANVT\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":43,\"arrival\":\"09:30\",\"departure\":\"09:35\",\"day\":1,\"departureDay\":1,\"distance\":239.4,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"departed\",\"startDate\":\"2026-12-29\",\"departedAt\":\"2026-12-29T09:54:38+05:30\",\"expectedArrivalTime\":\"2026-12-29T09:50:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T09:55:00+05:30\",\"delayMinutes\":20}}', '2026-12-29 09:47:55', '2026-12-29 10:08:31'),
('2026-12-29', '14006', 'Lichchavi Express', 'W', '2026-12-29 11:41:00', '2026-12-29 11:46:05', 38, '2026-12-29 11:43:05', '2026-12-29 11:51:05', '{\"train\":{\"number\":\"14006\",\"name\":\"Lichchavi Express\",\"type\":\"Mail\\/Express\",\"source\":\"ANVT\",\"destination\":\"SMI\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":147,\"arrival\":\"11:03\",\"departure\":\"11:08\",\"day\":2,\"departureDay\":2,\"distance\":956.8,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"departed\",\"startDate\":\"2026-12-28\",\"departedAt\":\"2026-12-29T11:46:05+05:30\",\"expectedArrivalTime\":\"2026-12-29T11:41:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T11:46:00+05:30\",\"delayMinutes\":38,\"stalled\":false}}', '2026-12-29 09:47:55', '2026-12-29 12:00:27'),
('2026-12-29', '15027', 'Maurya Express', 'E', '2026-12-29 13:19:00', '2026-12-29 13:20:39', 16, '2026-12-29 13:11:00', '2026-12-29 13:19:00', '{\"train\":{\"number\":\"15027\",\"name\":\"Maurya Express\",\"type\":\"Mail\\/Express\",\"source\":\"SBP\",\"destination\":\"GKP\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":203,\"arrival\":\"13:00\",\"departure\":\"13:05\",\"day\":2,\"departureDay\":2,\"distance\":1051.2,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"departed\",\"startDate\":\"2026-12-28\",\"departedAt\":\"2026-12-29T13:20:39+05:30\",\"expectedArrivalTime\":\"2026-12-29T13:19:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T13:24:00+05:30\",\"delayMinutes\":16,\"stalled\":false}}', '2026-12-29 09:47:55', '2026-12-29 13:35:31'),
('2026-12-29', '15028', 'Maurya Express', 'W', '2026-12-29 11:05:00', '2026-12-29 11:09:49', 80, '2026-12-29 11:06:49', '2026-12-29 11:14:49', '{\"train\":{\"number\":\"15028\",\"name\":\"Maurya Express\",\"type\":\"Mail\\/Express\",\"source\":\"GKP\",\"destination\":\"SBP\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":18,\"arrival\":\"09:45\",\"departure\":\"09:50\",\"day\":1,\"departureDay\":1,\"distance\":118.6,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"departed\",\"startDate\":\"2026-12-29\",\"departedAt\":\"2026-12-29T11:09:49+05:30\",\"expectedArrivalTime\":\"2026-12-29T11:05:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T11:10:00+05:30\",\"delayMinutes\":80,\"stalled\":true}}', '2026-12-29 09:47:55', '2026-12-29 11:15:01'),
('2026-12-29', '15047', 'Purvanchal Express', 'E', '2026-12-29 07:47:00', '2026-12-29 07:52:00', 152, '2026-12-29 07:39:00', '2026-12-29 07:47:00', '{\"train\":{\"number\":\"15047\",\"name\":\"Purvanchal Express\",\"type\":\"Mail\\/Express\",\"source\":\"KOAA\",\"destination\":\"GKP\",\"runDays\":[\"mon\",\"tue\",\"thu\",\"sat\"]},\"stop\":{\"sequence\":171,\"arrival\":\"05:15\",\"departure\":\"05:20\",\"day\":2,\"departureDay\":2,\"distance\":741.8,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-29T07:47:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T07:52:00+05:30\",\"delayMinutes\":152}}', '2026-12-28 22:24:41', '2026-12-28 23:33:11'),
('2026-12-29', '15048', 'Purvanchal Express', 'W', '2026-12-29 13:13:00', '2026-12-29 13:20:00', 3, '2026-12-29 13:17:00', '2026-12-29 13:25:00', '{\"train\":{\"number\":\"15048\",\"name\":\"Purvanchal Express\",\"type\":\"Mail\\/Express\",\"source\":\"GKP\",\"destination\":\"KOAA\",\"runDays\":[\"mon\",\"tue\",\"fri\",\"sun\"]},\"stop\":{\"sequence\":18,\"arrival\":\"13:15\",\"departure\":\"13:20\",\"day\":1,\"departureDay\":1,\"distance\":118.6,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"scheduled\",\"startDate\":\"2026-12-29\",\"departedAt\":\"2026-12-29T13:20:00+05:30\",\"expectedArrivalTime\":\"2026-12-29T13:13:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T13:20:00+05:30\",\"delayMinutes\":3,\"held\":true,\"stalled\":false}}', '2026-12-29 09:47:55', '2026-12-29 13:39:28'),
('2026-12-29', '15105', 'Nautanwa InterCity Express', 'E', '2026-12-29 06:55:00', '2026-12-29 07:00:00', 0, '2026-12-29 06:47:00', '2026-12-29 06:55:00', '{\"train\":{\"number\":\"15105\",\"name\":\"Nautanwa InterCity Express\",\"type\":\"Mail\\/Express\",\"source\":\"CPR\",\"destination\":\"NTV\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\"]},\"stop\":{\"sequence\":10,\"arrival\":\"06:55\",\"departure\":\"07:00\",\"day\":1,\"departureDay\":1,\"distance\":61.3,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-29T06:55:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T07:00:00+05:30\",\"delayMinutes\":0}}', '2026-12-28 23:33:11', '2026-12-28 23:33:11'),
('2026-12-29', '15106', 'Chhapra InterCity Express', 'W', '2026-12-29 20:16:00', '2026-12-29 20:21:00', 11, '2026-12-29 20:18:00', '2026-12-29 20:26:00', '{\"train\":{\"number\":\"15106\",\"name\":\"Chhapra InterCity Express\",\"type\":\"Mail\\/Express\",\"source\":\"NTV\",\"destination\":\"CPR\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\"]},\"stop\":{\"sequence\":36,\"arrival\":\"20:05\",\"departure\":\"20:10\",\"day\":1,\"departureDay\":1,\"distance\":200.2,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-29T20:16:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T20:21:00+05:30\",\"delayMinutes\":11,\"stalled\":false}}', '2026-12-29 12:06:27', '2026-12-29 18:30:26'),
('2026-12-29', '15110', 'Mathura - Chhapra Express', 'W', '2026-12-29 19:28:00', '2026-12-29 19:33:00', 216, '2026-12-29 19:30:00', '2026-12-29 19:38:00', '{\"train\":{\"number\":\"15110\",\"name\":\"Mathura - Chhapra Express\",\"type\":\"Mail\\/Express\",\"source\":\"MTJ\",\"destination\":\"CPR\",\"runDays\":[\"mon\",\"wed\",\"fri\"]},\"stop\":{\"sequence\":132,\"arrival\":\"15:52\",\"departure\":\"15:57\",\"day\":2,\"departureDay\":2,\"distance\":816.9,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-29T19:28:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T19:33:00+05:30\",\"delayMinutes\":216,\"stalled\":false}}', '2026-12-29 09:47:56', '2026-12-29 14:14:09'),
('2026-12-29', '15203', 'Lucknow Jn. Express', 'E', '2026-12-29 03:06:00', '2026-12-29 03:11:00', 51, '2026-12-29 02:58:00', '2026-12-29 03:06:00', '{\"train\":{\"number\":\"15203\",\"name\":\"Lucknow Jn. Express\",\"type\":\"Mail\\/Express\",\"source\":\"BJU\",\"destination\":\"LJN\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":54,\"arrival\":\"02:15\",\"departure\":\"02:20\",\"day\":2,\"departureDay\":2,\"distance\":277.6,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-29T03:06:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T03:11:00+05:30\",\"delayMinutes\":51}}', '2026-12-28 22:24:41', '2026-12-28 23:33:12'),
('2026-12-29', '15204', 'Barauni Express', 'W', '2026-12-29 02:09:00', '2026-12-29 02:14:00', 89, '2026-12-29 02:11:00', '2026-12-29 02:19:00', '{\"train\":{\"number\":\"15204\",\"name\":\"Barauni Express\",\"type\":\"Mail\\/Express\",\"source\":\"LJN\",\"destination\":\"BJU\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":65,\"arrival\":\"00:40\",\"departure\":\"00:45\",\"day\":2,\"departureDay\":2,\"distance\":395.7,\"isHalt\":true,\"platform\":\"2\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-29T02:09:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T02:14:00+05:30\",\"delayMinutes\":89}}', '2026-12-28 22:24:41', '2026-12-28 23:33:11'),
('2026-12-29', '15280', 'Poorabiya Express', 'W', '2026-12-29 10:13:00', '2026-12-29 10:32:02', 22, '2026-12-29 10:29:02', '2026-12-29 10:37:02', '{\"train\":{\"number\":\"15280\",\"name\":\"Poorabiya Express\",\"type\":\"Mail\\/Express\",\"source\":\"ANVT\",\"destination\":\"SHC\",\"runDays\":[\"mon\",\"fri\"]},\"stop\":{\"sequence\":139,\"arrival\":\"10:05\",\"departure\":\"10:10\",\"day\":2,\"departureDay\":2,\"distance\":868,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"departed\",\"startDate\":\"2026-12-28\",\"departedAt\":\"2026-12-29T10:32:02+05:30\",\"expectedArrivalTime\":\"2026-12-29T10:13:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T10:18:00+05:30\",\"delayMinutes\":22,\"stalled\":false}}', '2026-12-29 09:47:55', '2026-12-29 10:46:38'),
('2026-12-29', '15532', 'Saharsa Jan Sadharan Express', 'W', '2026-12-29 20:12:00', '2026-12-29 20:17:00', 72, '2026-12-29 20:14:00', '2026-12-29 20:22:00', '{\"train\":{\"number\":\"15532\",\"name\":\"Saharsa Jan Sadharan Express\",\"type\":\"Mail\\/Express\",\"source\":\"ASR\",\"destination\":\"SHC\",\"runDays\":[\"mon\"]},\"stop\":{\"sequence\":195,\"arrival\":\"19:00\",\"departure\":\"19:05\",\"day\":2,\"departureDay\":2,\"distance\":1249.6,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-29T20:12:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T20:17:00+05:30\",\"delayMinutes\":72,\"stalled\":false}}', '2026-12-29 11:00:02', '2026-12-29 18:30:26'),
('2026-12-29', '15565', 'Vaishali Express', 'E', '2026-12-29 15:04:00', '2026-12-29 15:09:00', 29, '2026-12-29 14:56:00', '2026-12-29 15:04:00', '{\"train\":{\"number\":\"15565\",\"name\":\"Vaishali Express\",\"type\":\"Mail\\/Express\",\"source\":\"LLP\",\"destination\":\"NDLS\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":92,\"arrival\":\"14:35\",\"departure\":\"14:40\",\"day\":1,\"departureDay\":1,\"distance\":468,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-29T15:04:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T15:09:00+05:30\",\"delayMinutes\":29,\"stalled\":true}}', '2026-12-29 09:47:55', '2026-12-29 14:14:09'),
('2026-12-29', '15566', 'Vaishali Express', 'W', '2026-12-29 13:34:00', '2026-12-29 13:39:00', 129, '2026-12-29 13:36:00', '2026-12-29 13:44:00', '{\"train\":{\"number\":\"15566\",\"name\":\"Vaishali Express\",\"type\":\"Mail\\/Express\",\"source\":\"NDLS\",\"destination\":\"LLP\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":143,\"arrival\":\"11:25\",\"departure\":\"11:30\",\"day\":2,\"departureDay\":2,\"distance\":904.7,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-29T13:34:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T13:39:00+05:30\",\"delayMinutes\":129,\"stalled\":true}}', '2026-12-29 09:47:55', '2026-12-29 13:25:11'),
('2026-12-29', '15651', 'Lohit Express', 'E', '2026-12-29 12:25:00', '2026-12-29 12:30:00', 105, '2026-12-29 12:17:00', '2026-12-29 12:48:56', '{\"train\":{\"number\":\"15651\",\"name\":\"Lohit Express\",\"type\":\"Mail\\/Express\",\"source\":\"GHY\",\"destination\":\"JAT\",\"runDays\":[\"mon\"]},\"stop\":{\"sequence\":163,\"arrival\":\"10:40\",\"departure\":\"10:45\",\"day\":2,\"departureDay\":2,\"distance\":979.8,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-29T12:25:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T12:30:00+05:30\",\"delayMinutes\":105,\"stalled\":true}}', '2026-12-29 09:47:55', '2026-12-29 12:47:56'),
('2026-12-29', '15707', 'Amrapali Express', 'E', '2026-12-29 11:04:00', '2026-12-29 11:14:00', 84, '2026-12-29 10:56:00', '2026-12-29 11:04:00', '{\"train\":{\"number\":\"15707\",\"name\":\"Amrapali Express\",\"type\":\"Mail\\/Express\",\"source\":\"KIR\",\"destination\":\"ASR\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":85,\"arrival\":\"09:40\",\"departure\":\"09:50\",\"day\":2,\"departureDay\":2,\"distance\":457.6,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"at-station\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-29T11:04:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T11:14:00+05:30\",\"delayMinutes\":84,\"stalled\":true}}', '2026-12-29 09:47:55', '2026-12-29 11:32:51'),
('2026-12-29', '15708', 'Amrapali Express', 'W', '2026-12-29 10:44:00', '2026-12-29 10:53:39', 19, '2026-12-29 10:50:39', '2026-12-29 10:58:39', '{\"train\":{\"number\":\"15708\",\"name\":\"Amrapali Express\",\"type\":\"Mail\\/Express\",\"source\":\"ASR\",\"destination\":\"KIR\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":210,\"arrival\":\"10:25\",\"departure\":\"10:35\",\"day\":2,\"departureDay\":2,\"distance\":1347.6,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"departed\",\"startDate\":\"2026-12-28\",\"departedAt\":\"2026-12-29T10:53:39+05:30\",\"expectedArrivalTime\":\"2026-12-29T10:44:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T10:54:00+05:30\",\"delayMinutes\":19,\"stalled\":false}}', '2026-12-29 09:47:55', '2026-12-29 11:06:31'),
('2026-12-29', '15909', 'Avadh Assam Express', 'E', '2026-12-30 00:24:00', '2026-12-30 00:29:00', 219, '2026-12-30 00:16:00', '2026-12-30 00:24:00', '{\"train\":{\"number\":\"15909\",\"name\":\"Avadh Assam Express\",\"type\":\"Mail\\/Express\",\"source\":\"DBRG\",\"destination\":\"LGH\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":256,\"arrival\":\"20:45\",\"departure\":\"20:50\",\"day\":2,\"departureDay\":2,\"distance\":1626.1,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-30T00:24:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T00:29:00+05:30\",\"delayMinutes\":219,\"stalled\":true}}', '2026-12-29 12:45:46', '2026-12-29 18:30:26'),
('2026-12-29', '15910', 'Avadh Assam Express', 'W', '2026-12-29 06:38:00', '2026-12-29 06:43:00', 268, '2026-12-29 06:40:00', '2026-12-29 06:48:00', '{\"train\":{\"number\":\"15910\",\"name\":\"Avadh Assam Express\",\"type\":\"Mail\\/Express\",\"source\":\"LGH\",\"destination\":\"DBRG\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":224,\"arrival\":\"02:10\",\"departure\":\"02:15\",\"day\":3,\"departureDay\":3,\"distance\":1499.5,\"isHalt\":true,\"platform\":\"2\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-27\",\"expectedArrivalTime\":\"2026-12-29T06:38:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T06:43:00+05:30\",\"delayMinutes\":268}}', '2026-12-28 22:24:41', '2026-12-28 23:33:11'),
('2026-12-29', '18181', 'Tatanagar - Thawe Express', 'E', '2026-12-29 18:17:00', '2026-12-29 18:22:00', 117, '2026-12-29 18:09:00', '2026-12-29 18:17:00', '{\"train\":{\"number\":\"18181\",\"name\":\"Tatanagar - Thawe Express\",\"type\":\"Mail\\/Express\",\"source\":\"TATA\",\"destination\":\"THE\",\"runDays\":[\"mon\",\"tue\",\"thu\",\"fri\"]},\"stop\":{\"sequence\":139,\"arrival\":\"16:20\",\"departure\":\"16:25\",\"day\":2,\"departureDay\":2,\"distance\":690.4,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-29T18:17:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T18:22:00+05:30\",\"delayMinutes\":117,\"stalled\":false}}', '2026-12-29 09:47:56', '2026-12-29 14:14:09'),
('2026-12-29', '19615', 'Kamakhya Kavi Guru Express', 'W', '2026-12-30 00:52:00', '2026-12-30 00:57:00', 117, '2026-12-30 00:54:00', '2026-12-30 01:02:00', '{\"train\":{\"number\":\"19615\",\"name\":\"Kamakhya Kavi Guru Express\",\"type\":\"Mail\\/Express\",\"source\":\"UDZ\",\"destination\":\"KYQ\",\"runDays\":[\"mon\"]},\"stop\":{\"sequence\":227,\"arrival\":\"22:55\",\"departure\":\"23:00\",\"day\":2,\"departureDay\":2,\"distance\":1518.1,\"isHalt\":true,\"platform\":\"2\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-30T00:52:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T00:57:00+05:30\",\"delayMinutes\":117,\"stalled\":false}}', '2026-12-29 17:59:16', '2026-12-29 18:30:26'),
('2026-12-29', '22583', 'Chhapra - Mumbai LTT Antyodaya Express', 'E', '2026-12-29 18:29:00', '2026-12-29 18:34:00', 4, '2026-12-29 18:21:00', '2026-12-29 18:29:00', '{\"train\":{\"number\":\"22583\",\"name\":\"Chhapra - Mumbai LTT Antyodaya Express\",\"type\":\"Superfast Express\",\"source\":\"CPR\",\"destination\":\"LTT\",\"runDays\":[\"tue\"]},\"stop\":{\"sequence\":10,\"arrival\":\"18:25\",\"departure\":\"18:30\",\"day\":1,\"departureDay\":1,\"distance\":61.3,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"at-station\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-29T18:29:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T18:34:00+05:30\",\"delayMinutes\":4,\"stalled\":false}}', '2026-12-29 10:27:39', '2026-12-29 18:30:26'),
('2026-12-29', '55035', 'Siwan - Gorakhpur Cantt. Passenger', 'NONE', '2026-12-29 18:01:00', '2026-12-29 17:58:00', 23, NULL, NULL, '{\"train\":{\"number\":\"55035\",\"name\":\"Siwan - Gorakhpur Cantt. Passenger\",\"type\":\"Passenger\",\"source\":\"SV\",\"destination\":\"GKC\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":1,\"arrival\":null,\"departure\":\"17:35\",\"day\":1,\"departureDay\":1,\"distance\":0,\"isHalt\":true,\"platform\":\"4\"},\"live\":{\"type\":\"departed\",\"startDate\":\"2026-12-29\",\"departedAt\":\"2026-12-29T17:58:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T18:01:00+05:30\",\"delayMinutes\":23,\"stalled\":false}}', '2026-12-29 09:47:56', '2026-12-29 18:12:26'),
('2026-12-29', '55036', 'Gorakhpur Cantt. - Siwan Passenger', 'NONE', '2026-12-29 11:17:00', '2026-12-29 11:17:00', 62, NULL, NULL, '{\"train\":{\"number\":\"55036\",\"name\":\"Gorakhpur Cantt. - Siwan Passenger\",\"type\":\"Passenger\",\"source\":\"GKC\",\"destination\":\"SV\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":27,\"arrival\":\"10:15\",\"departure\":null,\"day\":1,\"departureDay\":1,\"distance\":161.7,\"isHalt\":true,\"platform\":\"4\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-29T11:17:00+05:30\",\"delayMinutes\":62,\"stalled\":true}}', '2026-12-29 09:47:55', '2026-12-29 11:35:06'),
('2026-12-29', '55037', 'Siwan - Thawe Passenger', 'NONE', '2026-12-29 12:35:00', '2026-12-29 12:35:00', 4, NULL, NULL, '{\"train\":{\"number\":\"55037\",\"name\":\"Siwan - Thawe Passenger\",\"type\":\"Passenger\",\"source\":\"SV\",\"destination\":\"THE\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":1,\"arrival\":null,\"departure\":\"12:35\",\"day\":1,\"departureDay\":1,\"distance\":0,\"isHalt\":true,\"platform\":\"4\"},\"live\":{\"type\":\"departed\",\"startDate\":\"2026-12-29\",\"departedAt\":\"2026-12-29T12:35:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T12:35:00+05:30\",\"delayMinutes\":4,\"held\":true,\"stalled\":false}}', '2026-12-29 09:47:55', '2026-12-29 12:50:23'),
('2026-12-29', '55038', 'Thawe - Siwan Passenger', 'NONE', '2026-12-29 14:50:00', '2026-12-29 14:50:00', 0, NULL, NULL, '{\"train\":{\"number\":\"55038\",\"name\":\"Thawe - Siwan Passenger\",\"type\":\"Passenger\",\"source\":\"THE\",\"destination\":\"SV\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":5,\"arrival\":\"14:50\",\"departure\":null,\"day\":1,\"departureDay\":1,\"distance\":28.1,\"isHalt\":true,\"platform\":\"4\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-29T14:50:00+05:30\",\"delayMinutes\":0,\"stalled\":false}}', '2026-12-29 09:47:55', '2026-12-29 14:14:09'),
('2026-12-29', '55041', 'Siwan - Gorakhpur Cantt. Passenger', 'NONE', '2026-12-29 05:40:00', '2026-12-29 05:40:00', 0, NULL, NULL, '{\"train\":{\"number\":\"55041\",\"name\":\"Siwan - Gorakhpur Cantt. Passenger\",\"type\":\"Passenger\",\"source\":\"SV\",\"destination\":\"GKC\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":1,\"arrival\":null,\"departure\":\"05:40\",\"day\":1,\"departureDay\":1,\"distance\":0,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-29\",\"expectedDepartureTime\":\"2026-12-29T05:40:00+05:30\",\"delayMinutes\":0}}', '2026-12-28 22:24:41', '2026-12-28 23:33:11'),
('2026-12-29', '55042', 'Gorakhpur Cantt.- Siwan Passenger', 'NONE', '2026-12-29 21:55:00', '2026-12-29 21:55:00', 0, NULL, NULL, '{\"train\":{\"number\":\"55042\",\"name\":\"Gorakhpur Cantt.- Siwan Passenger\",\"type\":\"Passenger\",\"source\":\"GKC\",\"destination\":\"SV\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":17,\"arrival\":\"21:55\",\"departure\":null,\"day\":1,\"departureDay\":1,\"distance\":114.9,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-29T21:55:00+05:30\",\"delayMinutes\":0,\"stalled\":false}}', '2026-12-29 13:55:30', '2026-12-29 18:30:26'),
('2026-12-29', '55055', 'Chhapra - Nakaha Jungle Passenger', 'E', '2026-12-29 18:20:00', '2026-12-29 18:25:03', 15, '2026-12-29 18:12:00', '2026-12-29 18:20:00', '{\"train\":{\"number\":\"55055\",\"name\":\"Chhapra - Nakaha Jungle Passenger\",\"type\":\"Passenger\",\"source\":\"CPR\",\"destination\":\"JEA\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":10,\"arrival\":\"18:05\",\"departure\":\"18:10\",\"day\":1,\"departureDay\":1,\"distance\":61.3,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"departed\",\"startDate\":\"2026-12-29\",\"departedAt\":\"2026-12-29T18:25:03+05:30\",\"expectedArrivalTime\":\"2026-12-29T18:20:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T18:25:00+05:30\",\"delayMinutes\":15,\"stalled\":false}}', '2026-12-29 10:08:31', '2026-12-29 18:30:26'),
('2026-12-29', '55056', 'Gorakhpur - Chhapra Passenger', 'W', '2026-12-29 12:36:00', '2026-12-29 12:39:14', 4, '2026-12-29 12:36:14', '2026-12-29 12:44:14', '{\"train\":{\"number\":\"55056\",\"name\":\"Gorakhpur - Chhapra Passenger\",\"type\":\"Passenger\",\"source\":\"GKP\",\"destination\":\"CPR\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":18,\"arrival\":\"12:30\",\"departure\":\"12:35\",\"day\":1,\"departureDay\":1,\"distance\":118.6,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"departed\",\"startDate\":\"2026-12-29\",\"departedAt\":\"2026-12-29T12:39:14+05:30\",\"expectedArrivalTime\":\"2026-12-29T12:36:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T12:41:00+05:30\",\"delayMinutes\":4,\"stalled\":false}}', '2026-12-29 09:47:55', '2026-12-29 12:50:23'),
('2026-12-29', '55101', 'Chhapra Kacheri - Mau Passenger', 'E', '2026-12-29 19:45:00', '2026-12-29 19:50:00', 115, '2026-12-29 19:37:00', '2026-12-29 19:45:00', '{\"train\":{\"number\":\"55101\",\"name\":\"Chhapra Kacheri - Mau Passenger\",\"type\":\"Passenger\",\"source\":\"CI\",\"destination\":\"MAU\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":11,\"arrival\":\"17:50\",\"departure\":\"17:55\",\"day\":1,\"departureDay\":1,\"distance\":63.4,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-29T19:45:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T19:50:00+05:30\",\"delayMinutes\":115,\"stalled\":false}}', '2026-12-29 09:58:26', '2026-12-29 18:30:26'),
('2026-12-29', '55106', 'Thawe - Chhapra Kacheri Passenger', 'W', '2026-12-29 18:51:00', '2026-12-29 18:56:00', 81, '2026-12-29 18:53:00', '2026-12-29 19:01:00', '{\"train\":{\"number\":\"55106\",\"name\":\"Thawe - Chhapra Kacheri Passenger\",\"type\":\"Passenger\",\"source\":\"THE\",\"destination\":\"CI\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":5,\"arrival\":\"17:30\",\"departure\":\"17:35\",\"day\":1,\"departureDay\":1,\"distance\":28.1,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-29T18:51:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T18:56:00+05:30\",\"delayMinutes\":81,\"stalled\":false}}', '2026-12-29 09:47:55', '2026-12-29 18:30:26'),
('2026-12-29', '55111', 'Mashrakh - Thawe Passenger', 'E', '2026-12-29 18:10:00', '2026-12-29 18:15:00', 85, '2026-12-29 18:02:00', '2026-12-29 18:10:00', '{\"train\":{\"number\":\"55111\",\"name\":\"Mashrakh - Thawe Passenger\",\"type\":\"Passenger\",\"source\":\"MHC\",\"destination\":\"THE\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":10,\"arrival\":\"16:45\",\"departure\":\"16:50\",\"day\":1,\"departureDay\":1,\"distance\":60.1,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"at-station\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-29T18:10:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T18:15:00+05:30\",\"delayMinutes\":85,\"stalled\":true}}', '2026-12-29 09:47:55', '2026-12-29 18:30:26'),
('2026-12-29', '55112', 'Thawe - Mashrakh Passenger', 'W', '2026-12-29 11:59:00', '2026-12-29 12:01:54', 42, '2026-12-29 11:58:54', '2026-12-29 12:06:54', '{\"train\":{\"number\":\"55112\",\"name\":\"Thawe - Mashrakh Passenger\",\"type\":\"Passenger\",\"source\":\"THE\",\"destination\":\"MHC\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":5,\"arrival\":\"11:15\",\"departure\":\"11:20\",\"day\":1,\"departureDay\":1,\"distance\":28.1,\"isHalt\":true,\"platform\":\"2\"},\"live\":{\"type\":\"departed\",\"startDate\":\"2026-12-29\",\"departedAt\":\"2026-12-29T12:01:54+05:30\",\"expectedArrivalTime\":\"2026-12-29T11:59:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T12:04:00+05:30\",\"delayMinutes\":42,\"stalled\":false}}', '2026-12-29 09:47:55', '2026-12-29 12:16:27'),
('2026-12-29', '55113', 'Siwan - Thawe Passenger', 'NONE', '2026-12-29 04:30:00', '2026-12-29 04:30:00', 0, NULL, NULL, '{\"train\":{\"number\":\"55113\",\"name\":\"Siwan - Thawe Passenger\",\"type\":\"Passenger\",\"source\":\"SV\",\"destination\":\"THE\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":1,\"arrival\":null,\"departure\":\"04:30\",\"day\":1,\"departureDay\":1,\"distance\":0,\"isHalt\":true,\"platform\":\"4\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-29\",\"expectedDepartureTime\":\"2026-12-29T04:30:00+05:30\",\"delayMinutes\":0}}', '2026-12-28 22:24:42', '2026-12-28 23:33:12'),
('2026-12-29', '55114', 'Thawe - Siwan Passenger', 'NONE', '2026-12-29 20:20:00', '2026-12-29 20:20:00', 0, NULL, NULL, '{\"train\":{\"number\":\"55114\",\"name\":\"Thawe - Siwan Passenger\",\"type\":\"Passenger\",\"source\":\"THE\",\"destination\":\"SV\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":5,\"arrival\":\"20:20\",\"departure\":null,\"day\":1,\"departureDay\":1,\"distance\":28.1,\"isHalt\":true,\"platform\":\"4\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-29T20:20:00+05:30\",\"delayMinutes\":0,\"stalled\":false}}', '2026-12-29 12:20:28', '2026-12-29 18:30:26'),
('2026-12-29', '55121', 'Samastipur - Siwan Passenger', 'E', '2026-12-30 00:20:00', '2026-12-30 00:20:00', 35, '2026-12-30 00:12:00', '2026-12-30 00:20:00', '{\"train\":{\"number\":\"55121\",\"name\":\"Samastipur - Siwan Passenger\",\"type\":\"Passenger\",\"source\":\"SPJ\",\"destination\":\"SV\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":43,\"arrival\":\"23:45\",\"departure\":null,\"day\":1,\"departureDay\":1,\"distance\":226.9,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T00:20:00+05:30\",\"delayMinutes\":35,\"stalled\":false}}', '2026-12-29 17:59:15', '2026-12-29 18:30:26'),
('2026-12-29', '55122', 'Siwan - Samastipur Passenger', 'W', '2026-12-29 04:00:00', '2026-12-29 04:00:00', 0, '2026-12-29 03:57:00', '2026-12-29 04:05:00', '{\"train\":{\"number\":\"55122\",\"name\":\"Siwan - Samastipur Passenger\",\"type\":\"Passenger\",\"source\":\"SV\",\"destination\":\"SPJ\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":1,\"arrival\":null,\"departure\":\"04:00\",\"day\":1,\"departureDay\":1,\"distance\":0,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-29\",\"expectedDepartureTime\":\"2026-12-29T04:00:00+05:30\",\"delayMinutes\":0}}', '2026-12-28 22:24:42', '2026-12-28 23:33:12'),
('2026-12-29', '75103', 'Chhapra - Thawe DEMU', 'E', '2026-12-29 07:30:00', '2026-12-29 07:35:00', 0, '2026-12-29 07:22:00', '2026-12-29 07:30:00', '{\"train\":{\"number\":\"75103\",\"name\":\"Chhapra - Thawe DEMU\",\"type\":\"DEMU\",\"source\":\"CPR\",\"destination\":\"THE\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":10,\"arrival\":\"07:30\",\"departure\":\"07:35\",\"day\":1,\"departureDay\":1,\"distance\":61.3,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-29T07:30:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T07:35:00+05:30\",\"delayMinutes\":0}}', '2026-12-28 23:33:11', '2026-12-28 23:33:11'),
('2026-12-29', '75104', 'Thawe - Chhapra DEMU', 'W', '2026-12-29 05:10:00', '2026-12-29 05:20:00', 0, '2026-12-29 05:17:00', '2026-12-29 05:25:00', '{\"train\":{\"number\":\"75104\",\"name\":\"Thawe - Chhapra DEMU\",\"type\":\"DEMU\",\"source\":\"THE\",\"destination\":\"CPR\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":5,\"arrival\":\"05:10\",\"departure\":\"05:20\",\"day\":1,\"departureDay\":1,\"distance\":28.1,\"isHalt\":true,\"platform\":\"2\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-29T05:10:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T05:20:00+05:30\",\"delayMinutes\":0}}', '2026-12-28 22:24:42', '2026-12-28 23:33:13'),
('2026-12-29', '75203', 'Sonpur - Panchdeori DEMU', 'E', '2026-12-29 20:48:00', '2026-12-29 20:53:00', 13, '2026-12-29 20:40:00', '2026-12-29 20:48:00', '{\"train\":{\"number\":\"75203\",\"name\":\"Sonpur - Panchdeori DEMU\",\"type\":\"DEMU\",\"source\":\"SEE\",\"destination\":\"PCDR\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":23,\"arrival\":\"20:35\",\"departure\":\"20:40\",\"day\":1,\"departureDay\":1,\"distance\":115.6,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-29T20:48:00+05:30\",\"expectedDepartureTime\":\"2026-12-29T20:53:00+05:30\",\"delayMinutes\":13,\"stalled\":false}}', '2026-12-29 12:35:33', '2026-12-29 18:30:26'),
('2026-12-30', '02563', 'New Delhi Special Fare Clone Special', 'E', '2026-12-30 13:43:00', '2026-12-30 13:45:00', 33, '2026-12-30 13:35:00', '2026-12-30 13:43:00', '{\"train\":{\"number\":\"02563\",\"name\":\"New Delhi Special Fare Clone Special\",\"type\":\"Train on Demand\",\"source\":\"BJU\",\"destination\":\"NDLS\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":54,\"arrival\":\"13:10\",\"departure\":\"13:12\",\"day\":1,\"departureDay\":1,\"distance\":277.6,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T13:43:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T13:45:00+05:30\",\"delayMinutes\":33,\"stalled\":true}}', '2026-12-30 08:23:27', '2026-12-30 08:52:28'),
('2026-12-30', '02564', 'Barauni Special Fare Clone Special', 'W', '2026-12-30 10:05:00', '2026-12-30 10:07:00', 57, '2026-12-30 10:04:00', '2026-12-30 10:12:00', '{\"train\":{\"number\":\"02564\",\"name\":\"Barauni Special Fare Clone Special\",\"type\":\"Train on Demand\",\"source\":\"NDLS\",\"destination\":\"BJU\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":143,\"arrival\":\"09:08\",\"departure\":\"09:10\",\"day\":2,\"departureDay\":2,\"distance\":904.7,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T10:05:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T10:07:00+05:30\",\"delayMinutes\":57,\"stalled\":true}}', '2026-12-30 08:23:25', '2026-12-30 08:52:27'),
('2026-12-30', '02569', 'New Delhi Special Fare Clone Special', 'E', '2026-12-30 12:55:00', '2026-12-30 12:57:00', 37, '2026-12-30 12:47:00', '2026-12-30 12:55:00', '{\"train\":{\"number\":\"02569\",\"name\":\"New Delhi Special Fare Clone Special\",\"type\":\"Train on Demand\",\"source\":\"DBG\",\"destination\":\"NDLS\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":50,\"arrival\":\"12:18\",\"departure\":\"12:20\",\"day\":1,\"departureDay\":1,\"distance\":264.3,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T12:55:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T12:57:00+05:30\",\"delayMinutes\":37,\"stalled\":true}}', '2026-12-30 08:23:27', '2026-12-30 08:52:27'),
('2026-12-30', '12565', 'Bihar Sampark Kranti Express', 'E', '2026-12-30 13:41:00', '2026-12-30 13:46:00', 1, '2026-12-30 13:33:00', '2026-12-30 13:41:00', '{\"train\":{\"number\":\"12565\",\"name\":\"Bihar Sampark Kranti Express\",\"type\":\"Superfast Express\",\"source\":\"DBG\",\"destination\":\"NDLS\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":50,\"arrival\":\"13:40\",\"departure\":\"13:45\",\"day\":1,\"departureDay\":1,\"distance\":264.3,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T13:41:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T13:46:00+05:30\",\"delayMinutes\":1,\"stalled\":true}}', '2026-12-30 08:23:27', '2026-12-30 08:52:28'),
('2026-12-30', '13019', 'Bagh Express', 'E', '2026-12-30 15:03:00', '2026-12-30 15:08:00', 20, '2026-12-30 14:55:00', '2026-12-30 15:03:00', '{\"train\":{\"number\":\"13019\",\"name\":\"Bagh Express\",\"type\":\"Mail\\/Express\",\"source\":\"HWH\",\"destination\":\"KGM\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":169,\"arrival\":\"14:43\",\"departure\":\"14:48\",\"day\":2,\"departureDay\":2,\"distance\":738.2,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T15:03:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T15:08:00+05:30\",\"delayMinutes\":20,\"stalled\":true}}', '2026-12-30 08:23:28', '2026-12-30 08:52:29'),
('2026-12-30', '14005', 'Lichchavi Express', 'E', '2026-12-30 09:30:00', '2026-12-30 09:35:00', 0, '2026-12-30 09:22:00', '2026-12-30 09:30:00', '{\"train\":{\"number\":\"14005\",\"name\":\"Lichchavi Express\",\"type\":\"Mail\\/Express\",\"source\":\"SMI\",\"destination\":\"ANVT\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":43,\"arrival\":\"09:30\",\"departure\":\"09:35\",\"day\":1,\"departureDay\":1,\"distance\":239.4,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T09:30:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T09:35:00+05:30\",\"delayMinutes\":0,\"stalled\":false}}', '2026-12-30 08:23:24', '2026-12-30 08:52:27'),
('2026-12-30', '14006', 'Lichchavi Express', 'W', '2026-12-30 10:57:00', '2026-12-30 11:08:00', -6, '2026-12-30 11:05:00', '2026-12-30 11:13:00', '{\"train\":{\"number\":\"14006\",\"name\":\"Lichchavi Express\",\"type\":\"Mail\\/Express\",\"source\":\"ANVT\",\"destination\":\"SMI\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":147,\"arrival\":\"11:03\",\"departure\":\"11:08\",\"day\":2,\"departureDay\":2,\"distance\":956.8,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T10:57:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T11:08:00+05:30\",\"delayMinutes\":-6,\"held\":true,\"stalled\":false}}', '2026-12-30 08:23:26', '2026-12-30 08:52:27'),
('2026-12-30', '14673', 'Shaheed Express', 'E', '2026-12-30 16:05:00', '2026-12-30 16:10:00', 35, '2026-12-30 15:57:00', '2026-12-30 16:05:00', '{\"train\":{\"number\":\"14673\",\"name\":\"Shaheed Express\",\"type\":\"Mail\\/Express\",\"source\":\"JYG\",\"destination\":\"ASR\",\"runDays\":[\"mon\",\"wed\",\"thu\",\"sat\"]},\"stop\":{\"sequence\":65,\"arrival\":\"15:30\",\"departure\":\"15:35\",\"day\":1,\"departureDay\":1,\"distance\":332.2,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T16:05:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T16:10:00+05:30\",\"delayMinutes\":35,\"stalled\":true}}', '2026-12-30 08:23:29', '2026-12-30 08:52:29');
INSERT INTO `train_log` (`run_date`, `train_no`, `name`, `dir`, `expected_arr`, `expected_dep`, `delay_min`, `close_at`, `open_at`, `raw`, `first_seen`, `updated_at`) VALUES
('2026-12-30', '14674', 'Shaheed Express', 'W', '2026-12-30 14:29:00', '2026-12-30 14:45:00', -11, '2026-12-30 14:42:00', '2026-12-30 14:50:00', '{\"train\":{\"number\":\"14674\",\"name\":\"Shaheed Express\",\"type\":\"Mail\\/Express\",\"source\":\"ASR\",\"destination\":\"JYG\",\"runDays\":[\"tue\",\"thu\",\"fri\",\"sun\"]},\"stop\":{\"sequence\":197,\"arrival\":\"14:40\",\"departure\":\"14:45\",\"day\":2,\"departureDay\":2,\"distance\":1238,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T14:29:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T14:45:00+05:30\",\"delayMinutes\":-11,\"held\":true,\"stalled\":false}}', '2026-12-30 08:23:28', '2026-12-30 08:52:28'),
('2026-12-30', '15027', 'Maurya Express', 'E', '2026-12-30 13:32:00', '2026-12-30 13:37:00', 32, '2026-12-30 13:24:00', '2026-12-30 13:32:00', '{\"train\":{\"number\":\"15027\",\"name\":\"Maurya Express\",\"type\":\"Mail\\/Express\",\"source\":\"SBP\",\"destination\":\"GKP\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":203,\"arrival\":\"13:00\",\"departure\":\"13:05\",\"day\":2,\"departureDay\":2,\"distance\":1051.2,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T13:32:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T13:37:00+05:30\",\"delayMinutes\":32,\"stalled\":true}}', '2026-12-30 08:23:28', '2026-12-30 08:52:28'),
('2026-12-30', '15028', 'Maurya Express', 'W', '2026-12-30 09:56:00', '2026-12-30 10:01:00', 11, '2026-12-30 09:58:00', '2026-12-30 10:06:00', '{\"train\":{\"number\":\"15028\",\"name\":\"Maurya Express\",\"type\":\"Mail\\/Express\",\"source\":\"GKP\",\"destination\":\"SBP\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":18,\"arrival\":\"09:45\",\"departure\":\"09:50\",\"day\":1,\"departureDay\":1,\"distance\":118.6,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T09:56:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T10:01:00+05:30\",\"delayMinutes\":11,\"stalled\":false}}', '2026-12-30 08:23:24', '2026-12-30 08:52:27'),
('2026-12-30', '15077', 'Gomti Nagar Express', 'E', '2026-12-30 18:28:00', '2026-12-30 18:33:00', 118, '2026-12-30 18:20:00', '2026-12-30 18:28:00', '{\"train\":{\"number\":\"15077\",\"name\":\"Gomti Nagar Express\",\"type\":\"Mail\\/Express\",\"source\":\"KYQ\",\"destination\":\"GTNR\",\"runDays\":[\"tue\"]},\"stop\":{\"sequence\":160,\"arrival\":\"16:30\",\"departure\":\"16:35\",\"day\":2,\"departureDay\":2,\"distance\":998.5,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T18:28:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T18:33:00+05:30\",\"delayMinutes\":118,\"stalled\":true}}', '2026-12-30 08:31:51', '2026-12-30 08:52:29'),
('2026-12-30', '15203', 'Lucknow Jn. Express', 'E', '2026-12-30 02:15:00', '2026-12-30 02:20:00', 0, '2026-12-30 02:07:00', '2026-12-30 02:15:00', '{\"train\":{\"number\":\"15203\",\"name\":\"Lucknow Jn. Express\",\"type\":\"Mail\\/Express\",\"source\":\"BJU\",\"destination\":\"LJN\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":54,\"arrival\":\"02:15\",\"departure\":\"02:20\",\"day\":2,\"departureDay\":2,\"distance\":277.6,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T02:15:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T02:20:00+05:30\",\"delayMinutes\":0,\"stalled\":false}}', '2026-12-29 18:16:28', '2026-12-29 18:30:26'),
('2026-12-30', '15204', 'Barauni Express', 'W', '2026-12-30 01:21:00', '2026-12-30 01:26:00', 41, '2026-12-30 01:23:00', '2026-12-30 01:31:00', '{\"train\":{\"number\":\"15204\",\"name\":\"Barauni Express\",\"type\":\"Mail\\/Express\",\"source\":\"LJN\",\"destination\":\"BJU\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":65,\"arrival\":\"00:40\",\"departure\":\"00:45\",\"day\":2,\"departureDay\":2,\"distance\":395.7,\"isHalt\":true,\"platform\":\"2\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T01:21:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T01:26:00+05:30\",\"delayMinutes\":41,\"stalled\":false}}', '2026-12-29 17:59:16', '2026-12-29 18:30:26'),
('2026-12-30', '15565', 'Vaishali Express', 'E', '2026-12-30 14:49:00', '2026-12-30 14:54:00', 14, '2026-12-30 14:41:00', '2026-12-30 14:49:00', '{\"train\":{\"number\":\"15565\",\"name\":\"Vaishali Express\",\"type\":\"Mail\\/Express\",\"source\":\"LLP\",\"destination\":\"NDLS\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":92,\"arrival\":\"14:35\",\"departure\":\"14:40\",\"day\":1,\"departureDay\":1,\"distance\":468,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T14:49:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T14:54:00+05:30\",\"delayMinutes\":14,\"stalled\":false}}', '2026-12-30 08:23:28', '2026-12-30 08:52:28'),
('2026-12-30', '15566', 'Vaishali Express', 'W', '2026-12-30 11:08:00', '2026-12-30 11:30:00', -17, '2026-12-30 11:27:00', '2026-12-30 11:35:00', '{\"train\":{\"number\":\"15566\",\"name\":\"Vaishali Express\",\"type\":\"Mail\\/Express\",\"source\":\"NDLS\",\"destination\":\"LLP\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":143,\"arrival\":\"11:25\",\"departure\":\"11:30\",\"day\":2,\"departureDay\":2,\"distance\":904.7,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T11:08:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T11:30:00+05:30\",\"delayMinutes\":-17,\"held\":true,\"stalled\":false}}', '2026-12-30 08:23:27', '2026-12-30 08:52:27'),
('2026-12-30', '15707', 'Amrapali Express', 'E', '2026-12-30 11:44:00', '2026-12-30 11:54:00', 124, '2026-12-30 11:36:00', '2026-12-30 11:44:00', '{\"train\":{\"number\":\"15707\",\"name\":\"Amrapali Express\",\"type\":\"Mail\\/Express\",\"source\":\"KIR\",\"destination\":\"ASR\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":85,\"arrival\":\"09:40\",\"departure\":\"09:50\",\"day\":2,\"departureDay\":2,\"distance\":457.6,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T11:44:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T11:54:00+05:30\",\"delayMinutes\":124,\"stalled\":false}}', '2026-12-30 08:23:26', '2026-12-30 08:52:27'),
('2026-12-30', '15708', 'Amrapali Express', 'W', '2026-12-30 10:26:00', '2026-12-30 10:36:00', 1, '2026-12-30 10:33:00', '2026-12-30 10:41:00', '{\"train\":{\"number\":\"15708\",\"name\":\"Amrapali Express\",\"type\":\"Mail\\/Express\",\"source\":\"ASR\",\"destination\":\"KIR\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":210,\"arrival\":\"10:25\",\"departure\":\"10:35\",\"day\":2,\"departureDay\":2,\"distance\":1347.6,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T10:26:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T10:36:00+05:30\",\"delayMinutes\":1,\"stalled\":false}}', '2026-12-30 08:23:25', '2026-12-30 08:52:27'),
('2026-12-30', '15910', 'Avadh Assam Express', 'W', '2026-12-30 05:18:00', '2026-12-30 05:23:00', 188, '2026-12-30 05:20:00', '2026-12-30 05:28:00', '{\"train\":{\"number\":\"15910\",\"name\":\"Avadh Assam Express\",\"type\":\"Mail\\/Express\",\"source\":\"LGH\",\"destination\":\"DBRG\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":224,\"arrival\":\"02:10\",\"departure\":\"02:15\",\"day\":3,\"departureDay\":3,\"distance\":1499.5,\"isHalt\":true,\"platform\":\"2\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-28\",\"expectedArrivalTime\":\"2026-12-30T05:18:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T05:23:00+05:30\",\"delayMinutes\":188,\"stalled\":true}}', '2026-12-29 18:10:26', '2026-12-29 18:30:26'),
('2026-12-30', '18181', 'Tatanagar - Thawe Express', 'E', '2026-12-30 16:26:00', '2026-12-30 16:31:00', 6, '2026-12-30 16:18:00', '2026-12-30 16:26:00', '{\"train\":{\"number\":\"18181\",\"name\":\"Tatanagar - Thawe Express\",\"type\":\"Mail\\/Express\",\"source\":\"TATA\",\"destination\":\"THE\",\"runDays\":[\"mon\",\"tue\",\"thu\",\"fri\"]},\"stop\":{\"sequence\":139,\"arrival\":\"16:20\",\"departure\":\"16:25\",\"day\":2,\"departureDay\":2,\"distance\":690.4,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-29\",\"expectedArrivalTime\":\"2026-12-30T16:26:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T16:31:00+05:30\",\"delayMinutes\":6,\"stalled\":false}}', '2026-12-30 08:23:29', '2026-12-30 08:52:29'),
('2026-12-30', '18182', 'Thawe - Tatanagar Express', 'W', '2026-12-30 10:45:00', '2026-12-30 10:55:00', 0, '2026-12-30 10:52:00', '2026-12-30 11:00:00', '{\"train\":{\"number\":\"18182\",\"name\":\"Thawe - Tatanagar Express\",\"type\":\"Mail\\/Express\",\"source\":\"THE\",\"destination\":\"TATA\",\"runDays\":[\"wed\",\"thu\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":5,\"arrival\":\"10:45\",\"departure\":\"10:55\",\"day\":1,\"departureDay\":1,\"distance\":28.1,\"isHalt\":true,\"platform\":\"2\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T10:45:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T10:55:00+05:30\",\"delayMinutes\":0,\"stalled\":false}}', '2026-12-30 08:23:25', '2026-12-30 08:52:27'),
('2026-12-30', '55036', 'Gorakhpur Cantt. - Siwan Passenger', 'NONE', '2026-12-30 11:52:00', '2026-12-30 11:52:00', 97, NULL, NULL, '{\"train\":{\"number\":\"55036\",\"name\":\"Gorakhpur Cantt. - Siwan Passenger\",\"type\":\"Passenger\",\"source\":\"GKC\",\"destination\":\"SV\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":27,\"arrival\":\"10:15\",\"departure\":null,\"day\":1,\"departureDay\":1,\"distance\":161.7,\"isHalt\":true,\"platform\":\"4\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T11:52:00+05:30\",\"delayMinutes\":97,\"stalled\":false}}', '2026-12-30 08:23:27', '2026-12-30 08:52:27'),
('2026-12-30', '55037', 'Siwan - Thawe Passenger', 'NONE', '2026-12-30 12:35:00', '2026-12-30 12:35:00', 0, NULL, NULL, '{\"train\":{\"number\":\"55037\",\"name\":\"Siwan - Thawe Passenger\",\"type\":\"Passenger\",\"source\":\"SV\",\"destination\":\"THE\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":1,\"arrival\":null,\"departure\":\"12:35\",\"day\":1,\"departureDay\":1,\"distance\":0,\"isHalt\":true,\"platform\":\"4\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-30\",\"expectedDepartureTime\":\"2026-12-30T12:35:00+05:30\",\"delayMinutes\":0,\"stalled\":false}}', '2026-12-30 08:23:27', '2026-12-30 08:52:27'),
('2026-12-30', '55038', 'Thawe - Siwan Passenger', 'NONE', '2026-12-30 14:50:00', '2026-12-30 14:50:00', 0, NULL, NULL, '{\"train\":{\"number\":\"55038\",\"name\":\"Thawe - Siwan Passenger\",\"type\":\"Passenger\",\"source\":\"THE\",\"destination\":\"SV\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":5,\"arrival\":\"14:50\",\"departure\":null,\"day\":1,\"departureDay\":1,\"distance\":28.1,\"isHalt\":true,\"platform\":\"4\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T14:50:00+05:30\",\"delayMinutes\":0,\"stalled\":false}}', '2026-12-30 08:23:28', '2026-12-30 08:52:29'),
('2026-12-30', '55056', 'Gorakhpur - Chhapra Passenger', 'W', '2026-12-30 12:30:00', '2026-12-30 12:35:00', 0, '2026-12-30 12:32:00', '2026-12-30 12:40:00', '{\"train\":{\"number\":\"55056\",\"name\":\"Gorakhpur - Chhapra Passenger\",\"type\":\"Passenger\",\"source\":\"GKP\",\"destination\":\"CPR\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":18,\"arrival\":\"12:30\",\"departure\":\"12:35\",\"day\":1,\"departureDay\":1,\"distance\":118.6,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T12:30:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T12:35:00+05:30\",\"delayMinutes\":0,\"stalled\":false}}', '2026-12-30 08:23:27', '2026-12-30 08:52:27'),
('2026-12-30', '55102', 'Mau - Chhapra Kacheri Passenger', 'W', '2026-12-30 08:47:00', '2026-12-30 08:52:00', 22, '2026-12-30 08:49:00', '2026-12-30 08:57:27', '{\"train\":{\"number\":\"55102\",\"name\":\"Mau - Chhapra Kacheri Passenger\",\"type\":\"Passenger\",\"source\":\"MAU\",\"destination\":\"CI\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":18,\"arrival\":\"08:25\",\"departure\":\"08:30\",\"day\":1,\"departureDay\":1,\"distance\":116.6,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"at-station\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T08:47:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T08:52:00+05:30\",\"delayMinutes\":22,\"stalled\":false}}', '2026-12-30 08:23:24', '2026-12-30 08:52:27'),
('2026-12-30', '55105', 'Chhapra Kacheri - Thawe Passenger', 'E', '2026-12-30 09:21:00', '2026-12-30 09:26:00', 21, '2026-12-30 09:13:00', '2026-12-30 09:21:00', '{\"train\":{\"number\":\"55105\",\"name\":\"Chhapra Kacheri - Thawe Passenger\",\"type\":\"Passenger\",\"source\":\"CI\",\"destination\":\"THE\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":24,\"arrival\":\"09:00\",\"departure\":\"09:05\",\"day\":1,\"departureDay\":1,\"distance\":100,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"upcoming\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T09:21:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T09:26:00+05:30\",\"delayMinutes\":21,\"stalled\":true}}', '2026-12-30 08:23:24', '2026-12-30 08:52:27'),
('2026-12-30', '55111', 'Mashrakh - Thawe Passenger', 'E', '2026-12-30 16:45:00', '2026-12-30 16:50:00', 0, '2026-12-30 16:37:00', '2026-12-30 16:45:00', '{\"train\":{\"number\":\"55111\",\"name\":\"Mashrakh - Thawe Passenger\",\"type\":\"Passenger\",\"source\":\"MHC\",\"destination\":\"THE\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":10,\"arrival\":\"16:45\",\"departure\":\"16:50\",\"day\":1,\"departureDay\":1,\"distance\":60.1,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T16:45:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T16:50:00+05:30\",\"delayMinutes\":0,\"stalled\":false}}', '2026-12-30 08:47:49', '2026-12-30 08:52:29'),
('2026-12-30', '55112', 'Thawe - Mashrakh Passenger', 'W', '2026-12-30 11:15:00', '2026-12-30 11:20:00', 0, '2026-12-30 11:17:00', '2026-12-30 11:25:00', '{\"train\":{\"number\":\"55112\",\"name\":\"Thawe - Mashrakh Passenger\",\"type\":\"Passenger\",\"source\":\"THE\",\"destination\":\"MHC\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":5,\"arrival\":\"11:15\",\"departure\":\"11:20\",\"day\":1,\"departureDay\":1,\"distance\":28.1,\"isHalt\":true,\"platform\":\"2\"},\"live\":{\"type\":\"not-started\",\"startDate\":\"2026-12-30\",\"expectedArrivalTime\":\"2026-12-30T11:15:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T11:20:00+05:30\",\"delayMinutes\":0,\"stalled\":false}}', '2026-12-30 08:23:25', '2026-12-30 08:52:27'),
('2026-12-30', '75103', 'Chhapra - Thawe DEMU', 'E', '2026-12-30 08:04:00', '2026-12-30 08:09:17', 34, '2026-12-30 07:56:00', '2026-12-30 08:04:00', '{\"train\":{\"number\":\"75103\",\"name\":\"Chhapra - Thawe DEMU\",\"type\":\"DEMU\",\"source\":\"CPR\",\"destination\":\"THE\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":10,\"arrival\":\"07:30\",\"departure\":\"07:35\",\"day\":1,\"departureDay\":1,\"distance\":61.3,\"isHalt\":true,\"platform\":\"3\"},\"live\":{\"type\":\"departed\",\"startDate\":\"2026-12-30\",\"departedAt\":\"2026-12-30T08:09:17+05:30\",\"expectedArrivalTime\":\"2026-12-30T08:04:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T08:09:00+05:30\",\"delayMinutes\":34,\"stalled\":false}}', '2026-12-30 08:23:29', '2026-12-30 08:23:36'),
('2026-12-30', '75204', 'Panchdeori - Sonpur DEMU', 'W', '2026-12-30 08:19:00', '2026-12-30 08:24:46', 15, '2026-12-30 08:21:46', '2026-12-30 08:29:46', '{\"train\":{\"number\":\"75204\",\"name\":\"Panchdeori - Sonpur DEMU\",\"type\":\"DEMU\",\"source\":\"PCDR\",\"destination\":\"SEE\",\"runDays\":[\"mon\",\"tue\",\"wed\",\"thu\",\"fri\",\"sat\",\"sun\"]},\"stop\":{\"sequence\":9,\"arrival\":\"08:00\",\"departure\":\"08:10\",\"day\":1,\"departureDay\":1,\"distance\":49.7,\"isHalt\":true,\"platform\":\"1\"},\"live\":{\"type\":\"departed\",\"startDate\":\"2026-12-30\",\"departedAt\":\"2026-12-30T08:24:46+05:30\",\"expectedArrivalTime\":\"2026-12-30T08:19:00+05:30\",\"expectedDepartureTime\":\"2026-12-30T08:29:00+05:30\",\"delayMinutes\":15,\"stalled\":false}}', '2026-12-30 08:23:24', '2026-12-30 08:38:27');

-- --------------------------------------------------------

--
-- Table structure for table `visits`
--

CREATE TABLE `visits` (
  `sid` char(32) NOT NULL,
  `visitor` char(32) NOT NULL,
  `started` datetime NOT NULL,
  `last_seen` datetime NOT NULL,
  `seconds` int(11) NOT NULL DEFAULT 0,
  `device` varchar(10) DEFAULT NULL,
  `lang` varchar(5) DEFAULT NULL,
  `source` varchar(60) DEFAULT NULL,
  `installed` tinyint(4) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `visits`
--

INSERT INTO `visits` (`sid`, `visitor`, `started`, `last_seen`, `seconds`, `device`, `lang`, `source`, `installed`) VALUES
('084cddc32a8cb3531602571d63e348ed', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 18:14:25', '2026-12-29 18:29:45', 739, 'Computer', 'en', 'direct', 0),
('090b702224bc9bdb22e103a91fa5fc7b', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 12:37:31', '2026-12-29 12:39:13', 43, 'Computer', 'en', 'localhost', 0),
('0fdffad2b1e9bbdd813f09e7f142e2b4', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 12:27:16', '2026-12-29 12:28:45', 39, 'Computer', 'en', 'localhost', 0),
('1154f11bd9f6f2f25832690f1aabe435', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-30 09:36:28', '2026-12-30 09:36:30', 2, 'Mobile', 'en', 'direct', 0),
('16378569363bc0c5a26d005dc91e6daa', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 12:25:00', '2026-12-29 12:27:15', 30, 'Computer', 'en', 'localhost', 0),
('1853025530274e99f563a9241c0a0e67', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 10:11:25', '2026-12-29 10:14:20', 103, 'Computer', 'en', 'localhost', 0),
('19874243bb1703b6cf80afef6667503d', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 15:02:14', '2026-12-29 15:04:37', 143, 'Computer', 'en', 'localhost', 0),
('216be4f9d9706aa0d90814c533ba9430', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 13:31:44', '2026-12-29 13:54:32', 1085, 'Computer', 'en', 'localhost', 0),
('294b5850eb46d2d49a0d2324cdc7c4d8', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 11:11:51', '2026-12-29 11:15:28', 172, 'Computer', 'en', 'localhost', 0),
('29d082edad2905c1fb3c51ec6d020ee2', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 18:04:12', '2026-12-29 18:05:54', 78, 'Computer', 'en', 'direct', 0),
('2b60aa012decba7355d557b2f9b97be9', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 11:46:17', '2026-12-29 11:50:25', 228, 'Computer', 'en', 'localhost', 0),
('2c4341839f5b97a9704d4ce1f4a6301e', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 10:18:16', '2026-12-29 10:22:38', 262, 'Computer', 'en', 'localhost', 0),
('2f7e01e425a45b73ff8d00f06ed54d32', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 13:54:47', '2026-12-29 13:58:01', 134, 'Computer', 'en', 'localhost', 0),
('34b6156da139d5b567ba7a7ce28cd6e3', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 11:06:39', '2026-12-29 11:09:42', 74, 'Computer', 'en', 'localhost', 0),
('39f8be0ee71ec2df540a4bfcc0c549d0', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 10:58:39', '2026-12-29 11:06:00', 435, 'Computer', 'en', 'localhost', 0),
('3f5bb28fbd79395eddad3740b8cbffa0', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 11:50:26', '2026-12-29 12:22:59', 1665, 'Computer', 'en', 'localhost', 0),
('456f86c7624ef84e95b621a46d29ad13', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 12:50:21', '2026-12-29 12:50:26', 7, 'Computer', 'en', 'localhost', 0),
('49a4cbbc20525b35a513fd82760a0392', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 12:55:54', '2026-12-29 12:56:03', 8, 'Computer', 'en', 'localhost', 0),
('4c138158263169f38203ac7184eaf9c0', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 12:33:28', '2026-12-29 12:34:25', 7, 'Computer', 'en', 'localhost', 0),
('4c6ff1bc2958abd33aba557b15726900', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 10:34:08', '2026-12-29 10:36:35', 30, 'Mobile', 'en', 'localhost', 0),
('4f1763aec1b217acf784ccf5826c59ce', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 13:15:50', '2026-12-29 13:31:43', 733, 'Computer', 'en', 'localhost', 0),
('50bcbf691fe4ff667652ea65b1a80be2', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 11:19:52', '2026-12-29 11:25:05', 313, 'Computer', 'en', 'localhost', 0),
('5451fd8efc75549d90d0b5374939cbbb', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 13:15:11', '2026-12-29 13:15:47', 6, 'Computer', 'en', 'localhost', 0),
('5aa1c101234647a10ab3c561ed491f31', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 12:36:39', '2026-12-29 12:37:30', 11, 'Computer', 'en', 'localhost', 0),
('5eba76a968a76619f09fb62e232ef307', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 10:09:02', '2026-12-29 10:11:24', 64, 'Computer', 'en', 'localhost', 0),
('6561e50c8323527b87acceaa2ef6bd7a', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 11:06:09', '2026-12-29 11:06:39', 30, 'Computer', 'hi', 'localhost', 0),
('657377d79ed3013a3b13f27e9e39cad8', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 12:50:27', '2026-12-29 12:50:58', 31, 'Computer', 'en', 'localhost', 0),
('6c48f117495efccdaa32924fc1789755', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 12:41:44', '2026-12-29 12:43:27', 45, 'Computer', 'en', 'localhost', 0),
('74b5392d53637484fe4d183a2994cc71', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 18:04:04', '2026-12-29 18:04:11', 8, 'Computer', 'en', 'localhost', 0),
('79bf01ac9a9dc062f7a9fdbd0f6aed91', '1b93ea1d40c41a0725ae3de3d8f48149', '2026-12-29 13:23:17', '2026-12-29 13:23:29', 10, 'Computer', 'en', 'direct', 0),
('7b49655e803fce2fea2bd83954931bfa', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 12:55:49', '2026-12-29 12:55:53', 5, 'Computer', 'en', 'localhost', 0),
('7d5c188d1bbc18e14e8d44813d660129', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 12:39:13', '2026-12-29 12:41:41', 19, 'Computer', 'en', 'localhost', 0),
('7f0c14efb3b85b8a13f0462f04fd7b65', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 11:19:39', '2026-12-29 11:19:50', 6, 'Computer', 'en', 'localhost', 0),
('81bf1ee9227ef11b57bf588d592d73ef', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 11:25:06', '2026-12-29 11:33:01', 461, 'Computer', 'en', 'localhost', 0),
('842b0c44e0528940435b9a0ea8cdae5c', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 17:59:12', '2026-12-29 18:00:44', 93, 'Computer', 'en', 'localhost', 0),
('8f487ce0c8c9daaede7bd89d08c4928a', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 10:36:46', '2026-12-29 10:39:55', 16, 'Mobile', 'en', 'localhost', 0),
('94bf9d5f5bdb302ab8df9c96a4d8e2fd', '1b93ea1d40c41a0725ae3de3d8f48149', '2026-12-30 09:52:18', '2026-12-30 09:52:29', 10, 'Computer', 'en', 'direct', 0),
('973342c11932a3099fa52890472cfac2', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 13:05:05', '2026-12-29 13:14:12', 538, 'Computer', 'en', 'localhost', 0),
('9cd5bb19e55c262ab6a162c7daaa7729', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-30 08:47:36', '2026-12-30 08:47:37', 2, 'Computer', 'en', 'direct', 0),
('a34224c6c8b47982bf098930a2d5bfb8', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 10:06:46', '2026-12-29 10:08:59', 62, 'Mobile', 'en', 'localhost', 0),
('ae0d49e122ef222163e0d642c38c4286', '1b93ea1d40c41a0725ae3de3d8f48149', '2026-12-29 13:23:29', '2026-12-29 13:23:35', 6, 'Computer', 'en', 'direct', 0),
('b0f3f946c0144b2ab4882f2b578c0b96', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-30 08:47:37', '2026-12-30 08:50:28', 125, 'Computer', 'en', 'direct', 0),
('b2deaa4bb7244ce80ec8ec34961d73a1', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 12:30:48', '2026-12-29 12:30:55', 8, 'Computer', 'en', 'localhost', 0),
('b3be2ecb5f0cffde07a9f4e23af9f5c9', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 10:39:56', '2026-12-29 10:50:11', 615, 'Mobile', 'en', 'localhost', 0),
('b67e00b3ab739698118a022d352340a7', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-30 08:23:01', '2026-12-30 08:39:21', 865, 'Computer', 'en', 'direct', 0),
('b6aad8d75799e87e53395bfaa14effa6', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 11:19:37', '2026-12-29 11:19:37', 0, 'Computer', 'en', 'localhost', 0),
('b85dfcd7b9aa4dfd9bf0f70d9101d4cf', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 12:34:29', '2026-12-29 12:36:39', 32, 'Computer', 'en', 'localhost', 0),
('bf4a46ce78353ce8357fd0c7c047c6bb', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 13:54:32', '2026-12-29 13:54:32', 0, 'Computer', 'hi', 'localhost', 0),
('c914832760810ba5af7330244759048e', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 10:50:24', '2026-12-29 10:58:38', 401, 'Computer', 'en', 'localhost', 0),
('c956de088324ada102c88576669c0fd5', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 12:43:27', '2026-12-29 12:43:42', 3, 'Computer', 'en', 'localhost', 0),
('cbfe6cd9a2c6653bfbedf3ad910f2ce5', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 13:14:53', '2026-12-29 13:15:11', 10, 'Computer', 'en', 'localhost', 0),
('cf830ded931a633e30728a64a5d75132', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 14:09:49', '2026-12-29 14:15:16', 314, 'Computer', 'en', 'localhost', 0),
('d414f53e78a96322c06405c6be26a464', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 12:43:44', '2026-12-29 12:45:03', 79, 'Computer', 'en', 'localhost', 0),
('dbf31eb4ed59c180dae10a6d84398415', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 18:30:27', '2026-12-29 18:31:07', 31, 'Computer', 'en', 'direct', 0),
('dc3b8a90ec6d8f8e7644f75fa0cba3d3', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 18:29:45', '2026-12-29 18:30:27', 13, 'Computer', 'en', 'direct', 0),
('eb9e5937ada344c863bd6eb94ffedc34', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 10:04:32', '2026-12-29 10:06:45', 46, 'Mobile', 'en', 'localhost', 0),
('ebd728824dab84b5248d2693d6e28e28', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 11:33:02', '2026-12-29 11:46:15', 525, 'Computer', 'en', 'localhost', 0),
('ec31a17bf5bdf35884fe1fd5bd333e16', '1b93ea1d40c41a0725ae3de3d8f48149', '2026-12-29 13:29:38', '2026-12-29 13:30:01', 2, 'Computer', 'en', 'direct', 0),
('eddeac8c495c8a76844a28e01c7eacf9', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 12:45:03', '2026-12-29 12:47:10', 35, 'Computer', 'en', 'localhost', 0),
('f20d80d1c3a0cb284a102887407d9780', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 18:11:09', '2026-12-29 18:11:10', 2, 'Computer', 'en', 'direct', 0),
('f217c5fcfd05afde86c474a3a3db5c3c', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 13:14:12', '2026-12-29 13:14:42', 30, 'Computer', 'en', 'localhost', 0),
('f8aef363f219311623a8c7deae28c2e2', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 12:47:13', '2026-12-29 12:48:20', 66, 'Computer', 'en', 'localhost', 0),
('fc120ea8175a49d7ddb4a04bbb97aa9f', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 12:23:06', '2026-12-29 12:25:00', 33, 'Computer', 'en', 'localhost', 0),
('fccb007772c4217528b6a8a9c7e847a2', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 10:26:53', '2026-12-29 10:34:07', 348, 'Computer', 'en', 'localhost', 0),
('fe63c37de6e1e0937ae27d8bdb4a4510', '8cd5b8d2a26f7c4a282f7a04d1ea83be', '2026-12-29 10:36:39', '2026-12-29 10:36:39', 0, 'Mobile', 'en', 'localhost', 0),
('fe6d0163bc3a918974484e050c89b148', '1b93ea1d40c41a0725ae3de3d8f48149', '2026-12-30 09:52:29', '2026-12-30 09:52:39', 9, 'Computer', 'en', 'direct', 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `directions`
--
ALTER TABLE `directions`
  ADD PRIMARY KEY (`train_no`);

--
-- Indexes for table `gate_log`
--
ALTER TABLE `gate_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `at` (`at`);

--
-- Indexes for table `observations`
--
ALTER TABLE `observations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `at` (`at`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_at` (`created_at`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`k`);

--
-- Indexes for table `train_log`
--
ALTER TABLE `train_log`
  ADD PRIMARY KEY (`run_date`,`train_no`);

--
-- Indexes for table `visits`
--
ALTER TABLE `visits`
  ADD PRIMARY KEY (`sid`),
  ADD KEY `started` (`started`),
  ADD KEY `last_seen` (`last_seen`),
  ADD KEY `visitor` (`visitor`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `gate_log`
--
ALTER TABLE `gate_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=106;

--
-- AUTO_INCREMENT for table `observations`
--
ALTER TABLE `observations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

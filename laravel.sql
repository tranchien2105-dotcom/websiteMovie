-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 15, 2023 at 02:32 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.0.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `laravel`
--

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `category_id` int(11) NOT NULL,
  `category_title` text NOT NULL,
  `category_slug` text NOT NULL,
  `category_description` text NOT NULL,
  `category_position` int(11) DEFAULT NULL,
  `category_status` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`category_id`, `category_title`, `category_slug`, `category_description`, `category_position`, `category_status`, `created_at`, `updated_at`) VALUES
(2, 'Phim mới', 'phim-moi', 'Hehe', 1, 1, '2022-12-03 03:04:19', '2023-09-15 05:07:24'),
(3, 'Phim cấp 3', 'phim-moi', 'Phim', 0, 1, '2022-12-03 03:54:52', '2023-09-15 05:07:24'),
(4, 'Phim hoạt hình', 'phim-hoat-hinh', 'Phim hoạt hình', 2, 1, '2022-12-03 07:49:50', '2023-09-15 05:07:24'),
(5, 'Phim học đường', 'phim-hoc-duong', 'Bao gồm nhiều bộ phim học đường, tình cảm, lãng mạn của thầy/ cô và học trò', 3, 1, '2023-08-26 15:30:49', '2023-09-15 05:07:24');

-- --------------------------------------------------------

--
-- Table structure for table `country`
--

CREATE TABLE `country` (
  `country_id` int(11) NOT NULL,
  `country_description` text NOT NULL,
  `country_title` text NOT NULL,
  `country_slug` text DEFAULT NULL,
  `country_status` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `country`
--

INSERT INTO `country` (`country_id`, `country_description`, `country_title`, `country_slug`, `country_status`, `created_at`, `updated_at`) VALUES
(2, 'Gồm các phim tài liệu, hành động, hoạt hình, tình cảm của Việt Nam', 'Việt Nam', 'viet-nam', 1, '2022-12-03 07:14:25', '2022-12-03 07:14:25'),
(3, 'Tuyển tập các thể loại phim hành động, tình cảm, hoạt hình của Hàn Quốc', 'Hàn Quốc', 'han-quoc', 1, '2022-12-03 07:46:45', '2022-12-03 07:46:45'),
(4, 'Nhật Bản', 'Nhật Bản', 'nhat-ban', 1, '2022-12-04 16:36:23', '2022-12-04 16:36:23'),
(5, 'Trung Quốc', 'Trung Quốc', 'trung-quoc', 1, '2022-12-04 16:36:38', '2022-12-04 16:36:38'),
(6, 'Mỹ', 'Mỹ', 'my', 1, '2022-12-04 16:36:52', '2022-12-04 16:36:52'),
(7, 'Các thể loại phim tàu, biển, ghê, xuồng', 'Hồng Kông', 'hong-kong', 1, '2023-08-29 05:31:21', '2023-08-29 05:31:21');

-- --------------------------------------------------------

--
-- Table structure for table `episode`
--

CREATE TABLE `episode` (
  `episode_id` int(11) NOT NULL,
  `episode_link` text NOT NULL,
  `movie_id` int(11) NOT NULL,
  `episode` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `server` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `episode`
--

INSERT INTO `episode` (`episode_id`, `episode_link`, `movie_id`, `episode`, `created_at`, `updated_at`, `server`) VALUES
(8, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 45, 'HD', '2022-12-09 15:57:48', '2023-08-24 02:15:41', NULL),
(10, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/oKo612hrjnk\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 44, 'HD', '2022-12-10 13:45:30', '2022-12-10 13:45:30', NULL),
(11, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/H2C1bIC5S6s\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 49, '1', '2022-12-10 14:58:57', '2022-12-10 14:58:57', NULL),
(12, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/S9WM1-NVO_c\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 49, '2', '2022-12-10 14:59:25', '2022-12-10 14:59:25', NULL),
(13, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/S9WM1-NVO_c\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 48, 'HD', '2022-12-10 15:29:41', '2022-12-10 15:29:41', NULL),
(14, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/H2C1bIC5S6s\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 48, 'fullHD', '2022-12-10 15:30:16', '2022-12-10 15:30:16', NULL),
(15, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/oKo612hrjnk\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 50, 'Cam', '2022-12-10 15:49:27', '2022-12-10 15:49:27', NULL),
(16, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/eaEtpdnl3Nw\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 51, 'HDCam', '2022-12-10 15:59:52', '2022-12-10 15:59:52', NULL),
(17, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 52, '1', '2023-08-24 04:10:17', '2023-08-24 04:10:17', NULL),
(19, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 49, '3', '2023-08-24 10:24:10', '2023-08-24 10:24:10', NULL),
(20, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 53, '1', '2023-08-24 10:26:20', '2023-08-24 10:26:20', NULL),
(21, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/zimxGqejDew?si=CjFabELsKfV2a-p-\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 53, '2', '2023-08-24 10:29:41', '2023-08-24 10:29:41', NULL),
(22, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 70, '2', '2023-08-29 05:53:55', '2023-08-29 05:53:55', NULL),
(23, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 80, 'FullHD', '2023-08-30 01:45:38', '2023-08-29 19:26:59', 1),
(24, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/zimxGqejDew?si=CjFabELsKfV2a-p-\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 80, '1', '2023-09-04 01:41:42', '2023-09-04 01:41:42', 2),
(25, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 80, '1', '2023-09-04 03:08:14', '2023-09-04 03:08:14', 3),
(26, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 81, '1', '2023-09-04 03:37:53', '2023-09-04 03:37:53', 3),
(27, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 81, '2', '2023-09-04 03:38:02', '2023-09-04 03:38:02', 3),
(29, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/zimxGqejDew?si=CjFabELsKfV2a-p-\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 81, '1', '2023-09-04 03:38:44', '2023-09-04 03:38:44', 1),
(30, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 81, '2', '2023-09-04 03:38:53', '2023-09-04 03:38:53', 1),
(31, '<iframe width=\"560\" height=\"315\" src=\"https://play-02.sexapi.xyz/play/sv2/video/c3NuaS02NDctdmlldHN1Yi15ZXUtY28tYmFuLXRoYW4tY3VhLW5ndW9pLXRpbmgtYXJpbmEtaGFzaGltb3Rv\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 81, '10', '2023-09-04 03:39:02', '2023-09-04 02:59:09', 2),
(32, '<iframe width=\"560\" height=\"315\" src=\"https://hd1080.opstream2.com/share/2751fae77b24c37382cf6464173d145e\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 82, '1', '2023-09-04 05:01:41', '2023-09-04 05:01:41', 3),
(33, '<iframe width=\"560\" height=\"315\" src=\"https://playhydrax.com/?v=k-TdBGG0t\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 83, 'HD', '2023-09-04 09:45:01', '2023-09-04 02:54:30', 1),
(34, '<iframe width=\"560\" height=\"315\" src=\"https://play-02.sexapi.xyz/play/sv2/video/MjIwNjk=\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 84, '1', '2023-09-04 10:05:14', '2023-09-04 10:05:14', 2),
(35, '<iframe width=\"560\" height=\"315\" src=\"https://play-06.sexapi.xyz/play/sv2/video/MTcwMg==\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 86, '1', '2023-09-04 14:18:27', '2023-09-04 14:18:27', 1),
(36, '<iframe width=\"560\" height=\"315\" src=\"https://play-01.sexapi.xyz/play/sv2/video/MjE5Nzk=\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 87, '1', '2023-09-04 14:22:33', '2023-09-04 14:22:33', 1),
(37, '<iframe width=\"560\" height=\"315\" src=\"https://play-02.sexapi.xyz/play/sv2/video/bmd1b2kteWV1LXRvaS1iaS1kYW0tYmFuLWN1LWhpZXAtZGFt\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 88, '1', '2023-09-04 14:47:10', '2023-09-04 14:47:10', 2),
(38, '<iframe width=\"560\" height=\"315\" src=\"https://play-02.sexapi.xyz/play/sv2/video/MjQ0MTI=\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 89, '1', '2023-09-04 15:48:44', '2023-09-04 15:48:44', 3),
(39, '<iframe width=\"560\" height=\"315\" src=\"https://play-02.sexapi.xyz/play/sv2/video/MjMxMjg=\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 90, '1', '2023-09-06 17:55:04', '2023-09-06 17:55:04', 1),
(40, '<iframe width=\"560\" height=\"315\" src=\"https://play-02.sexapi.xyz/play/sv2/video/MjE1OA==\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 91, '1', '2023-09-07 10:25:10', '2023-09-07 10:25:10', 1),
(41, '<iframe width=\"560\" height=\"315\" src=\"https://play-02.sexapi.xyz/play/sv2/video/c3Npcy0wMzItZGktY2hvaS1nYWktZ2FwLW5nYXktbmd1b2ktc2VwLXhpbmgtZGVwLWN1YS1taW5o\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 92, '1', '2023-09-07 15:09:03', '2023-09-07 15:09:03', 2),
(42, '<iframe width=\"560\" height=\"315\" src=\"https://play-02.sexapi.xyz/play/sv2/video/MjUyMjc=\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 93, '1', '2023-09-13 08:13:12', '2023-09-13 08:13:12', 1),
(43, '<iframe width=\"560\" height=\"315\" src=\"https://play-02.sexapi.xyz/play/sv2/video/MjMzODU=\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 94, '1', '2023-09-13 08:24:13', '2023-09-13 08:24:13', 1),
(44, '<iframe width=\"560\" height=\"315\" src=\"https://play-02.sexapi.xyz/play/sv2/video/MjI2NTY=\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 95, '1', '2023-09-13 10:54:07', '2023-09-13 10:54:07', 2),
(45, '<iframe width=\"560\" height=\"315\" src=\"https://play-02.sexapi.xyz/play/sv2/video/ZGFzZC04MjQtbGFvLWdpYS1kYW0tdmEtdGFtLWNodXllbi10aGFuLXRodWF0\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 96, '2', '2023-09-13 16:36:14', '2023-09-13 16:36:14', 3),
(46, '<iframe width=\"560\" height=\"315\" src=\"https://play-02.sexapi.xyz/play/sv2/video/MjQwNjE=\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 97, '1', '2023-09-13 16:39:10', '2023-09-13 16:39:10', 2),
(47, '<iframe width=\"560\" height=\"315\" src=\"https://play-02.sexapi.xyz/play/sv2/video/ZnNkc3MtMzY1LWt5LW5naGktaGUtby1ub25nLXRob24tYXJpbmEtaGFzaGltb3Rv\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 98, '1', '2023-09-14 16:49:48', '2023-09-14 16:49:48', 1),
(58, '<iframe width=\'560\' height=\'315\' src=\'https://hdbo.opstream5.com/share/87de7ec757b578fbfb67cd9f99236efd \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 104, '1', '2023-09-15 08:25:08', '2023-09-15 08:25:08', 3),
(59, '<iframe width=\'560\' height=\'315\' src=\'https://hdbo.opstream5.com/share/35791a616f27612f46106ad5f152c3a3 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 104, '2', '2023-09-15 08:25:08', '2023-09-15 08:25:08', 1),
(60, '<iframe width=\'560\' height=\'315\' src=\'https://hdbo.opstream5.com/share/ac5dd1eff7e0349bfd4b10e182577707 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 104, '3', '2023-09-15 08:25:08', '2023-09-15 08:25:08', 1),
(61, '<iframe width=\'560\' height=\'315\' src=\'https://hdbo.opstream5.com/share/d94075b7e212f8e05575ba2079d4a321 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 104, '4', '2023-09-15 08:25:08', '2023-09-15 08:25:08', 1),
(62, '<iframe width=\'560\' height=\'315\' src=\'https://hdbo.opstream5.com/share/b66db79f2f2507f17b72e103e6e02beb \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 104, '5', '2023-09-15 08:25:08', '2023-09-15 08:25:08', 1),
(63, '<iframe width=\'560\' height=\'315\' src=\'https://hdbo.opstream5.com/share/47f390b53b1851ea7df6b0ecc3d02733 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 104, '6', '2023-09-15 08:25:08', '2023-09-15 08:25:08', 1),
(64, '<iframe width=\'560\' height=\'315\' src=\'https://hdbo.opstream5.com/share/c253727b5fb33bbcbab7fd7153739e03 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 104, '7', '2023-09-15 08:25:08', '2023-09-15 08:25:08', 1),
(65, '<iframe width=\'560\' height=\'315\' src=\'https://hdbo.opstream5.com/share/57de6410e68022fc3db04b5c440cd1f9 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 104, '8', '2023-09-15 08:25:08', '2023-09-15 08:25:08', 1),
(66, '<iframe width=\'560\' height=\'315\' src=\'https://hdbo.opstream5.com/share/9c082cb3963143beeb37c1bcf9ed6210 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 104, '9', '2023-09-15 08:25:08', '2023-09-15 08:25:08', 1),
(67, '<iframe width=\'560\' height=\'315\' src=\'https://hdbo.opstream5.com/share/44efa1a90546c855bbcb1fb4026d4333 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 104, '10', '2023-09-15 08:25:08', '2023-09-15 08:25:08', 1),
(68, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/993543ca441bef2395ed92533ad51f96 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 105, '1', '2023-09-15 09:43:29', '2023-09-15 09:43:29', 3),
(69, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/43829cbde6a6862b0f13133736da5c0c \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 105, '2', '2023-09-15 09:43:29', '2023-09-15 09:43:29', 1),
(70, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/4f7d9961def7929f575ad0b78fc17672 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 105, '3', '2023-09-15 09:43:29', '2023-09-15 09:43:29', 1),
(71, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/7d168049ed61786069c9849e44aa9699 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 105, '4', '2023-09-15 09:43:29', '2023-09-15 09:43:29', 1),
(72, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/baf0353461042119372ff1b4ec01cff6 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 105, '5', '2023-09-15 09:43:29', '2023-09-15 09:43:29', 1),
(73, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/7f6401a2da5927d2c2fe3b6b946a9f37 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 105, '6', '2023-09-15 09:43:29', '2023-09-15 09:43:29', 1),
(74, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/9c1905521e41acf1fcb24a248447ed22 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 105, '7', '2023-09-15 09:43:29', '2023-09-15 09:43:29', 1),
(75, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/de6ddd41822944b7a1c6f82769b53fa6 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 105, '8', '2023-09-15 09:43:29', '2023-09-15 09:43:29', 1),
(76, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/72abde3bc8e85397733b3f40f0bb3649 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 105, '9', '2023-09-15 09:43:29', '2023-09-15 09:43:29', 1),
(77, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/a727afed2900c4a8b9d5d393a691419a \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 105, '10', '2023-09-15 09:43:29', '2023-09-15 09:43:29', 1),
(78, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/86ccaeb1916edf1e0a6ef55a9165006b \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 105, '11', '2023-09-15 09:43:29', '2023-09-15 09:43:29', 1),
(79, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/de40ab56f135491a151137dacdbf5bd5 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 105, '12', '2023-09-15 09:43:29', '2023-09-15 09:43:29', 1),
(80, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/eb83113e6503dd70bd02f04ce320abb5 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 105, '13', '2023-09-15 09:43:29', '2023-09-15 09:43:29', 1),
(81, '<iframe width=\'560\' height=\'315\' src=\'https://hd1080.opstream2.com/share/8208974663db80265e9bfe7b222dcb18 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 106, 'Full', '2023-09-15 10:56:37', '2023-09-15 10:56:37', 3),
(82, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/f101b87d3b9adb48f2016bf059067ea2 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 107, 'Full', '2023-09-15 11:49:53', '2023-09-15 11:49:53', 3),
(83, '<iframe width=\'560\' height=\'315\' src=\'https://hd1080.opstream2.com/share/bc85a3f74ae51634b2ff56120742a8bf \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 108, '1', '2023-09-15 11:58:05', '2023-09-15 11:58:05', 3),
(84, '<iframe width=\'560\' height=\'315\' src=\'https://hd1080.opstream2.com/share/ad9582d61e0e515df4ee5f9f1bece798 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 108, '2', '2023-09-15 11:58:05', '2023-09-15 11:58:05', 1),
(85, '<iframe width=\'560\' height=\'315\' src=\'https://hd1080.opstream2.com/share/8f56c9b214a9d6f78296e2daf6614fb5 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 108, '3', '2023-09-15 11:58:05', '2023-09-15 11:58:05', 1),
(86, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/30cf2dddf89372cece51b60959c12320 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 108, '4', '2023-09-15 11:58:05', '2023-09-15 11:58:05', 1),
(87, '<iframe width=\'560\' height=\'315\' src=\'https://hd1080.opstream2.com/share/d7686a221f4e121ba0465eb70104efb7 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 108, '5', '2023-09-15 11:58:05', '2023-09-15 11:58:05', 1),
(88, '<iframe width=\'560\' height=\'315\' src=\'https://hd1080.opstream2.com/share/85ce3745f9ab408773e5415064f206a3 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 108, '6', '2023-09-15 11:58:05', '2023-09-15 11:58:05', 1),
(89, '<iframe width=\'560\' height=\'315\' src=\'https://hd1080.opstream2.com/share/777d507edf29d82605c3f695407c681f \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 108, '7', '2023-09-15 11:58:05', '2023-09-15 11:58:05', 1),
(90, '<iframe width=\'560\' height=\'315\' src=\'https://hd1080.opstream2.com/share/79670657ee08ce5b8227f813216417b7 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 108, '8', '2023-09-15 11:58:05', '2023-09-15 11:58:05', 1),
(91, '<iframe width=\'560\' height=\'315\' src=\'https://hd1080.opstream2.com/share/7f59f49965ea6a0f208e543c814b4e91 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 108, '9', '2023-09-15 11:58:05', '2023-09-15 11:58:05', 1),
(92, '<iframe width=\'560\' height=\'315\' src=\'https://hd1080.opstream2.com/share/572c4588735cdf3f37ebf333b8af21da \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 108, '10', '2023-09-15 11:58:06', '2023-09-15 11:58:06', 1),
(93, '<iframe width=\'560\' height=\'315\' src=\'https://hd1080.opstream2.com/share/d396b4b665a89fe161dd89d58f9dd437 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 108, '11', '2023-09-15 11:58:06', '2023-09-15 11:58:06', 1),
(94, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/1f68ae2f4862608d432b540c1303c572 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 108, '12', '2023-09-15 11:58:06', '2023-09-15 11:58:06', 1),
(95, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/d29a8d2929a392319e84dcc21046ca9d \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 108, '13', '2023-09-15 11:58:06', '2023-09-15 11:58:06', 1),
(96, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/ce3ecbaee3cc8014c4c2cba7b7106a38 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 108, '14', '2023-09-15 11:58:06', '2023-09-15 11:58:06', 1),
(97, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/fd582eb497bfc1fdf07f3e7d0e259b70 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 108, '15', '2023-09-15 11:58:06', '2023-09-15 11:58:06', 1),
(98, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/99bf3d34f474969daaee2bdb9b2428ef \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 108, '16', '2023-09-15 11:58:06', '2023-09-15 11:58:06', 1),
(99, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/3e2a61204a8c24cfcc6cb74bbac08068 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 108, '17', '2023-09-15 11:58:06', '2023-09-15 11:58:06', 1),
(100, '<iframe width=\'560\' height=\'315\' src=\'https://1080.opstream4.com/share/261f67921edd024375a9a83e9ddf6a47 \' title=\'YouTube video player\' frameborder=\'0\' allow=\'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\' allowfullscreen></iframe>', 108, '18', '2023-09-15 11:58:06', '2023-09-15 11:58:06', 1);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `genre`
--

CREATE TABLE `genre` (
  `genre_id` int(11) NOT NULL,
  `genre_title` text NOT NULL,
  `genre_slug` text DEFAULT NULL,
  `genre_description` text NOT NULL,
  `genre_status` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `genre`
--

INSERT INTO `genre` (`genre_id`, `genre_title`, `genre_slug`, `genre_description`, `genre_status`, `created_at`, `updated_at`) VALUES
(2, 'Hành Động', 'hanh-dong', 'Hành Động', 1, '2022-12-03 08:27:24', '2022-12-03 08:27:24'),
(3, 'Tâm lý', 'tam-ly', 'Tâm lý', 1, '2022-12-03 08:27:41', '2022-12-03 08:27:41'),
(4, 'Phim 18+', 'phim-18', 'Phim 18+', 1, '2022-12-04 16:37:21', '2022-12-04 16:37:21'),
(5, 'Hài hước', 'hai-huoc', 'Hài hước', 1, '2022-12-07 16:31:48', '2022-12-07 16:31:48'),
(6, 'Lãng Mạn', 'lang-man', 'Lãng Mạn', 1, '2022-12-07 16:32:01', '2022-12-07 16:32:01'),
(7, 'Viễn Tưởng', 'vien-tuong', 'Viễn Tưởng', 1, '2022-12-07 16:32:12', '2022-12-07 16:32:12'),
(8, 'Võ Thuật', 'vo-thuat', 'Võ Thuật', 1, '2022-12-07 16:32:20', '2022-12-07 16:32:20'),
(9, 'Kinh Dị', 'kinh-di', 'Kinh Dị', 1, '2022-12-07 16:32:30', '2022-12-07 16:32:30'),
(10, 'Phim slik', 'phim-slik', 'Thể loại phim lãng mạn', 1, '2023-08-29 05:24:33', '2023-08-29 05:24:33');

-- --------------------------------------------------------

--
-- Table structure for table `info`
--

CREATE TABLE `info` (
  `info_id` int(11) NOT NULL,
  `info_title` varchar(255) DEFAULT NULL,
  `info_description` text DEFAULT NULL,
  `info_logo` varchar(255) DEFAULT NULL,
  `info_copyright` text DEFAULT NULL,
  `info_email` varchar(255) DEFAULT NULL,
  `info_banner` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `info`
--

INSERT INTO `info` (`info_id`, `info_title`, `info_description`, `info_logo`, `info_copyright`, `info_email`, `info_banner`) VALUES
(1, 'Phim hay 2023 - Xem phim hay nhất', 'Phim hay 2023 - Xem phim hay nhất, phim hay trung quốc, hàn quốc, việt nam, mỹ, hong kong , chiếu rạp', 'uploads/movie/64eb19ebbae51-logo.webp', 'Bản quyền by © Minh Chien 2023', 'tranchien021@gmail.com', 0);

-- --------------------------------------------------------

--
-- Table structure for table `linkmovie`
--

CREATE TABLE `linkmovie` (
  `linkmovie_id` int(11) NOT NULL,
  `linkmovie_title` varchar(255) DEFAULT NULL,
  `linkmovie_description` varchar(255) DEFAULT NULL,
  `linkmovie_status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `linkmovie`
--

INSERT INTO `linkmovie` (`linkmovie_id`, `linkmovie_title`, `linkmovie_description`, `linkmovie_status`) VALUES
(1, 'Server Hydrax', 'Server Hydrax', 1),
(2, 'Server Vimeo', 'Server Vimeo', 1),
(3, 'Server Vip', 'Server Vip', 1);

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2014_10_12_000000_create_users_table', 1),
(6, '2014_10_12_100000_create_password_resets_table', 1),
(7, '2019_08_19_000000_create_failed_jobs_table', 1),
(8, '2019_12_14_000001_create_personal_access_tokens_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `movie`
--

CREATE TABLE `movie` (
  `movie_id` int(11) NOT NULL,
  `movie_title` text NOT NULL,
  `movie_topview` int(11) DEFAULT 0,
  `movie_en` text DEFAULT NULL,
  `movie_slug` text DEFAULT NULL,
  `movie_description` text NOT NULL,
  `movie_trailer` text DEFAULT NULL,
  `movie_status` int(11) NOT NULL,
  `movie_image` text NOT NULL,
  `sotap` varchar(255) DEFAULT '1',
  `movie_resolution` int(11) DEFAULT NULL,
  `movie_subtitle` int(11) DEFAULT NULL,
  `genre_id` int(11) NOT NULL,
  `country_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `movie_about` text DEFAULT 'phimbo',
  `movie_year` varchar(255) NOT NULL DEFAULT '2023',
  `movie_season` int(11) DEFAULT 0,
  `movie_time` text DEFAULT NULL,
  `movie_tags` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `movie_hot` int(11) DEFAULT NULL,
  `movie_count_views` int(11) NOT NULL DEFAULT 0,
  `movie_position` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `movie`
--

INSERT INTO `movie` (`movie_id`, `movie_title`, `movie_topview`, `movie_en`, `movie_slug`, `movie_description`, `movie_trailer`, `movie_status`, `movie_image`, `sotap`, `movie_resolution`, `movie_subtitle`, `genre_id`, `country_id`, `category_id`, `movie_about`, `movie_year`, `movie_season`, `movie_time`, `movie_tags`, `created_at`, `updated_at`, `movie_hot`, `movie_count_views`, `movie_position`) VALUES
(9, 'Cố gắng đón các cô gái trong ngục tối có sai không? Phần 2', 0, 'Is It Wrong to Try to Pick Up Girls in a Dungeon? Season 2', 'co-gang-don-cac-co-gai-trong-nguc-toi-co-sai-khong-phan-2', 'Orario là một thành phố khổng lồ với nhiều \"Dungeon\" - mê cung dưới lòng đất. Tại đây nhà thám hiểm Bell Cranel gặp nữ thần Steer của mình và cả hai bắt đầu một cuộc phiêu lưu mới. Nữ thần đánh dấu lại đó là \"câu chuyện của bộ tộc.\"', 'https://youtu.be/NyVYXRD1Ans', 1, 'uploads/movie/638cabfa80b46-co-gang-don-cac-co-gai-trong-nguc-toi-co-sai-khong-phan-2-54514-1-300x450.jpg', '1', 5, 0, 8, 2, 4, 'phimbo', '2022', 4, '25 phút /1 tập', NULL, '2023-08-25 07:42:44', '2023-09-14 07:20:24', 1, 0, 49),
(10, 'Anna Vietsub - HD', 0, 'Anna', 'anna-vietsub-hd', 'Phim là câu chuyện xoay quanh nhân vật Yoo Mi . Yoo Mi mắc hội chứng rối loạn nhân cách chống đối xã hội, là một bệnh nhân có thói quen nói dối và niềm tin vào thế giới hư cấu không có thật. Bắt đầu từ một lời nói dối nhỏ, cô đã nhập vai hoàn hảo vào một người khác và sống cuộc đời hoàn toàn khác.\r\n\r\nHyun Joo là một người phụ nữ sống cuộc sống của mình, giữ mình trên tất cả mọi người, đối xử với họ không tử tế cũng không ác ý. Cô có một mối quan hệ căng thẳng với Yoo Mi. Ji Hoon là chồng của Yoo Mi, người có tham vọng và định hướng tương lai. Ji Won là một tiền bối đáng tin cậy, người duy nhất mà Yoo Mi tin tưởng.', NULL, 1, 'uploads/movie/Ket_LXW1-lDxVvRmpzqnSih0JZgw2IkCGQa7720.webp', '1', 1, 0, 4, 2, 3, 'phimle', '2022', 5, '133 phút', NULL, '2023-08-25 09:46:53', '2023-09-14 07:20:24', 1, 1, 3),
(11, 'KHI EM 18', 1, 'When I\'m 18', 'khi-em-18', 'Khi Em 18 (18 Year Old Rikka Ono) kể về khoảnh khắc bước chân vào làng giải trí của thiên thần xinh đẹp sinh năm 2002 Nhật Bản Rikka Ono.', NULL, 1, 'uploads/movie/JBlkwM2jpbYqcVKIRLWt93r8v5Q4i0NgOyS5044.jpg', '1', 4, 0, 5, 4, 3, 'phimle', '2010', 15, '265 phút', NULL, '2023-08-25 09:48:12', '2023-09-14 07:20:24', 1, 5, 5),
(22, 'BLEACH: HUYẾT CHIẾN NGÀN NĂM', 2, 'Bleach: Thousand-Year Blood War (2022)', 'bleach-huyet-chien-ngan-nam', 'Bleach: Huyết Chiến Ngàn Năm kể về mối thâm thù hàng nghìn năm giữa phe Thần Chết và các Quincy sẽ được hé lộ và giải quyết hết trong một lần. Tất cả các đội trưởng sẽ ra trận, Ichigo cũng thế. Cũng qua cuộc chiến này, Ichigo biết thêm về thân phận của mình và biết được câu chuyện về người mẹ quá cố.', NULL, 1, 'uploads/movie/638e1ff4afba8-Screenshot_2022-09-11_201832.png', '1', 0, 0, 8, 4, 4, 'phimle', '2023', 0, '25 phút / tập', 'xem phim Bleach: Huyết Chiến Ngàn Năm vietsub, phim Bleach: Thousand-Year Blood War vietsub, xem Bleach: Huyết Chiến Ngàn Năm vietsub online tap 1, tap 2, tap 3, tap 4, phim Bleach: Thousand-Year Blood War ep 5, ep 6, ep 7, ep 8, ep 9, ep 10, xem Bleach: Huyết Chiến Ngàn Năm tập 11, tập 12, tập 13, tập 14, tập 15, phim Bleach: Huyết Chiến Ngàn Năm tap 16, tap 17, tap 18, tap 19, tap 20, xem phim Bleach: Huyết Chiến Ngàn Năm tập 21, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, Bleach: Huyết Chiến Ngàn Năm tap cuoi, Bleach: Thousand-Year Blood War vietsub tron bo, review Bleach: Huyết Chiến Ngàn Năm netflix, Bleach: Huyết Chiến Ngàn Năm wetv, Bleach: Huyết Chiến Ngàn Năm phimmoi, Bleach: Huyết Chiến Ngàn Năm youtube, Bleach: Huyết Chiến Ngàn Năm dongphym, Bleach: Huyết Chiến Ngàn Năm vieon, phim keeng, bilutv, biphim, hdvip, hayghe, motphim, tvhay, zingtv, fptplay, phim1080, luotphim, fimfast, dongphim, fullphim, phephim, vtvgiaitri Bleach: Huyết Chiến Ngàn Năm full, Bleach: Thousand-Year Blood War online, Bleach: Huyết Chiến Ngàn Năm Thuyết Minh, Bleach: Huyết Chiến Ngàn Năm Vietsub, Bleach: Huyết Chiến Ngàn Năm Lồng Tiếng', '2023-08-23 04:24:44', '2023-09-14 07:20:24', 1, 0, 50),
(42, 'BÍ MẬT CỦA CÔ HÀNG XÓM TRỞ THÀNH BẠN TÌNH', 0, 'Boku ni SeFri ga Dekita Riyuu Vietsub', 'bi-mat-cua-co-hang-xom-tro-thanh-ban-tinh', 'Cậu bé Anon vì một số chuyện gia đình nên phải chuyển tới căn hộ mới. Thật tình cờ khi ở bên cạnh có cô hàng xóm Hitomi vô cùng xinh đẹp và khiêu gợi. Vì biết rằng, một cô gái xinh đẹp và đã có chồng chắc chắn sẽ không bao giờ để ý tới mình. Nên Anon mỗi ngày chỉ dám ngó trộm sang ban công của cô Hitomi để xem cô ấy thay đồ. Mỗi đêm, cậu đều tưởng tượng tới hình bóng của cô Hitomi để quay tay. Cho tới một hôm bị cô Hitomi phát hiện, tưởng chừng như kèo này đi đời rồi. Thế nhưng cô ấy lại đề nghị sẽ giữ bí mật nếu Anon trở thành bạn tình của mình...', 'https://youtu.be/gg6M0AAlW7U', 1, 'uploads/movie/6391f2cd7a72b-4233Boku-ni-Sexfriend-ga-Dekita-Riyuu-Episode-2.jpg', '2', 4, 1, 6, 2, 4, 'phimbo', '2023', 0, '16 phút', 'ca,dsad,fqwf,qwqw,gwq', '2023-08-25 07:43:44', '2023-09-14 07:20:24', 1, 0, 51),
(44, 'Chồng bất lực chốn trong tủ', 0, 'IPX-292 Helpless husband', 'chong-bat-luc-chon-trong-tu', 'Hai năm trước, Momo được giới thiệu vào bộ phận của chúng tôi, tôi được chỉ định hướng dẫn cho cô ấy. Tôi đã yêu Momo ngay từ cái nhìn đầu tiên. Sau khi lấy hết can đảm, cuối cùng tôi cũng dám rủ cô ấy đi hẹn hò. Một thời gian sau tôi tỏ tình với cô ấy và không lâu sau chúng tôi kết hôn. Momo là mối tình đầu của tôi và lần đầu tiên của tôi cũng là dành cho cô ấy. Tôi đã khóc khi một người phụ nữ xinh đẹp và hoàn hảo như Momo thực sự trở thành của tôi. Nhưng đến hiện tại, vì gặp tai nạn nên tôi chỉ có thể ở nhà, Momo phải vất vả đi kiếm tiền, sự tự tin của tôi ngày càng lớn dần, liệu tôi có xứng với cô ấy? \"Kết hôn với anh em có thực sự hạnh phúc không?\" Tôi thường xuyên hỏi Momo câu đó, lần nào cô ấy cũng trả lời là tất nhiên rồi. Nhưng dạo gần đây Momo dường như có chút đó hơi khác, thường xuyên về muộn và không nghe máy. Hôm nay cũng vậy, cô ấy dành nhiều thời gian hơn để lựa đồ và trang điểm. Có lẽ... hôm nay vợ tôi sẽ bị người đàn ông khác chiếm lấy. Để biết được sự thật, tôi để máy nghe lén vào trong túi sách của Momo. Và đúng như tôi nghĩ, Momo đã đến nhà của bạn trai cũ và cả hai cùng làm tình một cách điên dại. Tôi chưa bao giờ nghe cô ấy rên rỉ dâm đãng như vậy khi làm tình với tôi. Cảm giác thất bại nhưng không hiểu sao tôi lại thấy nứng vô cùng. Đến tối, tôi quyết định nói chuyện với Momo. Tôi không trách cô ấy, tôi chỉ đơn giản là không xứng được ở bên em. Tôi quyết định cả hai nên rời xa nhau, Momo liền lao đến tôi, thể hiện khả năng tình dục vô cùng thành thạo của cô ấy khiến tôi không thể ngờ được. Dù không nói nhưng tôi biết Momo không muốn phải xa tôi. Do đó tôi quyết định sẽ cho phép Momo và tên bạn trai cũ thỏa sức làm tình với nhau nhưng phải có sự chứng kiến của tôi, vì tôi cũng cảm thấy nứng vô cùng khi nhìn vợ mình bị người khác đụ. Sau khi những giây phút thăng hoa qua đi, tôi liền tự hỏi, liệu đây có phải là những gì tôi muốn?', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/vQFEzw1pLIk\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 1, 'uploads/movie/6391f832ce714-8494Screenshot 2022-10-04 234408.png', '4', 0, 0, 4, 4, 2, 'phimle', '2023', 0, '255 phút', 'dsad,dsad,dsada', '2022-12-09 18:46:52', '2023-09-14 07:20:24', 1, 4, 33),
(45, 'Xem phim VỊ SẾP ƯỚT ÁT', 0, 'My Boss Is Very Wet', 'xem-phim-vi-sep-uot-at', 'Khi một anh nhân viên đang đi ra ngoài gặp khách hàng cùng sếp nữ của mình là Minami Kojima thì bất chợt trời đổ mưa to. Cả người anh và cô ấy đều ướt sũng. Cứ như vậy thì cả hai sẽ bị cảm lạnh nên sếp đã đề nghị trú mưa tại khách sạn gần đó. Do bị dính nước mưa nên bộ đồ công sở của cô ấy dính sát vào cơ thể làm lộ ra thân hình quyến rũ cùng chiếc áo lót tuyệt đẹp. Nhìn cô ấy ngồi trên giường như vậy làm anh nhân viên không kiềm chế được mà chiếm lấy cô ấy. Lúc đầu cô ấy cũng chống cự nhưng về sau cô ấy cũng cô ấy cũng hoà vào cuộc chơi trong suốt 3 tiếng ở lại khách sạn…', NULL, 1, 'uploads/movie/639355f701847-1745Capture.png', '2', 4, 0, 3, 4, 3, 'phimle', '2023', 0, '255 phút', 'd,dsad,sadsa,dr,wqf,qw,q', '2022-12-09 15:36:23', '2023-09-14 07:20:24', 1, 0, 6),
(46, 'MỐI TÌNH NGANG TRÁI', 0, 'Crossover Love', 'moi-tinh-ngang-trai', 'Mẹ mất sớm làm cho cha của Mikami Yua phải sống trong cảnh giường đơn chiếu chiếc không người bầu bạn. Còn Mikami Yua thì càng lớn càng giống mẹ cô. Cũng khuôn mặt đó, cũng dòng máu đó, và đặc biệt thân hình đó càng ngày càng đẹp, thậm chí có phần đẹp hơn cả mẹ cô. Nhìn mà xem, bộ ngực to lớn kia mẹ cô làm sao mà bằng. Bờ mông vừa to vừa tròn kia mẹ cô lại càng không bằng. Thủ hỏi một anh gà trống nuôi con, bị cấm dục nhiều năm như thế mỗi khi trông thấy làm sao mà chịu được. Cả Yua Mikami cũng vậy, cô chỉ quen thuộc với người đàn ông duy nhất là cha mình, nên tình cảm cô dành cho cha có phần vượt mức bình thường. Liệu mối tình ngang trái giữa cha và con gái này sẽ đi về đâu.', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/vQFEzw1pLIk\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 1, 'uploads/movie/6393729338b77-2812Capture.png', '5', 4, 0, 6, 2, 2, 'phimle', '2023', 0, '150 phút', 'dsd,dsd,sfs,gsag,sdsa', '2022-12-09 17:41:04', '2023-09-14 07:20:24', 1, 2, 31),
(47, 'CHỌN CHỊ GÁI LÀM VỢ', 0, 'Ane Yome Quartet Vietsub', 'chon-chi-gai-lam-vo', 'Một người em trai phải chọn một trong những người chị của cậu ấy làm vợ, trước kì nghỉ hè. Liệu cậu ấy sẽ chọn ai đây?', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/vQFEzw1pLIk\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 1, 'uploads/movie/63937318e05a5-3671Lovely-Day-Boku-to-Kanojo-no-Nana-Nichikan-250x350.jpg', '2', 2, 0, 6, 4, 4, 'phimle', '2023', 0, '255 phút', 'dd,a,dwf,fwqv,cxz,z', '2023-08-25 07:42:04', '2023-09-14 07:20:24', 1, 0, 53),
(48, 'NỮ ANH HÙNG SYLVIA LÊN ĐƯỜNG LÀM NHIỆM VỤ', 0, 'Renseijutsushi Colette no H na Sakusei Monogatari Vietsub', 'nu-anh-hung-sylvia-len-duong-lam-nhiem-vu', 'Colette là một dược sư mới trong thị trấn, trong lần nhận ủy thác thì bắt gặp nữ anh hùng Sylvia. Thế là hai người cùng nhau lên đường làm nhiệm vụ. Tuy nhiên, họ lại bắt gặp một con quái thú khổng lồ với con cặc to bự trên đường làm nhiệm vụ...', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/-ZeBeZpnpZ4\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 1, 'uploads/movie/63937ac5ea6d2-2943h8VJLNf.jpg', '6', 4, 0, 5, 4, 4, 'phimle', '2023', 0, '17 phút', 'dd,asd,sad,ww,qfwq,fwqv,', '2023-08-25 07:43:09', '2023-09-14 07:20:24', 1, 0, 54),
(49, '100 ĐIỀU TÔI MUỐN LÀM TRƯỚC KHI TRỞ THÀNH XÁC SỐNG', 0, 'Kanojo ga Yatsu ni Idakareta Hi Vietsub', '100-dieu-toi-muon-lam-truoc-khi-tro-thanh-xac-song', '100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống kể về một thanh niên 24 tuổi làm việc quá sức cuối cùng quyết định tận hưởng cuộc sống và lập danh sách việc muốn làm khi thây ma làn tràn khắp đất nước.', 'https://www.youtube.com/embed/I9MCAtyoq84?si=Angn01HD0POF6c6R', 1, 'uploads/movie/64c27cdf6d54a-100-dieu-toi-muon-lam-truoc-khi-tro-thanh-xac-song.jpg', '12', 0, 1, 8, 4, 4, 'phimbo', '2023', 0, '25 phút', 'xem phim 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống vietsub, phim Zom 100: Bucket List of the Dead vietsub, xem 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống vietsub online tap 1, tap 2, tap 3, tap 4, phim Zom 100: Bucket List of the Dead ep 5, ep 6, ep 7, ep 8, ep 9, ep 10, xem 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống tập 11, tập 12, tập 13, tập 14, tập 15, phim 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống tap 16, tap 17, tap 18, tap 19, tap 20, xem phim 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống tập 21, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống tap cuoi, Zom 100: Bucket List of the Dead vietsub tron bo, review 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống netflix, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống wetv, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống phimmoi, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống youtube, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống dongphym, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống vieon, phim keeng, bilutv, biphim, hdvip, hayghe, motphim, tvhay, zingtv, fptplay, phim1080, luotphim, fimfast, dongphim, fullphim, phephim, vtvgiaitri 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống full, Zom 100: Bucket List of the Dead online, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống Thuyết Minh, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống Vietsub, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống Lồng Tiếng', '2023-08-24 08:35:49', '2023-09-14 07:20:24', 1, 0, 55),
(50, 'Lại Chén Con Gái Của Đồng Đội', 0, 'Big Ass Married Woman', 'lai-chen-con-gai-cua-dong-doi', 'Chồng thường xuyên phải đi công tác vắng nhà khiến cho Yu Shinoda luôn trong trạng thái khát tình. Cô ước mong được một lần thỏa thích làm chuyện chăn gối với chồng nhưng không được. Một ngày, cô đang xài iPhone chụp ảnh tự sướng ngoài cửa thì bắt gặp cậu sinh viên Yuki mới đi học về. Xấu hổ quá, cô chạy vào nhà mà đánh rơi điện thoại. Yuki nhặt được và đem trả lại nó cho cô. Trong lúc vô tình, hai người lại cuốn lấy nhau không rời.', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/H2C1bIC5S6s\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 1, 'uploads/movie/64c27ba400b49-lai-chen-con-gai-cua-dong-doi_62185b1cd74be.jpeg', '1', 4, 0, 6, 4, 3, 'phimle', '2023', 0, '120 phút', 'đ,,a,dá,gqg,weq,gqw,xzc,', '2023-07-27 14:13:56', '2023-09-14 07:20:24', 1, 1, 17),
(51, 'Dĩnh Nhi Bị Mất Trí Nhớ', 0, 'BF-672 The neighbor\'s wife asked to chase insects for her and the end', 'dinh-nhi-bi-mat-tri-nho', 'Cô gái hàng xóm là một người vô cùng xinh đẹp. Ngay từ lần đầu tiên gặp gỡ, tôi đã bị vẻ đẹp của cô ấy hấp dẫn. Nhưng có vẻ ham muốn tình dục của người phụ nữ này vô cùng lớn. Mỗi tối tôi đều nghe thấy tiếng rên rỉ khi làm tình của cô ấy. Và sáng nào cũng có một người đàn ông lạ mặt khác nhau bước ra khỏi căn hộ bên cạnh. Dường như cô ấy cũng để ý tới tôi, liên tục đưa những bộ phận nhạy cảm của mình gần sát vào người tôi, cố tình phơi bộ ngực khổng lồ và chiếc quần lót quyến rũ của cô ấy ra trước mắt tôi! Và một ngày, bỗng dưng cô ấy tỏ vẻ hoảng sợ và nhờ tôi qua nhà để giúp đuổi côn trùng. Con trùng thì không thấy mà chỉ thấy cô ấy cố tình làm lộ quần lót ra trước mặt tôi! Con cặc của tôi nhanh chóng cương cứng lên và không để vụt mất cơ hội này, cô ấy liền cởi quần của tôi ra và bú cặc cho tôi! Dường như con cặc của tôi đúng hợp với khẩu vị của cô ấy. Nhưng ngày sau, tôi liên tục bị cô ấy quyến rũ hết lần này tới lần khác. Và khi tôi không thể kiềm chế được trước vẻ đẹp hoàn mỹ của cô hàng xóm, những ngày tháng bị vắt kiệt tinh trùng của tôi bắt đầu...', 'https://www.youtube.com/embed/eaEtpdnl3Nw', 1, 'uploads/movie/64c27ac6354b8-dinh-nhi-bi-mat-tri-nho_62185bf7e8347.jpeg', '1', 4, 0, 4, 4, 3, 'phimle', '2023', 0, '255 phút', 'd,sdsa,gwqg,qewq,wq,xz,xzcsacs,dsa,', '2023-07-27 14:10:14', '2023-09-14 07:20:24', 1, 0, 13),
(52, '1LDK + JK Ikinari Doukyo', 0, '1LDK + JK Ikinari Doukyo', '1ldk-jk-ikinari-doukyo', 'Akane Misaki has decided to start living alone. She feels a sense of discomfort due to the abundance of her belongings in her small room, but she thinks it’s because of the small space and starts to unpack her clothes. After a while, the door opens, and an unfamiliar man appears. The man’s name is Ken Hazama; according to the landlord, due to a contract mistake, they ended up in the same room. The next vacancy is a week later, so until then, Akane and Hazama will have to share the room. 1LDK + JK Ikinari Doukyo? Micchaku!? Hatsu Ecchi!!? Episode 1\r\n\r\nAlthough it’s an unfavorable situation for Akane, the first day passes without significant issues, and they welcome the night. As it turns out, the two of them have to share one futon to sleep. Akane, facing an unusual situation, has trouble falling asleep. The alluring voice coming from the next room is unmistakably that of someone having an intimate moment, even inexperienced Akane realizes this. As she continues to listen to the voice, Akane’s hand, despite Hazama sleeping next to her, reaches her own lower body.', 'https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g', 1, 'uploads/movie/64e6d738efd4d-1LDK-JK-Ikinari-Doukyo-Micchaku-Hatsu-Ecchi-Episode-1.jpg', '10', 4, 0, 8, 4, 4, 'phimbo', '2000', 0, '25 phút', 'Breasts Censored Deflowering Manga Masturbation Nudity Pornography', '2023-08-25 08:21:01', '2023-09-14 07:20:24', 1, 0, 56),
(53, 'Anehame: Không đời nào chồng tôi có thật', 0, 'Anehame: Ore no Hatsukoi ga Jisshi na Wake ga Nai', 'anehame-khong-doi-nao-chong-toi-co-that', 'A beautiful girl who earns pocket money by inviting her with a brand uniform on the show card!\r\nNamaiki virgin who is punished just because she has a friend who is a serious girl who usually works for such a daddy activity!\r\nA new brand beautiful girl’s daddy active girl is scooped up with an uncle stick !!\r\nBehind the face for adults who are serious honor students, skillfully invite them to earn pocket money!\r\nDaddy who has a daughter in the rough earning of beautiful girls from assistance to support is mourning and angry!\r\nDirty limbs and greedy show off the beauty virgin brand of the bill user forcibly defeated!\r\n[nur]パパ喝ッ！ ～生イキ濯ぐ恥貝の膜開け～', 'https://www.youtube.com/embed/zimxGqejDew?si=AgU3gji6vuUmDwvV', 1, 'uploads/movie/64e6ffef3de39-2668141.jpg', '10', 4, 0, 4, 4, 4, 'phimbo', '2023', 0, '100', 'LARGE BREASTS Novel Nudity', '2023-08-24 10:28:05', '2023-09-14 07:20:24', 1, 0, 57),
(54, 'Tiếng sét ái tình với anh thợ chụp ảnh', 0, 'ADN-212', 'tieng-set-ai-tinh-voi-anh-tho-chup-anh', 'ADN-212 tiếng sét ái tình với anh thợ chụp ảnh', NULL, 1, 'uploads/movie/64e74b86bb66e-bcOMaz_CKjrnZUXQe8HugpJ4q9oxkTRB5w7.jpg', '1', 2, 0, 6, 4, 3, 'phimle', '2000', 0, '2 Tiếng', 'ADN-212 tiếng sét ái tình với anh thợ chụp ảnh', '2023-08-27 02:44:27', '2023-09-14 07:20:24', 1, 5005274, 7),
(55, 'Cô hàng xóm đã có chồng và những cậu sinh viên cạnh bên', 0, 'The neighbor has a husband and the students next to her', 'co-hang-xom-da-co-chong-va-nhung-cau-sinh-vien-canh-ben', 'Nhân vật chính là một sinh viên đại học sống một cuộc sống không có ước mơ hay hy vọng. Khi một ngày nọ, một phụ nữ xinh đẹp chuyển đến sống bên cạnh, và tình cờ là cô ấy luôn hứng tình.', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 1, 'uploads/movie/64e74d86d7fd4-SEGXLton0zYsmWev5uCQg4AyP7-r6cVZkHR.jpg', '1', 0, 0, 2, 4, 2, 'phimle', '2023', 0, '2 Tiếng', 'Tsumugi Akari', '2023-08-24 12:31:02', '2023-09-14 07:20:24', 1, 0, 32),
(56, 'Tham gia vào đoàn làm phim', 0, 'Join the film crew', 'tham-gia-vao-doan-lam-phim', 'Phỏng vấn em gái xinh muốn tham gia vào đoàn làm phim', 'https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g', 1, 'uploads/movie/64e74dfc08679-kRxv2C8iwPQya6L3ofrBEIlnKTpGhO74j-A.jpg', '1', 0, 0, 2, 4, 3, 'phimle', '2023', 0, '2 Tiếng 3 phút', 'Đi Làm, Diễn viên', '2023-08-24 12:33:00', '2023-09-14 07:20:24', 1, 0, 8),
(57, 'Em thu ngân cực trắng trẻo', 0, 'I\'m a very white cashier', 'em-thu-ngan-cuc-trang-treo', 'Lần đầu ra mắt phim của em Kanon Ibuki. Hiện đang làm nhân viên thu ngân của cửa hàng quần áo siêu dễ thương với bộ ngực khủng và làn da trắng đẹp.', '...', 1, 'uploads/movie/64e74fedca22d-KdcWsX6mGzAlajPpLu-b89kBMrVIf720DN3.jpg', '1', 0, 0, 4, 4, 2, 'phimle', '2023', 0, '2 Tiếng 45 phút', 'Gái Xinh Debut', '2023-08-25 09:47:17', '2023-09-14 07:20:24', 1, 3, 30),
(58, 'Mối tình cô và trò', 0, 'Her and her relationship', 'mói-tình-co-và-trò', 'Một cơn bão rất lớn đổ bộ vào Nhật Bản, trường của Yua luôn đưa ra quyết định chậm trễ và vẫn học bình thường. Do đợi chồng tới đón nên Yua đã ở lại trường tới muộn, đang định trở về thì Uchida, học sinh của cô đội mưa trở lại trường do các tuyến tàu điện bị ngừng hoạt động. Vì là một giáo viên nên Yua có trách nhiệm phải quan tâm tới học sinh của mình. Cô đưa quần áo khác cho Uchida thay và \"vô tình\" cô đã trông thấy cơ thể lực lưỡng, đầy cơ bắp của cậu khiến cô nóng lên... Yua luôn có tình cảm với Uchida nhưng đến tận lúc này cô mới thể hiện ra cảm xúc thật của mình...!!!', '...', 1, 'uploads/movie/64e750e88ae7b-zTE21IoJbv0URKBNaFMrH_86um4xSYhcn9p.jpg', '1', 0, 0, 2, 4, 2, 'phimle', '2023', 0, '2 Tiếng 3 phút', 'Cô giáo', '2023-08-24 12:45:28', '2023-09-14 07:20:24', 1, 0, 34),
(59, 'Người mẫu nhật bản', 0, 'Idol Japan', 'nguoi-mau-nhat-ban', 'Người mẫu thế giới', 'https://www.youtube.com/embed/zimxGqejDew?si=AgU3gji6vuUmDwvV', 1, 'uploads/movie/64e86f6a14130-nXHyrG0RP5-CAUxOWpZNKDeoS47M6FTEIQd.webp', '1', 0, 0, 4, 4, 3, 'phimle', '2023', 0, '2 Tiếng 3 phút', 'aaaaa', '2023-08-25 09:07:54', '2023-09-14 07:20:24', 1, 2, 9),
(60, 'Không kiềm chế được trước cô đồng nghiệp', 0, 'Can\'t hold back in front of her colleague', 'khong-kiem-che-duoc-truoc-co-dong-nghiep', 'Tôi đã đưa một đồng nghiệp về chỗ của tôi sau khi cô ấy đã hơi quá tay trong bữa tiệc mừng năm mới của chúng tôi. Tôi đề nghị cô ấy đi tắm và thay quần áo, nhưng khi tôi nhận thấy cô ấy không mặc đồ lót... Tôi đã không thể kiềm chế bản thân và chúng tôi quấn lấy nhau.', 'https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g', 1, 'uploads/movie/56pfcBP8vKIsCxWu3Rdm7F4ti9QaDlJ2ZyU8063.webp', '1', 0, 0, 4, 4, 2, 'phimle', '2011', 0, '2 Tiếng 45 phút', 'Hoa hậu', '2023-08-25 09:47:34', '2023-09-14 07:20:24', 1, 4, 35),
(61, 'Nữ sinh ngây thơ đi xin việc bị chủ nhà dụ dỗ', 0, 'Innocent female student who applied for a job was seduced by her landlord', 'nu-sinh-ngay-tho-di-xin-viec-bi-chu-nha-du-do', 'Vừa tốt nghiệp đại học, Emiri Suzuhara đã quyết định tìm kiếm một công việc để có thể ổn định cuộc sống và chăm lo cho bản thân. May thay cô đã tìm được một công việc rất phù hợp với ngoại hình của mình- một khuôn mặt cực kì xinh đẹp và body nuột nà không kém gì những cô người mẫu, đó là nghề diễn viễn. Sau một khoảng thời gian nộp hồ sơ xin việc thì cuối cùng nhà tuyển dụng cũng hẹn gặp mặt cô. Nhận thấy cô quá “ngon” so với trí tưởng tượng, anh ta đã đưa ra một gợi ý rằng cô nên theo anh ta về nhà riêng để trao đổi công việc được thuận tiện hơn. Vì quá ngây thơ nên cô một mực tin theo cho đến khi mọi việc đi quá ngoài tầm kiểm soát thì lúc này cô hối hận cũng đã muộn. Tại đây, hắn đã giở trò đồi bại cưỡng hiếp cô, vì quá yếu ớt nên cô không thể nào kháng cự được với tên lưu manh lực lưỡng kia được. Thì ra tuyển dụng nhân viên chỉ là bề nổi của công ty này, ẩn sâu bên trong chính là những tên háo sắc khốn nạn đang nhăm nhe lừa đảo hiếp dâm những cô gái xinh đẹp.', '...', 1, 'uploads/movie/64e871c2a1cd9-rApGoZl87SKB2YhjwecankXvLE-IyixFdqO.jpg', '1', 0, 0, 4, 4, 3, 'phimle', '2023', 0, '2 Tiếng 44vphút', 'aaaa', '2023-08-25 09:17:54', '2023-09-14 07:20:24', 1, 0, 10),
(62, 'Cậu con rể làm mẹ vợ có bầu trong chuyến đi du lịch', 0, 'The son-in-law became a pregnant mother-in-law during a trip', 'cau-con-re-lam-me-vo-co-bau-trong-chuyen-di-du-lich', 'Bố vợ vì muốn mau gặp cháu ngoại nên muốn Ken cố gắng kiềm chế một tháng, tận dụng chuyến du lịch suối nước nóng cùng gia đình để cùng vợ có một đứa con. Nhưng khi đến nơi, vợ của cậu lại không chịu dù Ken có cầu xin như thế nào đi chăng nữa. Đang đi qua nhà tắm thì Ken nhìn thấy mẹ vợ, cơ thể tuyệt đẹp của cậu cộng thêm cơn nứng đã khiến Ken mất trí. Cậu lao vào ôm lấy mẹ, xả hết toàn bộ tinh trùng tích lũy được cả tháng nay vào trong lồn của mẹ vợ! Vì chồng đã lớn tuổi nên Kanna từ lâu cũng không được thỏa mãn chuyện tình dục. Khả năng tình dục của Ken lại vô cùng siêu việt, cậu đụ cô không ngừng nghỉ, mỗi cú nhấp của cậu khiến cô như lên chín tầng mây. Và rồi, trong suốt khoảng thời gian ở đây, hai người liên tục lén lút đụ nhau, cơ thể gần như không bao giờ tách rời. Đến khi trở về, cháu ngoại chưa thấy nhưng bố vợ lại nhận thêm được một đứa con...', '...', 1, 'uploads/movie/64e872168bf12-Pb2Dwx4QN-ME9XefOFqphrcTnL8y6YBRvCi.jpg', '1', 0, 0, 2, 4, 2, 'phimbo', '2023', 0, '2 Tiếng 45 phút', 'aaaaa', '2023-08-25 09:19:18', '2023-09-14 07:20:24', 1, 1, 36),
(63, 'Khi tôi về quê thăm người thân', 0, 'when I visit my family', 'khi-toi-ve-que-tham-nguoi-than', 'Chàng trai này trở về thăm quê hương sau 10 năm vắng bóng. Tại đây, anh cũng gặp lại người bạn cũ Tanaka Nene. Và người ta cũng nhận thấy rằng cô ấy rất khiêu gợi.', '...', 1, 'uploads/movie/64e9bb493875f-COFvyuBfWEDprm2lUL3hSztqYgnwAkcZej6.webp', '1', 4, 0, 4, 4, 2, 'phimle', '2011', 0, '2 Tiếng', '....', '2023-08-27 02:44:18', '2023-09-14 07:20:24', 1, 1, 37),
(64, '2 Chị em', 0, 'Sister', '2-chi-em', '...', '...', 1, 'uploads/movie/64e9bcbe9ce11-3457320519163_1176100823015669_2318245780709492052_n-ink.jpeg', '1', 1, 1, 5, 4, 4, 'phimbo', '2007', 0, '25 phút', '...', '2023-08-27 02:44:07', '2023-09-14 07:20:24', 1, 2, 58),
(65, 'Em nữ sinh lả lơi đễ thương', 0, 'Cute and lazy schoolgirl', 'em-nu-sinh-la-loi-de-thuong', 'IPX-607 Hey. Do You Have Sex? Mechakawa Uniform Beautiful Girl And Pakopako School Sexual Activity. Amatsuka Amu là một cô nữ sinh xinh đẹp đang ở độ tuổi sung mãn nhấn của con gái. Tuy nhiên vì chỉ mãi học nên năng lượng ham muốn trong Amatsuka rất dồi dào, cô luôn muốn được giải phóng nó mỗi ngày . Thế nhưng gia đình cô bé lại quá khắt khe nên không cho cô bé có người yêu . Vậy là Amatsuka đã nghĩ ra một cách để có thể thoả mãn được bản thân đó là giả vờ học thêm cùng cậu lớp trưởng may mắn để... Có những hôm cô bé còn nhờ thầy dạy kèm bộ môn sinh lý, thậm chí cô còn 1 mình sau giờ học để cùng bác lao công tốt bụng... .', '...', 1, 'uploads/movie/64ea1ecb7dd2b-WxubyDekEUQO4917lpcaY5dJtLg26sIq-0R.webp', '1', 0, 0, 4, 4, 5, 'phimle', '2004', 0, '2 Tiếng 45 phút', '...', '2023-08-27 02:43:54', '2023-09-14 07:20:24', 1, 1, 22),
(66, 'Cô làm tim em tan chảy', 0, 'You make my heart melt', 'co-lam-tim-em-tan-chay', 'PX-247 Kiss Me Deeply Till I Melt. A Beautiful Female Teacher is Sloppy, Wet, Kisses And Her Class On Seduction. Nanami Misaki là một cô giáo trẻ vô cùng xinh đẹp và dễ thương. Nanami rất gần giũ với mọi học trò mà cô dạy. Dù mới ra trường những kỹ năng của Nanami thì vô cùng toàn diện, hiếm có tiếc học nào mà các cậu nam sinh không chăm chú lắng nghe Nanami giảng, không biết họ đang tập trung vào bài giảng hay là cái cơ thể vô cùng quyến rũ của cô giáo Nanami . Không chỉ dừng lại ở đó Nanami còn rất quan tâm đến mọi hoạt động tâm sinh lý của các cậu nam sinh đang ở tuổi mới lớn, đang đối mặt với vô vàng sự cám dỗ ngoài kia, liệu rằng Nanami sẽ giúp đỡ các cậu nam sinh của mình như thế nào đây .', '...', 1, 'uploads/movie/64ea1fbf4b2c4-901xigw4b6v-7rVWRFYcIXUJeAfNl5_EuC8.webp', '3', 3, 1, 4, 4, 5, 'phimbo', '2008', 0, '2 Tiếng 3 phút', '...', '2023-08-27 02:43:42', '2023-09-14 07:20:24', 1, 0, 23),
(67, 'CHUYỆN CẤM DỤC', 0, 'Forbidden Sex Story', 'chuyen-cam-duc', 'Phát hiện chồng ngoại tình, cô chị dâu Riho Fujimori đã bỏ nhà và tới nhà người em ở nhờ. Trong thời gian này vợ của người em liền cấm dục ông chồng của mình vì sợ ảnh hưởng đến chị dâu. Thế nhưng cô chị dâu dường như không biết ý nên cứ ở lỳ hơn tháng trời. Đã thế còn mặc những bộ đồ mỏng manh, không hề có đồ lót khiến ông em dần chạm tới giới hạn của sức chịu đựng. Và nhân lúc vợ vắng nhà, ông em và chị cùng uống rượu, hơi rượu khiến ông em không thể kiềm chế được nữa mà lao tới chị, giải phóng toàn bộ sự bức bối mà cả tháng nay phải chịu đựng.', '...', 1, 'uploads/movie/64eb26a9dd18f-37Capture.png', '1', 0, 0, 2, 4, 3, 'phimle', '2000', 0, '150 phút', '...', '2023-08-27 10:34:17', '2023-09-14 07:20:24', 1, 7659, 11),
(68, 'VỢ TÔI ĐI HỌC BƠI', 0, 'My Wife Takes Swimming Lessons', 'vo-toi-di-hoc-boi', 'Nao và chồng đã kết hôn được vài năm. Chồng cô ngày càng lạnh nhạt và ít quan tâm tới cô hơn hồi mới cưới. Nao cảm thấy vô cùng cô đơn khi chồng cô dường như ngày càng xa cách cô. Sắp tới là sinh nhật chồng cô, Nao muốn nhờ dịp này để quan hệ vợ chồng hai người trở nên tốt hơn. Vì muốn được đẹp nhất vào ngày hôm đó, Nao đã đến lớp dạy bơi trên tờ quảng cáo. Nao dần bị thu hút bởi sự tốt bụng, quan tâm của anh HLV dạy bơi đẹp trai của cô. Khi chồng cô luôn xa lánh cô, thậm chí bữa tối chúc mừng sinh nhật mà cô dành cho anh mà anh cũng không đến. Quá thất vọng, Nao tìm đến HLV dạy bơi của cô, người duy nhất có thể sưởi ấm con tim cô lúc này…', '...', 1, 'uploads/movie/64eb272e30263-9734Capture.png', '1', 2, 1, 3, 4, 3, 'phimle', '2016', 16, '200 phút', '...', '2023-08-27 10:36:30', '2023-09-14 07:20:24', 1, 99996, 12),
(69, 'Cô gái mới lớn', 0, 'Sexy girl', 'co-gai-moi-lon', 'MIDV-153 Summer of being lasciviously fucked by my niece who grew up to be a sassy little bitch covered in sweat Rikka Ono. Hè này tôi lên nhà ông anh trai chơi vài tuần tuy nhiên lại trúng ngay dịp anh ấy đi công tác, ở nhà chỉ còn mỗi tôi và đứa cháu gái mới lớn Rikka. Thật sự là sau vài năm không gặp mà  Rikka dạo này trông xinh xắn đáng yêu và ra dáng thiếu nữ thật rồi . Tuy nhiên con bé con rất trẻ con và tinh nghịch, thế là 2 tuần tôi phải làm nhiệm vụ chăm sóc Rikka chứ không được đi chơi đâu cả . Tôi cứ nghĩ rằng chuyện này sẽ đơn giản tuy nhiên ngay sau khi anh trai tôi đi công tác Rikka đã bắt đầu lộ rõ bản chất của một cô tiểu dâm nữ . Tôi thật sự không thể nào tin được rằng chuyện này lại xảy ra với mình các ông ạ .', '...', 1, 'uploads/movie/64eb288a5de3f-WLbEoCF_1e7gdHVlxns-4mKUfBO2rzA53QM.webp', '5', 2, 1, 2, 4, 2, 'phimbo', '2003', 0, '2 Tiếng 45 phút', '...', '2023-08-27 10:42:18', '2023-09-14 07:20:24', 1, 14600, 38),
(70, 'Liên tục bị sếp của chồng', 0, 'Constantly being bullied by her husband\'s boss', 'lien-tuc-bi-sep', 'Liên tục bị sếp của chồng làm tình – Nanase Asahina', '...', 1, 'uploads/movie/64ecc8d9ed9da-cqmPrwKWJ3TC_I7RX8paOQViuZFsjSgE-bo.webp', '2', 4, 0, 4, 4, 2, 'phimbo', '2004', 0, '2 Tiếng 3 phút', '...', '2023-08-29 05:43:44', '2023-09-14 07:20:24', 1, 87398, 39),
(71, 'Cho cô giáo chủ nhiệm uống thuốc', 0, 'Give the homeroom teacher medicine', 'cho-co-giao-chu-nhiem-uong-thuoc', 'Đáng ra không phải như thế này…” Tôi đang sống một cuộc sống viên mãn với tư cách là một giáo viên, và tôi được học sinh yêu mến đến nỗi tình cảm đó hóa thành tình yêu …tôi đã nhũ rằng đừng yêu một sinh viên! nhưng mọi chuyện không được như cô muốn, anh sinh viên đó đã quá yêu cô nên đã bỏ thuốc', '...', 1, 'uploads/movie/64ed97a55c1c3-G8S5KjaPAftCcDERTi-wl0hXW4zo6ZpqUkn.webp', NULL, 4, 1, 3, 4, 5, 'phimbo', '2003', 0, '2 Tiếng 45 phút', 'Cô giáo', '2023-08-29 07:00:53', '2023-09-14 07:20:24', 1, 8808, 24),
(72, 'Gái cực dễ thương nhìn là muốn', 0, 'Very cute girl, I want to look at it', 'gai-cuc-de-thuong-nhin-la-muon', 'IPZ-964 Trained Idle Neck Strangled!Tide Blows!Continuous Spanking!Nipple Twists!Breakup Torn! Minami Aizawa bé này thì mình cũng đã update 2 bộ khá hay rồi, hôm nay bộ này tuy không có nội dung gì đặc biệt ngoài cảnh chịch nhau bao gồm rất nhiều cung bật cảm xúc từ solo, nhẹ nhàng, hiếp đến tập thể với nhiều tư thế rất đáng học hỏi... Các đồng dâm hãy cùng thưởng thức nhé, chúc vui', '...', 1, 'uploads/movie/64ed987e71148-FVluhH250-tpxC3WNZR9SeEmOwoy_TID4KJ.webp', '3', 1, 0, 4, 4, 2, 'phimle', '2002', 0, '2 Tiếng 3 phút', 'Cô gái', '2023-08-29 07:04:30', '2023-09-14 07:20:24', 1, 94247, 40),
(73, 'Sung sướng tột độ với em nhân viên massage', 0, 'Extremely happy with the massage staff', 'sung-suong-tot-do-voi-em-nhan-vien-massage', 'Sung sướng tột độ với em nhân viên massage Nonoura Non', '...', 1, 'uploads/movie/64ed9c57b4b9d-6lR_kc34IrnPxYgUuCtSbZzhEDj-GQvXOTq.webp', '1', 2, 1, 5, 4, 2, 'phimbo', '2023', 2, '2 Tiếng', '...', '2023-08-29 07:20:55', '2023-09-14 07:20:24', 1, 70051, 41),
(74, 'Khi mái đã chịu trống', 0, 'When the roof is empty', 'khi-mai-da-chiu-trong', 'NIMA-008 Fitch, The Most Nut-Busting Adult Comics Out There, Faithfully Recreated On Screen! (Sad News) This MILF Kept Her Career Too Late And Now She’s Desperately Trying To Get Pregnant. Haruna Kawakita là một nữ giám đốc đã ngoài 30 vì mãi đam mê với công việc nên cô vẫn chưa có chồng. Cũng bởi vì vậy mà cô thường bị mọi người trong công ty trêu đùa . Trong công ty của Haruna có một anh chàng nọ, vì xấu xí và chậm chạp nên cậu ta thường xuyên bị Haruna mắng, thế nhưng trớ trêu thay vì thường xuyên tiếp xúc với nhau nên Haruna dần dần nảy sinh tình cảm với anh chàng kia . Trong một buổi tối nọ Haruna lấy cớ công chuyện đã rủ anh nhân viên đi nhậu thế rồi chuyện gì đến cũng đã đến. Trong cơn say cả 2 đã không thể làm chủ được bản thân nên họ đã đụ nhau trong khách sạn cả đêm hôm ấy . Kể từ buổi tối định mệnh đấy Haruna đã cảm nhận được hương vị tình yêu và sự sung sướng mà anh nhân viên kia mang đến nên cô đã quyết định cưới anh ta làm chồng.', '...', 1, 'uploads/movie/64ed9d189d42c-HNZCEs8-etGpnbJ6jv7USLckg0YDPr1iVOz.jpg', '2', 2, 1, 2, 4, 2, 'phimbo', '2023', 0, '2 Tiếng 3 phút', '...', '2023-08-29 07:24:08', '2023-09-14 07:20:24', 1, 7790, 42),
(75, 'Trải nghiệm cực hứng tình trước sắc đẹp', 0, 'Experiencing ecstasy before beauty', 'trai-nghiem-cuc-hung-tinh-truoc-sac-dep', 'Trải nghiệm cực hứng tình trước sắc đẹp', '...', 1, 'uploads/movie/64eded6da4c55-7rU_wkEGyHPDf2LtiYpNJ5zs-XjqevRTdAg.webp', '1', 0, 0, 3, 4, 2, 'phimbo', '2023', 0, '2 Tiếng 48 phút', '...', '2023-08-29 13:06:53', '2023-09-14 07:20:24', 1, 84519, 43),
(76, 'Cô bạn gái tuổi teen', 0, 'Teen girlfriend', 'co-ban-gai-tuoi-teen', 'Cô bạn gái tuổi teen', '...', 1, 'uploads/movie/64ededead29b0-XjYucOyEVW3TI9gfxk75NhPzDoSdBa24pJG.jpg', '1', 4, 1, 2, 4, 2, 'phimbo', '2023', 0, '2 Tiếng 45 phút', 'Cô bạn gái tuổi teen', '2023-08-29 13:08:58', '2023-09-14 07:20:24', 1, 130, 44),
(77, 'Cô bạn gái chỉ tôi làm tình - Miru', 0, 'Miru - Miru', 'co-ban-gai-chi-toi-lam-tinh-miru', 'Khi quan hệ với cô ấy! Bạn Gái Cho Tôi Biết Cách Xuất Tinh Mỗi Lần, Bao Nhiêu Tinh và Khi Nào Xuất Tinh. miru', '...', 1, 'uploads/movie/64edeeaf012e4-B0MwN9IROySqQE12lPXCxYfKJnWp34D6UTg.jpg', '1', 5, 1, 2, 4, 2, 'phimbo', '2023', 0, '2 Tiếng 44 phút', '...', '2023-08-29 13:12:15', '2023-09-14 07:20:24', 1, 94855, 45),
(78, 'Cô sếp dâm gạ tình cậu nhân viên đẹp trai mới vào làm', 0, 'The lewd boss sexually assaulted the handsome new employee', 'co-sep-dam-ga-tinh-cau-nhan-vien-dep-trai-moi-vao-lam', 'Một cô gái đẩy tôi vào những công việc lặt vặt rắc rối là một phần thưởng tuyệt vời của panchira, các cô gái ấy điều có cách thưởng vô cùng tuyệt vời, cô cho nhìn ngắm thân thể của cô ấy, từ ngực tới mông và ngay cả âm hộ cũng cho sờ và cuối cùng cho quan hệ tình dục', '...', 1, 'uploads/movie/ADj9rYk-W5iyF3fG6O0sm_nZbLvHKE4UCeX7164.jpg', '1', 1, 1, 2, 4, 2, 'phimle', '2016', 0, '2 Tiếng 45 phút', 'Gái XinhĐi Làm', '2023-08-29 13:28:23', '2023-09-14 07:20:24', 1, 52976, 47),
(79, 'Cô nàng dâm đãng tự lên kế hoạch làm tình cho bản thân', 0, 'The lewd girl plans her own lovemaking', 'co-nang-dam-dang-tu-len-ke-hoach-lam-tinh-cho-ban-than', 'Cô nàng dâm đãng tự lên kế hoạch làm tình cho bản thân Miru: Miru đã lâu không đi đóng phim sex và em nó đã quay trở lại với sự nứng lol không hề nhẹ. Em nó được đặt cách tự làm kịch bản, tự diễn theo cảm hứng của mình, vì thê bộ phim cho anh em cảm nhận chân thực nhất. Miru có lúc thì tự sướng, có lúc thì phải đi nhờ các anh chàng có sức khỏe để nện em nó, làm em nó thỏa mãn cái âm hộ đang nóng bừng bừng kia. Sau đó câu chuyện sẽ ra sao, mời anh em đồng dâm cùng theo dõi.', '...', 1, 'uploads/movie/64ee024ade9e3-rUPYpBkhQmItu-1fOWvM79yiLZ_n4KJo3XG.jpg', '1', 1, 1, 2, 4, 3, 'phimbo', '2002', 0, '2 Tiếng 3 phút', 'Gái Xinh', '2023-08-29 14:35:54', '2023-09-14 07:20:24', 1, 59117, 4),
(80, 'Lén vợ của em trai', 0, 'Sneaking my brother\'s wife', 'len-vo-cua-em-trai', 'Đứa em đã có một quyết định thật sai lầm khi cùng cô vợ trẻ đẹp Anzai ở với người anh trai chưa lập gia đình, như vậy chẳng khác nào tự dâng của đến miệng người khác. Thật vậy, người anh đơn độc đã lâu nên thèm khát tình dục cũng là điều đương nhiên thế nhưng, tác nhân để khiến anh gây nên cơn thèm khát đó lại chính là vợ của đứa em trai. Cô ta đúng là một người phụ nữ dâm đãng, chiếm được người em chưa đủ giờ lại đi gạ tình người anh. Nhưng cô cũng rất khôn ngoan khi mà liên tục làm những hành động gợi cảm, kích dục, điển hình là cố ý mặc chiếc quần thủng lỗ phía vùng kín hôm tập yoga có mặt anh trai ở đó để có thể khiến anh không thể chịu đựng được nữa và phải đè cô ra quan hệ. Sau lần đó thì bọn họ đã có tình cảm với nhau, một thứ tình cảm hết sức mờ ám nhưng cũng rất sâu sắc, đến nỗi khi cô vợ đang Bj cho chồng thì người anh cũng lén lút phía sau vụng trộm với cô.', '...', 1, 'uploads/movie/64ee078be6e57-f13iav4BVFQrxE2hu_zw0KU6IGslMSbqJtD.webp', '1', 0, 0, 4, 4, 3, 'phimle', '2023', 0, '2 Tiếng 45 phút', '...', '2023-08-29 14:58:19', '2023-09-14 07:20:24', 1, 34067, 14),
(81, 'Yêu cô bạn thân của người tình', 0, 'Love your lover\'s best friend', 'yeu-co-ban-than-cua-nguoi-tinh', 'Arina Hashimoto là bạn thân của người yêu tôi, sau nhiều lần tiếp xúc và trò chuyện tôi mới nhận ra rằng người tôi yêu chính là cô ấy, vì không muốn tình cảm sức mẻ giữa 3 người nên tôi và cô Arina Hashimoto đã âm thầm lén lúc qua lại trong lúc tôi đi thực tập', '...', 1, 'uploads/movie/64f55101b4b72-1lsbfXkZh8cDg3HVL9qt2n5ioKYAxwPUSGp.webp', '10', 0, 0, 3, 4, 3, 'phimbo', '2023', 0, '2 Tiếng 3 phút', '...', '2023-09-04 03:37:37', '2023-09-14 07:20:24', 1, 11619, 15),
(82, 'CON DÂU GANGNAM (VIETSUB)', 0, 'Gangnam Daughter In Law', 'con-dau-gangnam-vietsub', 'Ah-yeong muốn thoát khỏi cảnh nghèo đói và sống ở Gangnam. Tình cờ gặp Man-soo giàu có, người giới thiệu cô với con trai của mình, Tae-min. Không lâu sau khi họ bắt đầu hẹn hò, hợp đồng thuê nhà của Ah-yeong bị chấm dứt. Và anh chuyển đến sống cùng Tae-min và Man-soo, chỉ vài tháng trước khi họ kết hôn. Tuy nhiên, Ah-yeong bắt đầu cảm thấy bị thu hút nhiều hơn bởi Man-soo, người thực sự quan tâm đến cô, thay vì Tae-min, tên bất tài mà lại hay ngược đãi cô', '...', 1, 'uploads/movie/64f5648e601f3-con-dau-gangnam-thumb.jpeg', '1', 0, 0, 2, 3, 5, 'phimbo', '2023', 0, '54 phút', '...', '2023-09-04 05:01:02', '2023-09-14 07:20:24', 1, 814, 25),
(83, 'Daniel Spellbound (Phần 2) – Daniel Spellbound (Season 2)', 0, 'Daniel Spellbound (Season 2)', 'daniel-spellbound-phan-2-–-daniel-spellbound-season-2', 'Phép thuật là có thật, nhưng nó bị che giấu khỏi công chúng, Daniel biết tìm nó ở đâu. Anh ta phát hiện ra một thành phần kỳ lạ, anh ta thu hút sự chú ý của các nhà giả kim nguy hiểm, điều này đưa anh ta vào một cuộc phiêu lưu, trong khi thế giới phép thuật đang ở thế cân bằng.', '...', 1, 'uploads/movie/64f5a6f3cbd14-63d340ffd7adb.jpg', '1', 0, 0, 6, 6, 4, 'phimle', '2023', 0, '2 Tiếng 45 phút', '...', '2023-09-04 10:06:09', '2023-09-14 07:20:24', 0, 93343, 52),
(84, 'Phim đầu tiên em diễn viên mới vào nghề', 0, 'PGD-743', 'phim-dau-tien-em-dien-vien-moi-vao-nghe', 'PGD-743 Wearing Erotic Talent Shock AV Debut. Mai Ayahara là một idol sinh năm 1993 em ấy bắt đầu đóng phim sex vào đầu năm 2015 và đây cũng chính là bộ phim đầu tiên của cô nàng. Tuy nhiên sự nghiệp của cô có vẻ không như mong đợi hoặc lý do cá nhân nào đó mà em ấy đã dừng diễn xuất khi release bộ phim thứ 3 của mình . Hôm nay mình up lại bộ đầu tiên cũng là bộ hay nhất của em ấy cho các đồng dâm cũng thưởng thức vẻ đẹp trong trắng dịu dàng của em ấy :3. Bộ phim gồm 4 phần khác nhau bao gồm solo lãng mạng, thủ dâm, blowjob và threesome. Phần nào cũng rất đáng xem chúc các đồng dâm xem phim vui vẻ', '...', 1, 'uploads/movie/64f5ab327912b-1o0YTZW2ERzxcQwfbKGda-uVPpMIXLlsDB3.webp', '1', 0, 0, 4, 4, 3, 'phimle', '2023', 0, '2 Tiếng 45 phút', '...', '2023-09-04 10:02:26', '2023-09-14 07:20:24', 1, 334, 16),
(85, 'Học thêm ngoài giờ cùng cô giáo dâm dục với body cực đẹp', 0, 'IPX-954', 'hoc-them-ngoai-gio-cung-co-giao-dam-duc-voi-body-cuc-dep', 'Idea pocket có một loạt video tôn sùng quần tất rất mạnh trong tháng này. Điều này đặc biệt thu hút sự chú ý của tôi khi Akari đang hút thuốc. Ngoài ra, Akari sẽ xuất hiện trong madonna tháng này, tôi không hoàn toàn chắc chắn liệu cô ấy có rời Ideapocket/Attackers mãi mãi hay không (?), nhưng thực sự đáng kinh ngạc, vì đây là nữ diễn viên hàng đầu của họ.', '...', 1, 'uploads/movie/64f5b12a7826e-7mgJVxZEzDkbXNThAiw5_QK1PWGM-YeIR2v.webp', '1', 0, 0, 4, 4, 3, 'phimle', '2023', 0, '2 Tiếng 44 phút', '...', '2023-09-04 10:27:54', '2023-09-14 07:20:24', 1, 73311, 18),
(86, 'Một lần gặp lại cô bạn thân thời thơ ấu', 0, 'MIAA-368', 'mot-lan-gap-lai-co-ban-than-thoi-tho-au', 'Đây là lần đầu tiên tôi trở về quê hương sau mười năm xa cách. Tôi gặp lại người bạn thân thời thơ ấu vô cùng dễ thương nhưng tính cách thì y như con trai, Nene. Tính cách cô ấy vẫn như xưa nhưng cơ thể thì vô cùng quyến rũ vì bộ ngực khổng lồ của cô ấy, cộng thêm việc cô ấy luôn mặc những bộ đồ mỏng tanh không áo lót làm bộ ngực của cô ấy lúc ẩn lúc hiện trước mắt tôi. Khi bố mẹ đi vắng, những hành động giãn cơ của cô ấy càng làm tôi bị kích thích thêm nữa. Không thể kiềm chế được, tôi lao tới Nene và chiếm lấy cô ấy. Dường như cô ấy cũng cảm nhận được tình cảm của tôi nên cô ấy cũng nhanh chóng hưởng ứng theo hành động của tôi...', '...', 1, 'uploads/movie/64f5e6ed20528-hYr8Rt4OIDgBSHUpedkmQP_2wFvCGnXEzV3.webp', '1', 2, 0, 4, 4, 2, 'phimle', '2023', 0, '2 Tiếng 45 phút', 'Gái Xinh', '2023-09-04 14:17:17', '2023-09-14 07:20:24', 1, 5889, 29),
(87, 'Bán đứng nữ siêu mẫu xinh đẹp', 0, 'SSNI-224', 'ban-dung-nu-sieu-mau-xinh-dep', 'SSNI-224 Nude Sex Gravure Idol I Was Fucked Yoshitaka Nene là một idol sinh ngày 1 tháng 12 năm 1995 còn khá trẻ và cực xinh em ấy sỡ hữu thân hình cực kỳ chuẩn mực và đẹp nhất khi diện những bộ bikini , nhìn em ấy là chỉ muốn lao vào mà xoạt ngay thôi . Em ấy đang đầu quân cho SSNI và đây là bộ phim có nội dung đầu tiên của em ấy kể từ khi gia nhập ngành công nghiệp JAV đến giờ. Bộ phim được release vào ngày 7/6/2018 với nội dung kể về một cô siêu mẫu trẻ tuổi Yoshitaka. Yoshitaka rất yêu thích công việc của mình hằng ngày cô đều cùng ekip của mình cho ra những bộ ảnh cực kỳ đẹp mắt. Và rồi vì quá xinh đẹp nên cô bị gã giám đốc cùng thằng đệ để ý. Gã giám đốc đã ra lệnh cho tên đệ của mình hiếp Yoshitaka trước nhưng cô đã chống cự quyết liệt nên hắn không thể làm gì được cô. Sau đó gã giám đốc đã tìm đến người quản lý cũng là người mà Yoshitaka tin cậy nhất gã yêu cầu anh phải hiếp Yoshitaka rồi chụp ảnh lại để uy hiếp Yoshitaka phục vụ hắn sau này và...', '...', 1, 'uploads/movie/64f5e7f904527-E8-s07Op3NgrJnLtcZB5PYCxd2UDqRmVIy1.jpg', '1', 4, 0, 3, 4, 3, 'phimle', '2023', 0, '2 Tiếng 44 phút', '...', '2023-09-04 14:21:45', '2023-09-07 08:01:03', 1, 46264, 0),
(88, 'Cô người yêu ngây thơ bị đám bạn cũ', 0, 'SSIS-527', 'co-nguoi-yeu-ngay-tho-bi-dam-ban-cu', 'Tôi là một cậu học sinh thường hay bị đám bạn bắt nạt, tôi yếu ớt nhưng may mắn là có một cô gái đã đến giúp đỡ tôi từ đó tôi yêu cô ấy và chúng tôi đã tốt nghiệp rồi chúng tôi đến bên nhau tưởng gần sẽ yên ổn ở bên nhau vì chúng tôi đã ra trường đã rời xa lũ bạn cá biệt đó, nhưng rồi chúng tôi vô tình lại gặp bọn chúng, chúng tôi bị hõ dẫn lên trường cũ, rồi bắt đầu hiếp dâm người yêu của tôi', '...', 1, 'uploads/movie/64f5ecf556b49-9pnyw_uBotmCEVxifr6LAsXH58UQ2dSTFZz.webp', '1', 0, 0, 4, 4, 3, 'phimle', '2023', 0, '2 Tiếng 45 phút', '...', '2023-09-04 14:43:01', '2023-09-14 07:20:24', 1, 20058, 19),
(89, 'Không có ai nhà anh trai rủ em gái', 0, 'ROYD-117', 'khong-co-ai-nha-anh-trai-ru-em-gai', 'Sau khi tốt nghiệp trung học, Aya quyết định sẽ lên Tokyo tìm việc. Vì chưa có phòng nên cô ở tạm phòng của anh trai. Nhưng thay vì tìm phòng và tìm việc, Aya lại lao đầu vào cày game! Cô cũng ăn mặc khá thoáng nên bộ ngực to luôn ẩn hiện trước mắt anh trai. Đang bực mình vì Aya lười biếng, anh trai của cô quyết định sẽ bóp cặp vú bự này, khiến Aya nổi giận và rời khỏi đây. Nhưng nào ngờ, Aya lại đồng ý cho anh trai bóp vú thỏa thích. Vậy là từ đó, anh trai thoải mái bóp vú của cô, nhưng mọi chuyện dần vượt quá giới hạn...', '...', 1, 'uploads/movie/64f5fbff2cf66-iSLfqjzZWnlMUrBIhx9u7FQ8X0CKyD5VaTm.webp', NULL, 0, 0, 4, 4, 5, 'phimle', '2023', 0, '2 Tiếng 45 phút', '...', '2023-09-04 15:47:11', '2023-09-14 07:20:24', 1, 87527, 26),
(90, 'Đẩy mạnh vào đi', 0, 'EMOT-017', 'day-manh-vao-di', 'EMOT-017 Kaede Hiragi is Newly Wed Lifestyle Enjoyed With Complete POV. Một bộ phim sex với góc nhìn thứ nhất rất phê của bé Kaede Hiragi. Mở đầu bộ phim là gương mặt vô cùng baby dễ thương của Kaede đang say giấc nồng bên cạnh ông bố đường, có vẻ đêm qua họ đã hì hục địt nhau rất nhiều nên mới ngủ ngon như vậy . Sau đó là cảnh Kaede thức dậy, điều đầu tiên mà em muốn đó làm con cu của đang có vẻ rất mệt mỏi của bố đường. Giường như Kaede muốn được làm tình nữa . Không thể đợi thêm nữa Kaede liền cởi quần bố đường ra và bắt đầu kích thích thằng nhỏ cho đến khi... .', '...', 1, 'uploads/movie/64f8bbfcd47d0-L9FCD2kMhfrU4_XRYIKtvcGzgnHe7P-Q618.jpg', '1', 2, 1, 4, 4, 2, 'phimle', '2023', 0, '2 Tiếng 3 phút', '...', '2023-09-06 17:50:52', '2023-09-14 07:20:24', 1, 7030, 46),
(91, 'Cho cô người yêu đi massage và nhận cái kết cực đắng', 0, 'MVSD-497', 'cho-co-nguoi-yeu-di-massage-va-nhan-cai-ket-cuc-dang', 'Trước đây vì luôn tập trung học tập nên Reona không chăm chút bản thân nhiều lắm. Từ sau khi lên đại học, nhất là khi có bạn trai, cô liền chú ý tới ngoại hình của bản thân nhiều hơn. Vì muốn trở nên hấp dẫn hơn nữa, cô đã tìm trên mạng được một cơ sở chăm sóc sắc đẹp. Cô gái ngây thơ, nhẹ dạ cả tin đâu có thể nào ngờ được đây chính là hang ổ của những tên biến thái, chuyên dùng thuốc kích dục để làm tình với khách hàng! Bằng kỹ thuật điêu luyện cộng thêm thuốc kích thích từ tách trà, tinh dầu đã được chuẩn bị sẵn, cơ thể của Reona nhanh chóng trở nên vô cùng nhạy cảm. Cô cho hắn sờ mó khắp cơ thể cô, cởi hết đồ trên cơ thể cô, cho hắn đụ và xuất tinh đầy bên trong tử cung của cô! Dù biết chuyện này là sai trái nhưng cô không thể nào quên được cảm giác sung sướng khi được làm tình cùng hắn ta. Cơ thể liên tục cảm thấy ngứa ngáy, khó chịu khiến cô lại chủ động tìm đến nơi này một lần nữa. Và lần này có thể sự xuất hiện của hai tên nhân viên lạ mặt khác. Và giống như tên trước, cả hai thoải mái chơi đùa với cơ thể của Reona. Tiếp theo, để quảng bá, mở rộng cơ sở, bọn hắn đã tổ chức một buổi ghi hình toàn bộ quá trình “massage” để đăng lên mạng. Reona đồng ý và phối hợp với bọn hắn, cho hai tên đàn ông lạ mặt đụ mình trước máy quay, ngay gần người bạn trai đang bị chuốc thuốc mê ngồi đợi cô ở bên ngoài...', '...', 1, 'uploads/movie/64f9a4e0777ba-29UNOyVdebD5SwtKogY-sCTmFWGk4pxL7qj.jpg', '1', 0, 0, 4, 4, 2, 'phimle', '2023', 0, '2 Tiếng 45 phút', '...', '2023-09-07 10:24:32', '2023-09-14 07:20:24', 1, 7718, 28),
(92, 'Đi chơi gái gặp ngay người sếp xinh đẹp của mình', 0, 'SSIS-032', 'di-choi-gai-gap-ngay-nguoi-sep-xinh-dep-cua-minh', 'Cô sếp đã có nhiều năm thành công, nhưng có vẻ gần đây cô có những thất bại trong sự nghiệp của mình đã khiến cô có những suy nghĩ khác, và thậm chí cô đã không nghĩ đến bản thân mình cô lao vào cuộc vui tình dục để đắm chìm những cái mệt nhọc của mình, cô đã làm công việc bán thời gian nói cách khác là cô đã đi làm đĩ để kiếm thêm, nhưng có vẻ vui là chủ yếu, và sự nghiệp hành nghề của cô đã gặp phải người nhân viên của mình', '...', 1, 'uploads/movie/64f9e772eed69-_mPAbfT3F1CtKvJNx7e2ZlaqBgRoQGsz4wn.jpg', '1', 2, 0, 3, 4, 5, 'phimle', '2023', 0, '2 Tiếng 45 phút', '...', '2023-09-07 15:08:34', '2023-09-14 07:20:24', 1, 24464, 20),
(93, 'Tâm sự thâu đêm với em đồng nghiệp quyễn rũ sau khi trễ chuyến tàu cuối cùng về nhà', 0, 'MIDV-271', 'tam-su-thau-dem-voi-em-dong-nghiep-quyen-ru-sau-khi-tre-chuyen-tau-cuoi-cung-ve-nha', 'Sau khi lỡ chuyến tàu cuối cùng trong bữa tiệc chào mừng, một nữ nhân viên mới tốt nghiệp đã đến gần tôi và nói: “Bạn có muốn ở lại nhà của đàn anh của tôi không?” Tôi có một cô bạn gái và tôi chỉ định vượt qua thời gian cho đến sáng… nhưng lý trí của tôi đã sụp đổ trong bộ quần áo mặc nhà thô kệch. Tôi đã đầu hàng trước sự cám dỗ của một con quỷ nhỏ và quan hệ tình dục với một cô gái ăn thịt! Tôi đã phản bội bạn gái của mình, và tôi đã cương cứng, và tôi đã quan hệ tình dục hết lần này đến lần khác! Mỗi khi tôi nghĩ đến khuôn mặt của cô ấy, nó ngày càng trở nên khó khăn hơn, và Arina-chan cũng là một người kiêm âm đạo! Giá trị thực của NTR đảo ngược.', '...', 1, 'uploads/movie/65016ec2a53e0-RS6gHDjY-OxVUiXW3Nk4zhbp5GyBTAZElPM.jpg', '1', 0, 0, 3, 4, 5, 'phimle', '2023', 0, '2 Tiếng 44 phút', '...', '2023-09-13 08:11:46', '2023-09-14 07:20:24', 1, 95697, 21);
INSERT INTO `movie` (`movie_id`, `movie_title`, `movie_topview`, `movie_en`, `movie_slug`, `movie_description`, `movie_trailer`, `movie_status`, `movie_image`, `sotap`, `movie_resolution`, `movie_subtitle`, `genre_id`, `country_id`, `category_id`, `movie_about`, `movie_year`, `movie_season`, `movie_time`, `movie_tags`, `created_at`, `updated_at`, `movie_hot`, `movie_count_views`, `movie_position`) VALUES
(94, 'Nửa đêm còn lén đến nhà thầy', 0, 'MVSD-493', 'nua-dem-con-len-den-nha-thay', 'SSIS-491 As a teacher. I\'m a big tits student\'s temptation to seduce her with reason and spit on her many times. Mirei Shinonome là cô học trò của tôi, dù đang ở tuổi mới lớn nhưng thân hình của Mirei thật sự rất hoàn hảo, cơ thể trắng nỏn nà, cặp vú to nở nang một cách tự nhiên cùng với đầu ti hồng hào nhỏ xinh làm tôi thật sự mệt . Tôi và Mirei đã lén lút quen nhau cũng đã được nửa năm, ban đầu tôi cứ nghĩ Mirei là một cô bé nhút nhát và ngây thơ nên đã treo gẹo em, ai ngờ đâu em lại yêu tôi thật . Sau 2 tháng đầu tiên Mirei đã chủ động rủ tôi đi khách sạn để làm chuyện ấy, tôi thật sự vô cùng bất ngờ vì sự táo bạo và liều lĩnh của Mirei, có lẽ vì tôi đẹp trai và ga lăng nên đối với một cô gái mới lớn với hóc môn phụ nữ dồi dào như em thì đúng là khó thể cưỡng lại được . Tất nhiên là tôi đã giả vờ từ chối nhưng mà... . Ban đầu tôi và em địt nhau rất ít, tuy nhiên dạo gần đây ngày nào Mirei cũng bắt tôi phải địt em, từ trên lớp học, khách sạn, rồi phòng tập thể dục, rồi những đêm tôi đang đau đầu suy nghĩ làm sao để em bớt thèm khát thì em lại mò đến tận phòng và bắt tôi địt . Thật sự là quen một cô bé dâm đảng cũng không dễ dàng gì các ông ạ .', '---', 1, 'uploads/movie/65016fd8aec02-puzsBEVOwYbFLgorWDQJXSPI3t_xhAd8mea.webp', '-7', 0, 0, 5, 4, 3, 'phimle', '2023', 0, '2 Tiếng 45 phút', '...', '2023-09-14 16:52:01', '2023-09-14 16:52:01', 1, 50793, 48),
(95, 'Uống say vào nhầm phòng hàng xóm', 0, 'SSPD-156', 'uong-say-vao-nham-phong-hang-xom', 'SSPD-156 A Married Woman Who Has Been Embraced By A Middle-aged Father Who Lives Next Door Every Night. Nanami Misaki và chồng đang sống hạnh phúc trong một căn phòng nhỏ tại khun chung cư ở Nhật, cạnh phòng của đôi vợ chồng trẻ là phòng của ông hàng xóm trung niên không vợ con, người thân thiết . Hai vợ chồng rất kính trọng, lễ phép mỗi khi gặp ông , tuy nhiên ông ta lại ủ mưu địt Nanami Misaki, cây hàng của ông đã lâu chưa được sử dụng nên nó rất muốn được giải toả và bùng nổ trở lại. Và rồi cơ hội cho ông ta cũng đến, hôm đó Nanami Misaki đi sinh nhật bạn và lỡ uống quá chén. Về đến chung cư cô lớ ngớ thế nào vào nhầm phòng của ông hàng xóm để rồi... .', '...', 1, 'uploads/movie/650194a09ce11-d73X60T8x-HAorifFkRJwsqlUv9ZgDNMLCB.webp', NULL, 0, 0, 4, 4, 2, 'phimle', '2023', 0, '2 Tiếng 45 phút', '...', '2023-09-13 10:53:20', '2023-09-14 07:20:24', 1, 78738, 27),
(96, 'Tâm chuyển thân thuật', 0, 'DASD-824', 'tam-chuyen-than-thuat', 'Mitani Akari và bạn trai dọn đến chổ ở mới, cạnh bên là một lão già dâm, ông ta định tán tỉnh cô nhưng đã bị bạn trai của cô phát hiện và ngăn cản, do xảy ra mâu thuẫn giữa họ nên lão già này muốn trả thù bằng những thủ thuật của mình đang có đó là “tâm chuyển thân thuật” để hoán đổ thể xác của cô, thoải mái khám phá thân thể của cô', '...', 1, 'uploads/movie/6501e4c574e6a--7KbNoynsI2XpSTfFzYMHxhtc53BjPCRde_.webp', '2', 0, 0, 4, 4, 3, 'phimle', '2023', 0, '2 Tiếng 3 phút', '...', '2023-09-13 16:35:17', '2023-09-14 07:20:24', 1, 53779, 1),
(97, 'Chuyên đi công tác xa cùng em cấp dưới', 0, 'FSDSS-520', 'chuyen-di-cong-tac-xa-cung-em-cap-duoi', 'Tôi là một người đã có gia đình, Natsu là người sắp kết hôn. Chuyến công tác lần này không may gặp mưa lớn, Natsu liền rủ tôi vào khách sạn trú mưa. Cũng không còn cách nào khác nên tôi đành ở lại. Nhưng Natsu lại liên tục quyến rũ khiến tôi không thể cưỡng lại được. Và từ đó, cứ mỗi khi đi công tác mà gặp mưa, tôi và em lại tìm nơi trú mưa và đắm chìm trong tình dục. Dần dần, tình cảm của tôi dành cho em ngày càng lớn, tôi muốn được ở bên em nhiều hơn, tôi chỉ mong sao trời mưa đúng lúc hai người đi công tác. Nhưng có vẻ chỉ là do tôi đa tình. Em không muốn tôi nghiêm túc về chuyện này. Một thời gian sau Natsu kết hôn, và mối quan hệ của chúng tôi cũng kết thúc tại đó...', '...', 1, 'uploads/movie/6501e582a824f-Fo6MkAy2dW-QTRvphCYJGBHZL7IfPNwn85i.webp', '1', 0, 0, 4, 4, 3, 'phimle', '2023', 0, '2 Tiếng', '...', '2023-09-13 16:38:26', '2023-09-14 07:20:24', 1, 47018, 2),
(98, 'Kỳ nghĩ hè ở nông thôn', 0, 'FSDSS-365', 'ky-nghi-he-o-nong-thon', 'Kỳ Nghỉ Hè Ở Nông Thôn Không Có Việc Gì Để Làm, Một Người Bạn từ Thành Phố Đến Thăm, Dẫn Đến Tình Dục Hạnh Phúc Với Những Cơn Cực Lạc Chạy Qua Cơ Thể Cô. Arina Hashimoto.', '...', 1, 'uploads/movie/65033957034a5-ClEraIQW0pUim3vy5XkAxKo9tsbRDw1fzB7.jpg', '1', 0, 0, 3, 4, 3, 'phimle', '2023', 0, '2 Tiếng 45 phút', '...', '2023-09-14 16:48:23', '2023-09-14 16:48:23', 1, 44282, 98),
(99, 'Ma Vương Đi Làm! Mùa 2', 0, 'The Devil Is a Part-Timer! Season 2', 'ma-vuong-di-lam-mua-2', '<p>Tiếp diễn những câu chuyện thường ngày của Ma Vương và Dũng Sĩ trong phần đầu tiên. Phần phim thứ hai này sẽ xoay quanh câu chuyện mọi người chăm sóc nuôi nấng cho một cô bé tên là Alas Ramus, \"con gái\" của Sadao và Emi.</p>', NULL, 1, 'https://img.ophim9.cc/uploads/movies/ma-vuong-di-lam-mua-2-thumb.jpg', NULL, 0, 0, 1, 7, 4, 'phimle', '2023', 0, '24 phút/tập', 'Ma Vương Đi Làm! Mùa 2,ma-vuong-di-lam-mua-2', '2023-09-15 08:27:38', '2023-09-15 08:27:38', 1, 0, 99),
(102, 'Cuộc hôn nhân hạnh phúc của tôi', 0, 'My Happy Marriage', 'cuoc-hon-nhan-hanh-phuc-cua-toi', 'Gia đình bạo hành của Miyo cho rằng cô vô giá trị, nhưng cùng với người chồng tương lai đầy quyền lực, con người thật và sức mạnh tiềm ẩn của cô dần dần tỏa sáng.', NULL, 1, 'https://img.ophim9.cc/uploads/movies/cuoc-hon-nhan-hanh-phuc-cua-toi-thumb.jpg', NULL, 0, 0, 1, 7, 4, 'phimle', '2023', 0, '24 phút/tập', 'Cuộc hôn nhân hạnh phúc của tôi,cuoc-hon-nhan-hanh-phuc-cua-toi', '2023-09-15 08:27:24', '2023-09-15 08:27:24', 1, 72988, 102),
(104, 'Lớp Học Điệp Viên Mùa 2', 0, 'もののがたり　後半', 'lop-hoc-diep-vien-mua-2', 'Đây là một thế giới nơi các đặc vụ từ nhiều quốc gia bí mật thực hiện \"Cuộc chiến bóng tối\". Klaus, đặc vụ mạnh nhất thế giới, có tỷ lệ thành công nhiệm vụ 100%, kỹ năng phi thường nhưng tính cách kỳ lạ. Anh thành lập tổ chức mang tên \"Light\", chuyên thực hiện các \"phi vụ bất khả thi\" với tỷ lệ tử vong lên tới hơn 90%. Tuy nhiên, những thành viên anh ấy chọn là bảy cô gái không có kinh nghiệm thực tế. Đầu độc, cạm bẫy, dụ dỗ—cách duy nhất để các cô gái hoàn thành nhiệm vụ là đánh bại Klaus bằng mưu mô?', NULL, 1, 'https://img.ophim9.cc/uploads/movies/lop-hoc-diep-vien-mua-2-thumb.jpg', NULL, 0, 0, 1, 7, 4, 'phimle', '2023', 0, '23phút/tập', 'Lớp Học Điệp Viên Mùa 2,lop-hoc-diep-vien-mua-2', '2023-09-15 08:27:02', '2023-09-15 01:29:51', 1, 43140, 104),
(105, 'Barbie: A Touch of Magic', 0, 'Barbie: A Touch of Magic', 'barbie-a-touch-of-magic', 'Những cuộc phiêu lưu đầy mê hoặc đang chờ đón khi Malibu Barbie và Brooklyn Barbie gặp nàng ngựa có sức mạnh ma thuật đang cần họ giúp đỡ một nhiệm vụ bí ẩn!', NULL, 1, 'https://img.ophim9.cc/uploads/movies/barbie-a-touch-of-magic-thumb.jpg', NULL, 0, 0, 1, 7, 4, 'phimle', '2022', 0, '23 phút/tập', 'Barbie: A Touch of Magic,barbie-a-touch-of-magic', '2023-09-15 09:44:33', '2023-09-15 09:44:33', 1, 44581, 105),
(106, 'Dì Đào', 0, 'A Simple Life', 'di-dao', '<p>A Simple Life kể câu chuyện về một người phụ nữ đã 60 năm làm giúp việc cho gia đình nhà họ Lương, chứng kiến 5 đời con cháu Lương gia sinh thành, lập nghiệp. Người ta gọi thân mật bà là dì Đào (Diệp Đức Nhàn đóng). Sau 60 năm phụng sự, Lương gia chuyển sang Mỹ sinh sống, còn lại dì Đào ở cùng cậu chủ Roger (Lưu Đức Hoa) - một nhà làm phim tại Hồng Kông. Cho đến một ngày, cơn đột quỵ bất ngờ đã khiến sức khỏe dì Đào yếu đi, tâm nguyện của dì là được gửi vào viện dưỡng lão để an hưởng những năm tháng cuối đời. Từ đây, bộ phim tập trung khai thác cuộc sống của dì Đào trong nhà dưỡng lão, mối quan hệ từ xa cách đến gắn bó của dì và những người bạn già, những chuyến viếng thăm của Roger... chỉ đơn giản như thế, giống như một cuốn phim tài liệu về ngày qua ngày trong cuộc đời một con người.</p>', '', 1, 'https://img.ophim9.cc/uploads/movies/di-dao-thumb.jpg', '1', 0, 0, 10, 7, 5, 'phimle', '2011', 0, '117 phút', 'Dì Đào,di-dao', '2023-09-15 10:56:00', '2023-09-15 03:56:00', 1, 20069, 106),
(107, 'Suki', 0, 'Suki', 'suki', '<p>Một vũ nữ thoát y và một gã trai bao đã hứa với nhau rằng công việc của họ không thể chia cắt họ. Nhưng khi dục vọng và sự cám dỗ xuất hiện, họ bắt đầu nghi ngờ lời thề của mình.</p>', 'https://www.youtube.com/watch?v=36bPtrvDOvk', 1, 'https://img.ophim9.cc/uploads/movies/suki-thumb.jpg', '1', 0, 0, 10, 7, 5, 'phimle', '2023', 0, '90 Phút', 'Suki,suki', '2023-09-15 11:49:17', '2023-09-15 04:49:17', 1, 36774, 107),
(108, 'Vân Chi Vũ', 0, 'My Journey to You', 'van-chi-vu', '<p>Vân Chi Vũ là một bộ phim cổ trang huyền thoại do Quách Kính Minh đạo diễn, với sự tham gia của các diễn viên Ngu Thư Hân, Trương Lăng Hách, Trần Đô Linh, Tăng Khả Ny.</p><p>Bộ phim kể về câu chuyện của thích khách mong muốn tự do Vũ Vị Sam (Ngu Thư Hân thủ vai) phải thâm nhập hoàng cung hoàn thành nhiệm vụ. Trong chốn cung cấm đầy hiểm nguy, cô gặp tình yêu, tình bạn, tìm kiếm bản thân, kiên định hướng đi, và trưởng thành cùng với Tử Vũ - chàng điện hạ ương bướng (Trương Lăng Hách thủ vai).</p>', '', 1, 'https://img.ophim9.cc/uploads/movies/van-chi-vu-thumb.jpg', '24', 0, 0, 10, 7, 5, 'phimle', '2023', 0, '57 phút/tập', 'Vân Chi Vũ,van-chi-vu', '2023-09-15 11:57:46', '2023-09-15 04:57:46', 1, 43644, 108);

-- --------------------------------------------------------

--
-- Table structure for table `movie_category`
--

CREATE TABLE `movie_category` (
  `movie_category_id` int(11) NOT NULL,
  `movie_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `movie_category`
--

INSERT INTO `movie_category` (`movie_category_id`, `movie_id`, `category_id`) VALUES
(1, 94, 3),
(3, 95, 2),
(4, 95, 4),
(5, 95, 5),
(6, 96, 3),
(7, 97, 3),
(8, 98, 3),
(9, 104, 4),
(10, 102, 4),
(11, 99, 4),
(12, 105, 4);

-- --------------------------------------------------------

--
-- Table structure for table `movie_genre`
--

CREATE TABLE `movie_genre` (
  `id` int(11) NOT NULL,
  `movie_id` int(11) NOT NULL,
  `genre_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `movie_genre`
--

INSERT INTO `movie_genre` (`id`, `movie_id`, `genre_id`, `created_at`, `updated_at`) VALUES
(1, 40, 2, '2022-12-07 17:37:06', '2022-12-07 17:37:06'),
(2, 40, 3, '2022-12-07 17:37:06', '2022-12-07 17:37:06'),
(3, 40, 4, '2022-12-07 17:37:06', '2022-12-07 17:37:06'),
(30, 42, 3, '2022-12-08 14:21:01', '2022-12-08 14:21:01'),
(31, 42, 4, '2022-12-08 14:21:01', '2022-12-08 14:21:01'),
(32, 42, 6, '2022-12-08 14:21:01', '2022-12-08 14:21:01'),
(38, 44, 2, '2022-12-08 14:44:02', '2022-12-08 14:44:02'),
(39, 44, 3, '2022-12-08 14:44:02', '2022-12-08 14:44:02'),
(40, 44, 4, '2022-12-08 14:44:02', '2022-12-08 14:44:02'),
(41, 45, 3, '2022-12-09 15:36:23', '2022-12-09 15:36:23'),
(42, 45, 4, '2022-12-09 15:36:23', '2022-12-09 15:36:23'),
(43, 46, 3, '2022-12-09 17:38:27', '2022-12-09 17:38:27'),
(44, 46, 4, '2022-12-09 17:38:27', '2022-12-09 17:38:27'),
(45, 46, 6, '2022-12-09 17:38:27', '2022-12-09 17:38:27'),
(46, 47, 3, '2022-12-09 17:40:40', '2022-12-09 17:40:40'),
(47, 47, 4, '2022-12-09 17:40:41', '2022-12-09 17:40:41'),
(48, 47, 5, '2022-12-09 17:40:41', '2022-12-09 17:40:41'),
(49, 47, 6, '2022-12-09 17:40:41', '2022-12-09 17:40:41'),
(50, 48, 3, '2022-12-09 18:13:26', '2022-12-09 18:13:26'),
(51, 48, 4, '2022-12-09 18:13:26', '2022-12-09 18:13:26'),
(52, 48, 5, '2022-12-09 18:13:26', '2022-12-09 18:13:26'),
(53, 49, 2, '2022-12-10 14:58:03', '2022-12-10 14:58:03'),
(56, 50, 4, '2022-12-10 15:49:16', '2022-12-10 15:49:16'),
(57, 50, 6, '2022-12-10 15:49:16', '2022-12-10 15:49:16'),
(58, 51, 2, '2022-12-10 15:59:06', '2022-12-10 15:59:06'),
(59, 51, 3, '2022-12-10 15:59:06', '2022-12-10 15:59:06'),
(60, 51, 4, '2022-12-10 15:59:06', '2022-12-10 15:59:06'),
(61, 49, 5, '2023-07-27 14:19:11', '2023-07-27 14:19:11'),
(62, 49, 7, '2023-07-27 14:19:11', '2023-07-27 14:19:11'),
(63, 49, 8, '2023-07-27 14:19:11', '2023-07-27 14:19:11'),
(64, 22, 2, '2023-08-23 04:24:44', '2023-08-23 04:24:44'),
(65, 22, 3, '2023-08-23 04:24:44', '2023-08-23 04:24:44'),
(66, 22, 5, '2023-08-23 04:24:44', '2023-08-23 04:24:44'),
(67, 22, 8, '2023-08-23 04:24:44', '2023-08-23 04:24:44'),
(68, 52, 2, '2023-08-24 04:06:17', '2023-08-24 04:06:17'),
(69, 52, 3, '2023-08-24 04:06:17', '2023-08-24 04:06:17'),
(70, 52, 4, '2023-08-24 04:06:17', '2023-08-24 04:06:17'),
(71, 52, 7, '2023-08-24 04:06:17', '2023-08-24 04:06:17'),
(72, 53, 4, '2023-08-24 06:59:59', '2023-08-24 06:59:59'),
(73, 54, 4, '2023-08-24 12:22:30', '2023-08-24 12:22:30'),
(74, 54, 6, '2023-08-24 12:22:30', '2023-08-24 12:22:30'),
(75, 55, 2, '2023-08-24 12:31:02', '2023-08-24 12:31:02'),
(76, 55, 4, '2023-08-24 12:31:02', '2023-08-24 12:31:02'),
(77, 55, 7, '2023-08-24 12:31:02', '2023-08-24 12:31:02'),
(78, 56, 2, '2023-08-24 12:33:00', '2023-08-24 12:33:00'),
(79, 56, 4, '2023-08-24 12:33:00', '2023-08-24 12:33:00'),
(80, 57, 2, '2023-08-24 12:41:17', '2023-08-24 12:41:17'),
(81, 57, 4, '2023-08-24 12:41:17', '2023-08-24 12:41:17'),
(82, 58, 2, '2023-08-24 12:45:28', '2023-08-24 12:45:28'),
(83, 58, 6, '2023-08-24 12:45:28', '2023-08-24 12:45:28'),
(84, 9, 2, '2023-08-25 07:42:44', '2023-08-25 07:42:44'),
(85, 9, 7, '2023-08-25 07:42:44', '2023-08-25 07:42:44'),
(86, 9, 8, '2023-08-25 07:42:44', '2023-08-25 07:42:44'),
(87, 52, 5, '2023-08-25 08:21:01', '2023-08-25 08:21:01'),
(88, 52, 6, '2023-08-25 08:21:01', '2023-08-25 08:21:01'),
(89, 52, 8, '2023-08-25 08:21:01', '2023-08-25 08:21:01'),
(90, 59, 4, '2023-08-25 09:07:54', '2023-08-25 09:07:54'),
(91, 60, 4, '2023-08-25 09:16:21', '2023-08-25 09:16:21'),
(92, 61, 4, '2023-08-25 09:17:54', '2023-08-25 09:17:54'),
(93, 62, 2, '2023-08-25 09:19:18', '2023-08-25 09:19:18'),
(94, 62, 3, '2023-08-25 09:19:18', '2023-08-25 09:19:18'),
(95, 62, 4, '2023-08-25 09:19:18', '2023-08-25 09:19:18'),
(96, 10, 4, '2023-08-25 09:46:53', '2023-08-25 09:46:53'),
(97, 11, 4, '2023-08-25 09:48:12', '2023-08-25 09:48:12'),
(98, 11, 5, '2023-08-25 09:48:12', '2023-08-25 09:48:12'),
(99, 63, 4, '2023-08-26 08:43:53', '2023-08-26 08:43:53'),
(100, 64, 3, '2023-08-26 08:50:06', '2023-08-26 08:50:06'),
(101, 64, 4, '2023-08-26 08:50:06', '2023-08-26 08:50:06'),
(102, 64, 5, '2023-08-26 08:50:06', '2023-08-26 08:50:06'),
(103, 65, 3, '2023-08-26 15:48:27', '2023-08-26 15:48:27'),
(104, 65, 4, '2023-08-26 15:48:27', '2023-08-26 15:48:27'),
(105, 66, 2, '2023-08-26 15:52:31', '2023-08-26 15:52:31'),
(106, 66, 3, '2023-08-26 15:52:31', '2023-08-26 15:52:31'),
(107, 66, 4, '2023-08-26 15:52:31', '2023-08-26 15:52:31'),
(108, 67, 2, '2023-08-27 10:34:17', '2023-08-27 10:34:17'),
(109, 67, 3, '2023-08-27 10:34:17', '2023-08-27 10:34:17'),
(110, 67, 4, '2023-08-27 10:34:17', '2023-08-27 10:34:17'),
(111, 68, 3, '2023-08-27 10:36:30', '2023-08-27 10:36:30'),
(112, 68, 4, '2023-08-27 10:36:30', '2023-08-27 10:36:30'),
(113, 69, 2, '2023-08-27 10:42:18', '2023-08-27 10:42:18'),
(114, 69, 3, '2023-08-27 10:42:18', '2023-08-27 10:42:18'),
(115, 69, 4, '2023-08-27 10:42:18', '2023-08-27 10:42:18'),
(116, 70, 3, '2023-08-28 16:18:34', '2023-08-28 16:18:34'),
(117, 70, 4, '2023-08-28 16:18:34', '2023-08-28 16:18:34'),
(118, 71, 3, '2023-08-29 07:00:53', '2023-08-29 07:00:53'),
(119, 71, 4, '2023-08-29 07:00:53', '2023-08-29 07:00:53'),
(120, 72, 4, '2023-08-29 07:04:30', '2023-08-29 07:04:30'),
(121, 73, 3, '2023-08-29 07:08:27', '2023-08-29 07:08:27'),
(122, 73, 4, '2023-08-29 07:08:27', '2023-08-29 07:08:27'),
(123, 73, 5, '2023-08-29 07:08:27', '2023-08-29 07:08:27'),
(124, 74, 2, '2023-08-29 07:24:08', '2023-08-29 07:24:08'),
(125, 74, 3, '2023-08-29 07:24:08', '2023-08-29 07:24:08'),
(126, 74, 4, '2023-08-29 07:24:08', '2023-08-29 07:24:08'),
(127, 75, 3, '2023-08-29 13:06:53', '2023-08-29 13:06:53'),
(128, 75, 4, '2023-08-29 13:06:53', '2023-08-29 13:06:53'),
(129, 76, 2, '2023-08-29 13:08:58', '2023-08-29 13:08:58'),
(130, 76, 3, '2023-08-29 13:08:58', '2023-08-29 13:08:58'),
(131, 76, 4, '2023-08-29 13:08:58', '2023-08-29 13:08:58'),
(132, 77, 2, '2023-08-29 13:12:15', '2023-08-29 13:12:15'),
(133, 77, 3, '2023-08-29 13:12:15', '2023-08-29 13:12:15'),
(134, 77, 4, '2023-08-29 13:12:15', '2023-08-29 13:12:15'),
(135, 78, 2, '2023-08-29 13:28:23', '2023-08-29 13:28:23'),
(136, 78, 3, '2023-08-29 13:28:23', '2023-08-29 13:28:23'),
(137, 78, 4, '2023-08-29 13:28:23', '2023-08-29 13:28:23'),
(138, 79, 2, '2023-08-29 14:35:54', '2023-08-29 14:35:54'),
(139, 79, 4, '2023-08-29 14:35:54', '2023-08-29 14:35:54'),
(140, 80, 4, '2023-08-29 14:58:19', '2023-08-29 14:58:19'),
(141, 81, 3, '2023-09-04 03:37:37', '2023-09-04 03:37:37'),
(142, 81, 4, '2023-09-04 03:37:37', '2023-09-04 03:37:37'),
(143, 82, 2, '2023-09-04 05:01:02', '2023-09-04 05:01:02'),
(144, 82, 4, '2023-09-04 05:01:02', '2023-09-04 05:01:02'),
(145, 83, 3, '2023-09-04 09:44:19', '2023-09-04 09:44:19'),
(146, 83, 4, '2023-09-04 09:44:19', '2023-09-04 09:44:19'),
(147, 83, 6, '2023-09-04 09:44:19', '2023-09-04 09:44:19'),
(148, 84, 4, '2023-09-04 10:02:26', '2023-09-04 10:02:26'),
(149, 84, 5, '2023-09-04 10:02:26', '2023-09-04 10:02:26'),
(150, 85, 4, '2023-09-04 10:27:54', '2023-09-04 10:27:54'),
(151, 86, 4, '2023-09-04 14:17:17', '2023-09-04 14:17:17'),
(152, 87, 3, '2023-09-04 14:21:45', '2023-09-04 14:21:45'),
(153, 87, 4, '2023-09-04 14:21:45', '2023-09-04 14:21:45'),
(154, 88, 4, '2023-09-04 14:43:01', '2023-09-04 14:43:01'),
(155, 89, 4, '2023-09-04 15:47:11', '2023-09-04 15:47:11'),
(156, 90, 4, '2023-09-06 17:50:52', '2023-09-06 17:50:52'),
(157, 91, 4, '2023-09-07 10:24:32', '2023-09-07 10:24:32'),
(158, 92, 3, '2023-09-07 15:08:34', '2023-09-07 15:08:34'),
(159, 92, 4, '2023-09-07 15:08:34', '2023-09-07 15:08:34'),
(160, 93, 3, '2023-09-13 08:11:46', '2023-09-13 08:11:46'),
(161, 93, 4, '2023-09-13 08:11:46', '2023-09-13 08:11:46'),
(162, 94, 4, '2023-09-13 08:16:24', '2023-09-13 08:16:24'),
(163, 94, 5, '2023-09-13 08:16:24', '2023-09-13 08:16:24'),
(164, 95, 4, '2023-09-13 10:53:20', '2023-09-13 10:53:20'),
(165, 95, 5, '2023-09-13 10:53:20', '2023-09-13 10:53:20'),
(166, 96, 4, '2023-09-13 16:35:17', '2023-09-13 16:35:17'),
(167, 97, 4, '2023-09-13 16:38:26', '2023-09-13 16:38:26'),
(168, 97, 5, '2023-09-13 16:38:26', '2023-09-13 16:38:26'),
(169, 98, 3, '2023-09-14 16:48:23', '2023-09-14 16:48:23'),
(170, 98, 4, '2023-09-14 16:48:23', '2023-09-14 16:48:23'),
(171, 99, 10, '2023-09-14 17:58:16', '2023-09-14 17:58:16'),
(172, 101, 10, '2023-09-14 18:11:46', '2023-09-14 18:11:46'),
(173, 102, 10, '2023-09-14 18:12:43', '2023-09-14 18:12:43'),
(175, 104, 10, '2023-09-15 06:22:39', '2023-09-15 06:22:39'),
(176, 104, 3, '2023-09-15 08:27:02', '2023-09-15 08:27:02'),
(177, 102, 4, '2023-09-15 08:27:24', '2023-09-15 08:27:24'),
(178, 99, 4, '2023-09-15 08:27:38', '2023-09-15 08:27:38'),
(179, 105, 10, '2023-09-15 09:43:00', '2023-09-15 09:43:00'),
(180, 106, 10, '2023-09-15 10:56:00', '2023-09-15 10:56:00'),
(181, 107, 10, '2023-09-15 11:49:17', '2023-09-15 11:49:17'),
(182, 108, 10, '2023-09-15 11:57:46', '2023-09-15 11:57:46');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rating`
--

CREATE TABLE `rating` (
  `rating_id` int(11) NOT NULL,
  `rating_value` int(11) NOT NULL,
  `movie_id` int(11) NOT NULL,
  `ip_address` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rating`
--

INSERT INTO `rating` (`rating_id`, `rating_value`, `movie_id`, `ip_address`) VALUES
(8, 4, 11, '::1'),
(9, 4, 56, '::1');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `google_id` text DEFAULT NULL,
  `facebook_id` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `google_id`, `facebook_id`) VALUES
(1, 'Trần Minh Chiến', 'tranchien021@gmail.com', NULL, '$2y$10$WCohDfcmqisLvR35PjThvuFT3du1R5fOeaiu3UkfJ1K68SzRgDZhe', NULL, '2022-12-01 08:50:39', '2022-12-01 08:50:39', NULL, NULL),
(3, 'Chiến Trần', 'tranchien2105@gmail.com', NULL, 'eyJpdiI6Indqczh2Wi9ZM0prZFkvWGo3Z1d6akE9PSIsInZhbHVlIjoiUWUrNzUwdUJsUU1wTXpKZWZmZHRwbzQ5MW91aW41aG5mVnFCU2FieS9Haz0iLCJtYWMiOiJmNTE4ODQ1MzY3MTMzYzY5ODg2ZmViNDFjZjk1ZDhiZWYxNjIyNjA4ZjlkMjUwNDY4OTUwNjAzZDFmZWY1OTJkIiwidGFnIjoiIn0=', NULL, '2023-09-07 01:40:33', '2023-09-07 01:40:33', '117114239934416921315', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `country`
--
ALTER TABLE `country`
  ADD PRIMARY KEY (`country_id`);

--
-- Indexes for table `episode`
--
ALTER TABLE `episode`
  ADD PRIMARY KEY (`episode_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `genre`
--
ALTER TABLE `genre`
  ADD PRIMARY KEY (`genre_id`);

--
-- Indexes for table `info`
--
ALTER TABLE `info`
  ADD PRIMARY KEY (`info_id`);

--
-- Indexes for table `linkmovie`
--
ALTER TABLE `linkmovie`
  ADD PRIMARY KEY (`linkmovie_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `movie`
--
ALTER TABLE `movie`
  ADD PRIMARY KEY (`movie_id`);

--
-- Indexes for table `movie_category`
--
ALTER TABLE `movie_category`
  ADD PRIMARY KEY (`movie_category_id`);

--
-- Indexes for table `movie_genre`
--
ALTER TABLE `movie_genre`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `rating`
--
ALTER TABLE `rating`
  ADD PRIMARY KEY (`rating_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `country`
--
ALTER TABLE `country`
  MODIFY `country_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `episode`
--
ALTER TABLE `episode`
  MODIFY `episode_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `genre`
--
ALTER TABLE `genre`
  MODIFY `genre_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `info`
--
ALTER TABLE `info`
  MODIFY `info_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `linkmovie`
--
ALTER TABLE `linkmovie`
  MODIFY `linkmovie_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `movie`
--
ALTER TABLE `movie`
  MODIFY `movie_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=109;

--
-- AUTO_INCREMENT for table `movie_category`
--
ALTER TABLE `movie_category`
  MODIFY `movie_category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `movie_genre`
--
ALTER TABLE `movie_genre`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=183;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rating`
--
ALTER TABLE `rating`
  MODIFY `rating_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

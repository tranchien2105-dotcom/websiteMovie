-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 28, 2023 at 06:27 PM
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
(2, 'Phim mới', 'phim-moi', 'Hehe', 0, 1, '2022-12-03 03:04:19', '2023-08-28 04:07:17'),
(3, 'Phim cấp 3', 'phim-moi', 'Phim', 1, 1, '2022-12-03 03:54:52', '2023-08-24 01:58:26'),
(4, 'Phim hoạt hình', 'phim-hoat-hinh', 'Phim hoạt hình', 2, 1, '2022-12-03 07:49:50', '2023-08-24 01:58:26'),
(5, 'Phim học đường', 'phim-hoc-duong', 'Bao gồm nhiều bộ phim học đường, tình cảm, lãng mạn của thầy/ cô và học trò', NULL, 1, '2023-08-26 15:30:49', '2023-08-26 15:30:49');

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
(6, 'Mỹ', 'Mỹ', 'my', 1, '2022-12-04 16:36:52', '2022-12-04 16:36:52');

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
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `episode`
--

INSERT INTO `episode` (`episode_id`, `episode_link`, `movie_id`, `episode`, `created_at`, `updated_at`) VALUES
(8, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 45, 'HD', '2022-12-09 15:57:48', '2023-08-24 02:15:41'),
(10, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/oKo612hrjnk\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 44, 'HD', '2022-12-10 13:45:30', '2022-12-10 13:45:30'),
(11, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/H2C1bIC5S6s\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 49, '1', '2022-12-10 14:58:57', '2022-12-10 14:58:57'),
(12, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/S9WM1-NVO_c\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 49, '2', '2022-12-10 14:59:25', '2022-12-10 14:59:25'),
(13, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/S9WM1-NVO_c\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 48, 'HD', '2022-12-10 15:29:41', '2022-12-10 15:29:41'),
(14, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/H2C1bIC5S6s\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 48, 'fullHD', '2022-12-10 15:30:16', '2022-12-10 15:30:16'),
(15, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/oKo612hrjnk\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 50, 'Cam', '2022-12-10 15:49:27', '2022-12-10 15:49:27'),
(16, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/eaEtpdnl3Nw\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 51, 'HDCam', '2022-12-10 15:59:52', '2022-12-10 15:59:52'),
(17, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 52, '1', '2023-08-24 04:10:17', '2023-08-24 04:10:17'),
(19, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 49, '3', '2023-08-24 10:24:10', '2023-08-24 10:24:10'),
(20, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 53, '1', '2023-08-24 10:26:20', '2023-08-24 10:26:20'),
(21, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/zimxGqejDew?si=CjFabELsKfV2a-p-\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 53, '2', '2023-08-24 10:29:41', '2023-08-24 10:29:41');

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
(9, 'Kinh Dị', 'kinh-di', 'Kinh Dị', 1, '2022-12-07 16:32:30', '2022-12-07 16:32:30');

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
  `sotap` int(11) DEFAULT 1,
  `movie_resolution` int(11) DEFAULT NULL,
  `movie_subtitle` int(11) DEFAULT NULL,
  `genre_id` int(11) NOT NULL,
  `country_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `movie_about` text DEFAULT 'phimbo',
  `movie_year` text DEFAULT NULL,
  `movie_season` int(11) DEFAULT 0,
  `movie_time` text DEFAULT NULL,
  `movie_tags` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `movie_hot` int(11) DEFAULT NULL,
  `movie_count_views` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `movie`
--

INSERT INTO `movie` (`movie_id`, `movie_title`, `movie_topview`, `movie_en`, `movie_slug`, `movie_description`, `movie_trailer`, `movie_status`, `movie_image`, `sotap`, `movie_resolution`, `movie_subtitle`, `genre_id`, `country_id`, `category_id`, `movie_about`, `movie_year`, `movie_season`, `movie_time`, `movie_tags`, `created_at`, `updated_at`, `movie_hot`, `movie_count_views`) VALUES
(9, 'Cố gắng đón các cô gái trong ngục tối có sai không? Phần 2', 0, 'Is It Wrong to Try to Pick Up Girls in a Dungeon? Season 2', 'co-gang-don-cac-co-gai-trong-nguc-toi-co-sai-khong-phan-2', 'Orario là một thành phố khổng lồ với nhiều \"Dungeon\" - mê cung dưới lòng đất. Tại đây nhà thám hiểm Bell Cranel gặp nữ thần Steer của mình và cả hai bắt đầu một cuộc phiêu lưu mới. Nữ thần đánh dấu lại đó là \"câu chuyện của bộ tộc.\"', 'https://youtu.be/NyVYXRD1Ans', 1, 'uploads/movie/638cabfa80b46-co-gang-don-cac-co-gai-trong-nguc-toi-co-sai-khong-phan-2-54514-1-300x450.jpg', 1, 5, 0, 8, 2, 4, 'phimbo', '2022', 4, '25 phút /1 tập', NULL, '2023-08-25 07:42:44', '2023-08-25 07:42:44', 1, 0),
(10, 'Anna Vietsub - HD', 0, 'Anna', 'anna-vietsub-hd', 'Phim là câu chuyện xoay quanh nhân vật Yoo Mi . Yoo Mi mắc hội chứng rối loạn nhân cách chống đối xã hội, là một bệnh nhân có thói quen nói dối và niềm tin vào thế giới hư cấu không có thật. Bắt đầu từ một lời nói dối nhỏ, cô đã nhập vai hoàn hảo vào một người khác và sống cuộc đời hoàn toàn khác.\r\n\r\nHyun Joo là một người phụ nữ sống cuộc sống của mình, giữ mình trên tất cả mọi người, đối xử với họ không tử tế cũng không ác ý. Cô có một mối quan hệ căng thẳng với Yoo Mi. Ji Hoon là chồng của Yoo Mi, người có tham vọng và định hướng tương lai. Ji Won là một tiền bối đáng tin cậy, người duy nhất mà Yoo Mi tin tưởng.', NULL, 1, 'uploads/movie/Ket_LXW1-lDxVvRmpzqnSih0JZgw2IkCGQa7720.webp', 1, 1, 0, 4, 2, 3, 'phimle', '2022', 5, '133 phút', NULL, '2023-08-25 09:46:53', '2023-08-26 00:42:58', 1, 0),
(11, 'KHI EM 18', 1, 'When I\'m 18', 'khi-em-18', 'Khi Em 18 (18 Year Old Rikka Ono) kể về khoảnh khắc bước chân vào làng giải trí của thiên thần xinh đẹp sinh năm 2002 Nhật Bản Rikka Ono.', NULL, 1, 'uploads/movie/JBlkwM2jpbYqcVKIRLWt93r8v5Q4i0NgOyS5044.jpg', 1, 4, 0, 5, 4, 3, 'phimle', '2010', 15, '265 phút', NULL, '2023-08-25 09:48:12', '2023-08-26 23:51:21', 1, 5),
(22, 'BLEACH: HUYẾT CHIẾN NGÀN NĂM', 2, 'Bleach: Thousand-Year Blood War (2022)', 'bleach-huyet-chien-ngan-nam', 'Bleach: Huyết Chiến Ngàn Năm kể về mối thâm thù hàng nghìn năm giữa phe Thần Chết và các Quincy sẽ được hé lộ và giải quyết hết trong một lần. Tất cả các đội trưởng sẽ ra trận, Ichigo cũng thế. Cũng qua cuộc chiến này, Ichigo biết thêm về thân phận của mình và biết được câu chuyện về người mẹ quá cố.', NULL, 1, 'uploads/movie/638e1ff4afba8-Screenshot_2022-09-11_201832.png', 1, 0, 0, 8, 4, 4, 'phimle', NULL, 0, '25 phút / tập', 'xem phim Bleach: Huyết Chiến Ngàn Năm vietsub, phim Bleach: Thousand-Year Blood War vietsub, xem Bleach: Huyết Chiến Ngàn Năm vietsub online tap 1, tap 2, tap 3, tap 4, phim Bleach: Thousand-Year Blood War ep 5, ep 6, ep 7, ep 8, ep 9, ep 10, xem Bleach: Huyết Chiến Ngàn Năm tập 11, tập 12, tập 13, tập 14, tập 15, phim Bleach: Huyết Chiến Ngàn Năm tap 16, tap 17, tap 18, tap 19, tap 20, xem phim Bleach: Huyết Chiến Ngàn Năm tập 21, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, Bleach: Huyết Chiến Ngàn Năm tap cuoi, Bleach: Thousand-Year Blood War vietsub tron bo, review Bleach: Huyết Chiến Ngàn Năm netflix, Bleach: Huyết Chiến Ngàn Năm wetv, Bleach: Huyết Chiến Ngàn Năm phimmoi, Bleach: Huyết Chiến Ngàn Năm youtube, Bleach: Huyết Chiến Ngàn Năm dongphym, Bleach: Huyết Chiến Ngàn Năm vieon, phim keeng, bilutv, biphim, hdvip, hayghe, motphim, tvhay, zingtv, fptplay, phim1080, luotphim, fimfast, dongphim, fullphim, phephim, vtvgiaitri Bleach: Huyết Chiến Ngàn Năm full, Bleach: Thousand-Year Blood War online, Bleach: Huyết Chiến Ngàn Năm Thuyết Minh, Bleach: Huyết Chiến Ngàn Năm Vietsub, Bleach: Huyết Chiến Ngàn Năm Lồng Tiếng', '2023-08-23 04:24:44', '2023-08-23 04:24:44', 1, 0),
(42, 'BÍ MẬT CỦA CÔ HÀNG XÓM TRỞ THÀNH BẠN TÌNH', 0, 'Boku ni SeFri ga Dekita Riyuu Vietsub', 'bi-mat-cua-co-hang-xom-tro-thanh-ban-tinh', 'Cậu bé Anon vì một số chuyện gia đình nên phải chuyển tới căn hộ mới. Thật tình cờ khi ở bên cạnh có cô hàng xóm Hitomi vô cùng xinh đẹp và khiêu gợi. Vì biết rằng, một cô gái xinh đẹp và đã có chồng chắc chắn sẽ không bao giờ để ý tới mình. Nên Anon mỗi ngày chỉ dám ngó trộm sang ban công của cô Hitomi để xem cô ấy thay đồ. Mỗi đêm, cậu đều tưởng tượng tới hình bóng của cô Hitomi để quay tay. Cho tới một hôm bị cô Hitomi phát hiện, tưởng chừng như kèo này đi đời rồi. Thế nhưng cô ấy lại đề nghị sẽ giữ bí mật nếu Anon trở thành bạn tình của mình...', 'https://youtu.be/gg6M0AAlW7U', 1, 'uploads/movie/6391f2cd7a72b-4233Boku-ni-Sexfriend-ga-Dekita-Riyuu-Episode-2.jpg', 2, 4, 1, 6, 2, 4, 'phimbo', NULL, 0, '16 phút', 'ca,dsad,fqwf,qwqw,gwq', '2023-08-25 07:43:44', '2023-08-25 07:43:44', 1, 0),
(44, 'Chồng bất lực chốn trong tủ', 0, 'IPX-292 Helpless husband', 'chong-bat-luc-chon-trong-tu', 'Hai năm trước, Momo được giới thiệu vào bộ phận của chúng tôi, tôi được chỉ định hướng dẫn cho cô ấy. Tôi đã yêu Momo ngay từ cái nhìn đầu tiên. Sau khi lấy hết can đảm, cuối cùng tôi cũng dám rủ cô ấy đi hẹn hò. Một thời gian sau tôi tỏ tình với cô ấy và không lâu sau chúng tôi kết hôn. Momo là mối tình đầu của tôi và lần đầu tiên của tôi cũng là dành cho cô ấy. Tôi đã khóc khi một người phụ nữ xinh đẹp và hoàn hảo như Momo thực sự trở thành của tôi. Nhưng đến hiện tại, vì gặp tai nạn nên tôi chỉ có thể ở nhà, Momo phải vất vả đi kiếm tiền, sự tự tin của tôi ngày càng lớn dần, liệu tôi có xứng với cô ấy? \"Kết hôn với anh em có thực sự hạnh phúc không?\" Tôi thường xuyên hỏi Momo câu đó, lần nào cô ấy cũng trả lời là tất nhiên rồi. Nhưng dạo gần đây Momo dường như có chút đó hơi khác, thường xuyên về muộn và không nghe máy. Hôm nay cũng vậy, cô ấy dành nhiều thời gian hơn để lựa đồ và trang điểm. Có lẽ... hôm nay vợ tôi sẽ bị người đàn ông khác chiếm lấy. Để biết được sự thật, tôi để máy nghe lén vào trong túi sách của Momo. Và đúng như tôi nghĩ, Momo đã đến nhà của bạn trai cũ và cả hai cùng làm tình một cách điên dại. Tôi chưa bao giờ nghe cô ấy rên rỉ dâm đãng như vậy khi làm tình với tôi. Cảm giác thất bại nhưng không hiểu sao tôi lại thấy nứng vô cùng. Đến tối, tôi quyết định nói chuyện với Momo. Tôi không trách cô ấy, tôi chỉ đơn giản là không xứng được ở bên em. Tôi quyết định cả hai nên rời xa nhau, Momo liền lao đến tôi, thể hiện khả năng tình dục vô cùng thành thạo của cô ấy khiến tôi không thể ngờ được. Dù không nói nhưng tôi biết Momo không muốn phải xa tôi. Do đó tôi quyết định sẽ cho phép Momo và tên bạn trai cũ thỏa sức làm tình với nhau nhưng phải có sự chứng kiến của tôi, vì tôi cũng cảm thấy nứng vô cùng khi nhìn vợ mình bị người khác đụ. Sau khi những giây phút thăng hoa qua đi, tôi liền tự hỏi, liệu đây có phải là những gì tôi muốn?', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/vQFEzw1pLIk\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 1, 'uploads/movie/6391f832ce714-8494Screenshot 2022-10-04 234408.png', 4, 0, 0, 4, 4, 2, 'phimle', NULL, 0, '255 phút', 'dsad,dsad,dsada', '2022-12-09 18:46:52', '2023-08-27 19:46:38', 1, 4),
(45, 'Xem phim VỊ SẾP ƯỚT ÁT', 0, 'My Boss Is Very Wet', 'xem-phim-vi-sep-uot-at', 'Khi một anh nhân viên đang đi ra ngoài gặp khách hàng cùng sếp nữ của mình là Minami Kojima thì bất chợt trời đổ mưa to. Cả người anh và cô ấy đều ướt sũng. Cứ như vậy thì cả hai sẽ bị cảm lạnh nên sếp đã đề nghị trú mưa tại khách sạn gần đó. Do bị dính nước mưa nên bộ đồ công sở của cô ấy dính sát vào cơ thể làm lộ ra thân hình quyến rũ cùng chiếc áo lót tuyệt đẹp. Nhìn cô ấy ngồi trên giường như vậy làm anh nhân viên không kiềm chế được mà chiếm lấy cô ấy. Lúc đầu cô ấy cũng chống cự nhưng về sau cô ấy cũng cô ấy cũng hoà vào cuộc chơi trong suốt 3 tiếng ở lại khách sạn…', NULL, 1, 'uploads/movie/639355f701847-1745Capture.png', 2, 4, 0, 3, 4, 3, 'phimle', NULL, 0, '255 phút', 'd,dsad,sadsa,dr,wqf,qw,q', '2022-12-09 15:36:23', '2022-12-09 15:36:23', 1, 0),
(46, 'MỐI TÌNH NGANG TRÁI', 0, 'Crossover Love', 'moi-tinh-ngang-trai', 'Mẹ mất sớm làm cho cha của Mikami Yua phải sống trong cảnh giường đơn chiếu chiếc không người bầu bạn. Còn Mikami Yua thì càng lớn càng giống mẹ cô. Cũng khuôn mặt đó, cũng dòng máu đó, và đặc biệt thân hình đó càng ngày càng đẹp, thậm chí có phần đẹp hơn cả mẹ cô. Nhìn mà xem, bộ ngực to lớn kia mẹ cô làm sao mà bằng. Bờ mông vừa to vừa tròn kia mẹ cô lại càng không bằng. Thủ hỏi một anh gà trống nuôi con, bị cấm dục nhiều năm như thế mỗi khi trông thấy làm sao mà chịu được. Cả Yua Mikami cũng vậy, cô chỉ quen thuộc với người đàn ông duy nhất là cha mình, nên tình cảm cô dành cho cha có phần vượt mức bình thường. Liệu mối tình ngang trái giữa cha và con gái này sẽ đi về đâu.', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/vQFEzw1pLIk\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 1, 'uploads/movie/6393729338b77-2812Capture.png', 5, 4, 0, 6, 2, 2, 'phimle', NULL, 0, '150 phút', 'dsd,dsd,sfs,gsag,sdsa', '2022-12-09 17:41:04', '2023-08-27 19:31:19', 1, 2),
(47, 'CHỌN CHỊ GÁI LÀM VỢ', 0, 'Ane Yome Quartet Vietsub', 'chon-chi-gai-lam-vo', 'Một người em trai phải chọn một trong những người chị của cậu ấy làm vợ, trước kì nghỉ hè. Liệu cậu ấy sẽ chọn ai đây?', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/vQFEzw1pLIk\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 1, 'uploads/movie/63937318e05a5-3671Lovely-Day-Boku-to-Kanojo-no-Nana-Nichikan-250x350.jpg', 2, 2, 0, 6, 4, 4, 'phimle', NULL, 0, '255 phút', 'dd,a,dwf,fwqv,cxz,z', '2023-08-25 07:42:04', '2023-08-25 07:42:04', 1, 0),
(48, 'NỮ ANH HÙNG SYLVIA LÊN ĐƯỜNG LÀM NHIỆM VỤ', 0, 'Renseijutsushi Colette no H na Sakusei Monogatari Vietsub', 'nu-anh-hung-sylvia-len-duong-lam-nhiem-vu', 'Colette là một dược sư mới trong thị trấn, trong lần nhận ủy thác thì bắt gặp nữ anh hùng Sylvia. Thế là hai người cùng nhau lên đường làm nhiệm vụ. Tuy nhiên, họ lại bắt gặp một con quái thú khổng lồ với con cặc to bự trên đường làm nhiệm vụ...', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/-ZeBeZpnpZ4\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 1, 'uploads/movie/63937ac5ea6d2-2943h8VJLNf.jpg', 6, 4, 0, 5, 4, 4, 'phimle', NULL, 0, '17 phút', 'dd,asd,sad,ww,qfwq,fwqv,', '2023-08-25 07:43:09', '2023-08-25 07:43:09', 1, 0),
(49, '100 ĐIỀU TÔI MUỐN LÀM TRƯỚC KHI TRỞ THÀNH XÁC SỐNG', 0, 'Kanojo ga Yatsu ni Idakareta Hi Vietsub', '100-dieu-toi-muon-lam-truoc-khi-tro-thanh-xac-song', '100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống kể về một thanh niên 24 tuổi làm việc quá sức cuối cùng quyết định tận hưởng cuộc sống và lập danh sách việc muốn làm khi thây ma làn tràn khắp đất nước.', 'https://www.youtube.com/embed/I9MCAtyoq84?si=Angn01HD0POF6c6R', 1, 'uploads/movie/64c27cdf6d54a-100-dieu-toi-muon-lam-truoc-khi-tro-thanh-xac-song.jpg', 12, 0, 1, 8, 4, 4, 'phimbo', NULL, 0, '25 phút', 'xem phim 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống vietsub, phim Zom 100: Bucket List of the Dead vietsub, xem 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống vietsub online tap 1, tap 2, tap 3, tap 4, phim Zom 100: Bucket List of the Dead ep 5, ep 6, ep 7, ep 8, ep 9, ep 10, xem 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống tập 11, tập 12, tập 13, tập 14, tập 15, phim 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống tap 16, tap 17, tap 18, tap 19, tap 20, xem phim 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống tập 21, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống tap cuoi, Zom 100: Bucket List of the Dead vietsub tron bo, review 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống netflix, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống wetv, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống phimmoi, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống youtube, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống dongphym, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống vieon, phim keeng, bilutv, biphim, hdvip, hayghe, motphim, tvhay, zingtv, fptplay, phim1080, luotphim, fimfast, dongphim, fullphim, phephim, vtvgiaitri 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống full, Zom 100: Bucket List of the Dead online, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống Thuyết Minh, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống Vietsub, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống Lồng Tiếng', '2023-08-24 08:35:49', '2023-08-24 08:35:49', 1, 0),
(50, 'Lại Chén Con Gái Của Đồng Đội', 0, 'Big Ass Married Woman', 'lai-chen-con-gai-cua-dong-doi', 'Chồng thường xuyên phải đi công tác vắng nhà khiến cho Yu Shinoda luôn trong trạng thái khát tình. Cô ước mong được một lần thỏa thích làm chuyện chăn gối với chồng nhưng không được. Một ngày, cô đang xài iPhone chụp ảnh tự sướng ngoài cửa thì bắt gặp cậu sinh viên Yuki mới đi học về. Xấu hổ quá, cô chạy vào nhà mà đánh rơi điện thoại. Yuki nhặt được và đem trả lại nó cho cô. Trong lúc vô tình, hai người lại cuốn lấy nhau không rời.', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/H2C1bIC5S6s\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 1, 'uploads/movie/64c27ba400b49-lai-chen-con-gai-cua-dong-doi_62185b1cd74be.jpeg', 1, 4, 0, 6, 4, 3, 'phimle', NULL, 0, '120 phút', 'đ,,a,dá,gqg,weq,gqw,xzc,', '2023-07-27 14:13:56', '2023-07-27 14:13:56', 1, 0),
(51, 'Dĩnh Nhi Bị Mất Trí Nhớ', 0, 'BF-672 The neighbor\'s wife asked to chase insects for her and the end', 'dinh-nhi-bi-mat-tri-nho', 'Cô gái hàng xóm là một người vô cùng xinh đẹp. Ngay từ lần đầu tiên gặp gỡ, tôi đã bị vẻ đẹp của cô ấy hấp dẫn. Nhưng có vẻ ham muốn tình dục của người phụ nữ này vô cùng lớn. Mỗi tối tôi đều nghe thấy tiếng rên rỉ khi làm tình của cô ấy. Và sáng nào cũng có một người đàn ông lạ mặt khác nhau bước ra khỏi căn hộ bên cạnh. Dường như cô ấy cũng để ý tới tôi, liên tục đưa những bộ phận nhạy cảm của mình gần sát vào người tôi, cố tình phơi bộ ngực khổng lồ và chiếc quần lót quyến rũ của cô ấy ra trước mắt tôi! Và một ngày, bỗng dưng cô ấy tỏ vẻ hoảng sợ và nhờ tôi qua nhà để giúp đuổi côn trùng. Con trùng thì không thấy mà chỉ thấy cô ấy cố tình làm lộ quần lót ra trước mặt tôi! Con cặc của tôi nhanh chóng cương cứng lên và không để vụt mất cơ hội này, cô ấy liền cởi quần của tôi ra và bú cặc cho tôi! Dường như con cặc của tôi đúng hợp với khẩu vị của cô ấy. Nhưng ngày sau, tôi liên tục bị cô ấy quyến rũ hết lần này tới lần khác. Và khi tôi không thể kiềm chế được trước vẻ đẹp hoàn mỹ của cô hàng xóm, những ngày tháng bị vắt kiệt tinh trùng của tôi bắt đầu...', 'https://www.youtube.com/embed/eaEtpdnl3Nw', 1, 'uploads/movie/64c27ac6354b8-dinh-nhi-bi-mat-tri-nho_62185bf7e8347.jpeg', 1, 4, 0, 4, 4, 3, 'phimle', NULL, 0, '255 phút', 'd,sdsa,gwqg,qewq,wq,xz,xzcsacs,dsa,', '2023-07-27 14:10:14', '2023-07-27 14:10:14', 1, 0),
(52, '1LDK + JK Ikinari Doukyo', 0, '1LDK + JK Ikinari Doukyo', '1ldk-jk-ikinari-doukyo', 'Akane Misaki has decided to start living alone. She feels a sense of discomfort due to the abundance of her belongings in her small room, but she thinks it’s because of the small space and starts to unpack her clothes. After a while, the door opens, and an unfamiliar man appears. The man’s name is Ken Hazama; according to the landlord, due to a contract mistake, they ended up in the same room. The next vacancy is a week later, so until then, Akane and Hazama will have to share the room. 1LDK + JK Ikinari Doukyo? Micchaku!? Hatsu Ecchi!!? Episode 1\r\n\r\nAlthough it’s an unfavorable situation for Akane, the first day passes without significant issues, and they welcome the night. As it turns out, the two of them have to share one futon to sleep. Akane, facing an unusual situation, has trouble falling asleep. The alluring voice coming from the next room is unmistakably that of someone having an intimate moment, even inexperienced Akane realizes this. As she continues to listen to the voice, Akane’s hand, despite Hazama sleeping next to her, reaches her own lower body.', 'https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g', 1, 'uploads/movie/64e6d738efd4d-1LDK-JK-Ikinari-Doukyo-Micchaku-Hatsu-Ecchi-Episode-1.jpg', 10, 4, 0, 8, 4, 4, 'phimbo', '2000', 0, '25 phút', 'Breasts Censored Deflowering Manga Masturbation Nudity Pornography', '2023-08-25 08:21:01', '2023-08-25 08:21:01', 1, 0),
(53, 'Anehame: Không đời nào chồng tôi có thật', 0, 'Anehame: Ore no Hatsukoi ga Jisshi na Wake ga Nai', 'anehame-khong-doi-nao-chong-toi-co-that', 'A beautiful girl who earns pocket money by inviting her with a brand uniform on the show card!\r\nNamaiki virgin who is punished just because she has a friend who is a serious girl who usually works for such a daddy activity!\r\nA new brand beautiful girl’s daddy active girl is scooped up with an uncle stick !!\r\nBehind the face for adults who are serious honor students, skillfully invite them to earn pocket money!\r\nDaddy who has a daughter in the rough earning of beautiful girls from assistance to support is mourning and angry!\r\nDirty limbs and greedy show off the beauty virgin brand of the bill user forcibly defeated!\r\n[nur]パパ喝ッ！ ～生イキ濯ぐ恥貝の膜開け～', 'https://www.youtube.com/embed/zimxGqejDew?si=AgU3gji6vuUmDwvV', 1, 'uploads/movie/64e6ffef3de39-2668141.jpg', 10, 4, 0, 4, 4, 4, 'phimbo', NULL, 0, '100', 'LARGE BREASTS Novel Nudity', '2023-08-24 10:28:05', '2023-08-24 10:28:05', 1, 0),
(54, 'Tiếng sét ái tình với anh thợ chụp ảnh', 0, 'ADN-212', 'tieng-set-ai-tinh-voi-anh-tho-chup-anh', 'ADN-212 tiếng sét ái tình với anh thợ chụp ảnh', NULL, 1, 'uploads/movie/64e74b86bb66e-bcOMaz_CKjrnZUXQe8HugpJ4q9oxkTRB5w7.jpg', 1, 2, 0, 6, 4, 3, 'phimle', '2000', 0, '2 Tiếng', 'ADN-212 tiếng sét ái tình với anh thợ chụp ảnh', '2023-08-27 02:44:27', '2023-08-27 19:31:03', 1, 5005274),
(55, 'Cô hàng xóm đã có chồng và những cậu sinh viên cạnh bên', 0, 'The neighbor has a husband and the students next to her', 'co-hang-xom-da-co-chong-va-nhung-cau-sinh-vien-canh-ben', 'Nhân vật chính là một sinh viên đại học sống một cuộc sống không có ước mơ hay hy vọng. Khi một ngày nọ, một phụ nữ xinh đẹp chuyển đến sống bên cạnh, và tình cờ là cô ấy luôn hứng tình.', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen></iframe>', 1, 'uploads/movie/64e74d86d7fd4-SEGXLton0zYsmWev5uCQg4AyP7-r6cVZkHR.jpg', 1, 0, 0, 2, 4, 2, 'phimle', NULL, 0, '2 Tiếng', 'Tsumugi Akari', '2023-08-24 12:31:02', '2023-08-24 12:31:02', 1, 0),
(56, 'Tham gia vào đoàn làm phim', 0, 'Join the film crew', 'tham-gia-vao-doan-lam-phim', 'Phỏng vấn em gái xinh muốn tham gia vào đoàn làm phim', 'https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g', 1, 'uploads/movie/64e74dfc08679-kRxv2C8iwPQya6L3ofrBEIlnKTpGhO74j-A.jpg', 1, 0, 0, 2, 4, 3, 'phimle', NULL, 0, '2 Tiếng 3 phút', 'Đi Làm, Diễn viên', '2023-08-24 12:33:00', '2023-08-24 12:33:00', 1, 0),
(57, 'Em thu ngân cực trắng trẻo', 0, 'I\'m a very white cashier', 'em-thu-ngan-cuc-trang-treo', 'Lần đầu ra mắt phim của em Kanon Ibuki. Hiện đang làm nhân viên thu ngân của cửa hàng quần áo siêu dễ thương với bộ ngực khủng và làn da trắng đẹp.', '...', 1, 'uploads/movie/64e74fedca22d-KdcWsX6mGzAlajPpLu-b89kBMrVIf720DN3.jpg', 1, 0, 0, 4, 4, 2, 'phimle', '2023', 0, '2 Tiếng 45 phút', 'Gái Xinh Debut', '2023-08-25 09:47:17', '2023-08-27 19:30:58', 1, 1),
(58, 'Mối tình cô và trò', 0, 'Her and her relationship', 'mói-tình-co-và-trò', 'Một cơn bão rất lớn đổ bộ vào Nhật Bản, trường của Yua luôn đưa ra quyết định chậm trễ và vẫn học bình thường. Do đợi chồng tới đón nên Yua đã ở lại trường tới muộn, đang định trở về thì Uchida, học sinh của cô đội mưa trở lại trường do các tuyến tàu điện bị ngừng hoạt động. Vì là một giáo viên nên Yua có trách nhiệm phải quan tâm tới học sinh của mình. Cô đưa quần áo khác cho Uchida thay và \"vô tình\" cô đã trông thấy cơ thể lực lưỡng, đầy cơ bắp của cậu khiến cô nóng lên... Yua luôn có tình cảm với Uchida nhưng đến tận lúc này cô mới thể hiện ra cảm xúc thật của mình...!!!', '...', 1, 'uploads/movie/64e750e88ae7b-zTE21IoJbv0URKBNaFMrH_86um4xSYhcn9p.jpg', 1, 0, 0, 2, 4, 2, 'phimle', '2023', 0, '2 Tiếng 3 phút', 'Cô giáo', '2023-08-24 12:45:28', '2023-08-24 21:51:05', 1, 0),
(59, 'Người mẫu nhật bản', 0, 'Idol Japan', 'nguoi-mau-nhat-ban', 'Người mẫu thế giới', 'https://www.youtube.com/embed/zimxGqejDew?si=AgU3gji6vuUmDwvV', 1, 'uploads/movie/64e86f6a14130-nXHyrG0RP5-CAUxOWpZNKDeoS47M6FTEIQd.webp', 1, 0, 0, 4, 4, 3, 'phimle', NULL, 0, '2 Tiếng 3 phút', 'aaaaa', '2023-08-25 09:07:54', '2023-08-26 20:24:14', 1, 2),
(60, 'Không kiềm chế được trước cô đồng nghiệp', 0, 'Can\'t hold back in front of her colleague', 'khong-kiem-che-duoc-truoc-co-dong-nghiep', 'Tôi đã đưa một đồng nghiệp về chỗ của tôi sau khi cô ấy đã hơi quá tay trong bữa tiệc mừng năm mới của chúng tôi. Tôi đề nghị cô ấy đi tắm và thay quần áo, nhưng khi tôi nhận thấy cô ấy không mặc đồ lót... Tôi đã không thể kiềm chế bản thân và chúng tôi quấn lấy nhau.', 'https://www.youtube.com/embed/bIGyZ82thcs?si=r2Rlo5kfvMtspa-g', 1, 'uploads/movie/64e87165883b2-1ycLkbp05MWoedwJj6vGtf8FqgXKiE42naO.webp', 1, 0, 0, 4, 4, 2, 'phimle', '2011', 0, '2 Tiếng 45 phút', 'Hoa hậu', '2023-08-25 09:47:34', '2023-08-27 03:43:35', 1, 0),
(61, 'Nữ sinh ngây thơ đi xin việc bị chủ nhà dụ dỗ', 0, 'Innocent female student who applied for a job was seduced by her landlord', 'nu-sinh-ngay-tho-di-xin-viec-bi-chu-nha-du-do', 'Vừa tốt nghiệp đại học, Emiri Suzuhara đã quyết định tìm kiếm một công việc để có thể ổn định cuộc sống và chăm lo cho bản thân. May thay cô đã tìm được một công việc rất phù hợp với ngoại hình của mình- một khuôn mặt cực kì xinh đẹp và body nuột nà không kém gì những cô người mẫu, đó là nghề diễn viễn. Sau một khoảng thời gian nộp hồ sơ xin việc thì cuối cùng nhà tuyển dụng cũng hẹn gặp mặt cô. Nhận thấy cô quá “ngon” so với trí tưởng tượng, anh ta đã đưa ra một gợi ý rằng cô nên theo anh ta về nhà riêng để trao đổi công việc được thuận tiện hơn. Vì quá ngây thơ nên cô một mực tin theo cho đến khi mọi việc đi quá ngoài tầm kiểm soát thì lúc này cô hối hận cũng đã muộn. Tại đây, hắn đã giở trò đồi bại cưỡng hiếp cô, vì quá yếu ớt nên cô không thể nào kháng cự được với tên lưu manh lực lưỡng kia được. Thì ra tuyển dụng nhân viên chỉ là bề nổi của công ty này, ẩn sâu bên trong chính là những tên háo sắc khốn nạn đang nhăm nhe lừa đảo hiếp dâm những cô gái xinh đẹp.', '...', 1, 'uploads/movie/64e871c2a1cd9-rApGoZl87SKB2YhjwecankXvLE-IyixFdqO.jpg', 1, 0, 0, 4, 4, 3, 'phimle', NULL, 0, '2 Tiếng 44vphút', 'aaaa', '2023-08-25 09:17:54', '2023-08-25 09:17:54', 1, 0),
(62, 'Cậu con rể làm mẹ vợ có bầu trong chuyến đi du lịch', 0, 'The son-in-law became a pregnant mother-in-law during a trip', 'cau-con-re-lam-me-vo-co-bau-trong-chuyen-di-du-lich', 'Bố vợ vì muốn mau gặp cháu ngoại nên muốn Ken cố gắng kiềm chế một tháng, tận dụng chuyến du lịch suối nước nóng cùng gia đình để cùng vợ có một đứa con. Nhưng khi đến nơi, vợ của cậu lại không chịu dù Ken có cầu xin như thế nào đi chăng nữa. Đang đi qua nhà tắm thì Ken nhìn thấy mẹ vợ, cơ thể tuyệt đẹp của cậu cộng thêm cơn nứng đã khiến Ken mất trí. Cậu lao vào ôm lấy mẹ, xả hết toàn bộ tinh trùng tích lũy được cả tháng nay vào trong lồn của mẹ vợ! Vì chồng đã lớn tuổi nên Kanna từ lâu cũng không được thỏa mãn chuyện tình dục. Khả năng tình dục của Ken lại vô cùng siêu việt, cậu đụ cô không ngừng nghỉ, mỗi cú nhấp của cậu khiến cô như lên chín tầng mây. Và rồi, trong suốt khoảng thời gian ở đây, hai người liên tục lén lút đụ nhau, cơ thể gần như không bao giờ tách rời. Đến khi trở về, cháu ngoại chưa thấy nhưng bố vợ lại nhận thêm được một đứa con...', '...', 1, 'uploads/movie/64e872168bf12-Pb2Dwx4QN-ME9XefOFqphrcTnL8y6YBRvCi.jpg', 1, 0, 0, 2, 4, 2, 'phimbo', NULL, 0, '2 Tiếng 45 phút', 'aaaaa', '2023-08-25 09:19:18', '2023-08-25 09:19:18', 1, 0),
(63, 'Khi tôi về quê thăm người thân', 0, 'when I visit my family', 'khi-toi-ve-que-tham-nguoi-than', 'Chàng trai này trở về thăm quê hương sau 10 năm vắng bóng. Tại đây, anh cũng gặp lại người bạn cũ Tanaka Nene. Và người ta cũng nhận thấy rằng cô ấy rất khiêu gợi.', '...', 1, 'uploads/movie/64e9bb493875f-COFvyuBfWEDprm2lUL3hSztqYgnwAkcZej6.webp', 1, 4, 0, 4, 4, 2, 'phimle', '2011', 0, '2 Tiếng', '....', '2023-08-27 02:44:18', '2023-08-27 03:43:06', 1, 0),
(64, '2 Chị em', 0, 'Sister', '2-chi-em', '...', '...', 1, 'uploads/movie/64e9bcbe9ce11-3457320519163_1176100823015669_2318245780709492052_n-ink.jpeg', 1, 1, 1, 5, 4, 4, 'phimbo', '2007', 0, '25 phút', '...', '2023-08-27 02:44:07', '2023-08-27 19:30:39', 1, 2),
(65, 'Em nữ sinh lả lơi đễ thương', 0, 'Cute and lazy schoolgirl', 'em-nu-sinh-la-loi-de-thuong', 'IPX-607 Hey. Do You Have Sex? Mechakawa Uniform Beautiful Girl And Pakopako School Sexual Activity. Amatsuka Amu là một cô nữ sinh xinh đẹp đang ở độ tuổi sung mãn nhấn của con gái. Tuy nhiên vì chỉ mãi học nên năng lượng ham muốn trong Amatsuka rất dồi dào, cô luôn muốn được giải phóng nó mỗi ngày . Thế nhưng gia đình cô bé lại quá khắt khe nên không cho cô bé có người yêu . Vậy là Amatsuka đã nghĩ ra một cách để có thể thoả mãn được bản thân đó là giả vờ học thêm cùng cậu lớp trưởng may mắn để... Có những hôm cô bé còn nhờ thầy dạy kèm bộ môn sinh lý, thậm chí cô còn 1 mình sau giờ học để cùng bác lao công tốt bụng... .', '...', 1, 'uploads/movie/64ea1ecb7dd2b-WxubyDekEUQO4917lpcaY5dJtLg26sIq-0R.webp', 1, 0, 0, 4, 4, 5, 'phimle', '2004', 0, '2 Tiếng 45 phút', '...', '2023-08-27 02:43:54', '2023-08-27 19:30:44', 1, 1),
(66, 'Cô làm tim em tan chảy', 0, 'You make my heart melt', 'co-lam-tim-em-tan-chay', 'PX-247 Kiss Me Deeply Till I Melt. A Beautiful Female Teacher is Sloppy, Wet, Kisses And Her Class On Seduction. Nanami Misaki là một cô giáo trẻ vô cùng xinh đẹp và dễ thương. Nanami rất gần giũ với mọi học trò mà cô dạy. Dù mới ra trường những kỹ năng của Nanami thì vô cùng toàn diện, hiếm có tiếc học nào mà các cậu nam sinh không chăm chú lắng nghe Nanami giảng, không biết họ đang tập trung vào bài giảng hay là cái cơ thể vô cùng quyến rũ của cô giáo Nanami . Không chỉ dừng lại ở đó Nanami còn rất quan tâm đến mọi hoạt động tâm sinh lý của các cậu nam sinh đang ở tuổi mới lớn, đang đối mặt với vô vàng sự cám dỗ ngoài kia, liệu rằng Nanami sẽ giúp đỡ các cậu nam sinh của mình như thế nào đây .', '...', 1, 'uploads/movie/64ea1fbf4b2c4-901xigw4b6v-7rVWRFYcIXUJeAfNl5_EuC8.webp', 3, 3, 1, 4, 4, 5, 'phimbo', '2008', 0, '2 Tiếng 3 phút', '...', '2023-08-27 02:43:42', '2023-08-27 03:43:16', 1, 0),
(67, 'CHUYỆN CẤM DỤC', 0, 'Forbidden Sex Story', 'chuyen-cam-duc', 'Phát hiện chồng ngoại tình, cô chị dâu Riho Fujimori đã bỏ nhà và tới nhà người em ở nhờ. Trong thời gian này vợ của người em liền cấm dục ông chồng của mình vì sợ ảnh hưởng đến chị dâu. Thế nhưng cô chị dâu dường như không biết ý nên cứ ở lỳ hơn tháng trời. Đã thế còn mặc những bộ đồ mỏng manh, không hề có đồ lót khiến ông em dần chạm tới giới hạn của sức chịu đựng. Và nhân lúc vợ vắng nhà, ông em và chị cùng uống rượu, hơi rượu khiến ông em không thể kiềm chế được nữa mà lao tới chị, giải phóng toàn bộ sự bức bối mà cả tháng nay phải chịu đựng.', '...', 1, 'uploads/movie/64eb26a9dd18f-37Capture.png', 1, 0, 0, 2, 4, 3, 'phimle', '2000', 0, '150 phút', '...', '2023-08-27 10:34:17', '2023-08-27 03:43:01', 1, 7659),
(68, 'VỢ TÔI ĐI HỌC BƠI', 0, 'My Wife Takes Swimming Lessons', 'vo-toi-di-hoc-boi', 'Nao và chồng đã kết hôn được vài năm. Chồng cô ngày càng lạnh nhạt và ít quan tâm tới cô hơn hồi mới cưới. Nao cảm thấy vô cùng cô đơn khi chồng cô dường như ngày càng xa cách cô. Sắp tới là sinh nhật chồng cô, Nao muốn nhờ dịp này để quan hệ vợ chồng hai người trở nên tốt hơn. Vì muốn được đẹp nhất vào ngày hôm đó, Nao đã đến lớp dạy bơi trên tờ quảng cáo. Nao dần bị thu hút bởi sự tốt bụng, quan tâm của anh HLV dạy bơi đẹp trai của cô. Khi chồng cô luôn xa lánh cô, thậm chí bữa tối chúc mừng sinh nhật mà cô dành cho anh mà anh cũng không đến. Quá thất vọng, Nao tìm đến HLV dạy bơi của cô, người duy nhất có thể sưởi ấm con tim cô lúc này…', '...', 1, 'uploads/movie/64eb272e30263-9734Capture.png', 1, 2, 1, 3, 4, 3, 'phimle', '2016', 16, '200 phút', '...', '2023-08-27 10:36:30', '2023-08-27 19:04:21', 1, 99996),
(69, 'Cô gái mới lớn', 0, 'Sexy girl', 'co-gai-moi-lon', 'MIDV-153 Summer of being lasciviously fucked by my niece who grew up to be a sassy little bitch covered in sweat Rikka Ono. Hè này tôi lên nhà ông anh trai chơi vài tuần tuy nhiên lại trúng ngay dịp anh ấy đi công tác, ở nhà chỉ còn mỗi tôi và đứa cháu gái mới lớn Rikka. Thật sự là sau vài năm không gặp mà  Rikka dạo này trông xinh xắn đáng yêu và ra dáng thiếu nữ thật rồi . Tuy nhiên con bé con rất trẻ con và tinh nghịch, thế là 2 tuần tôi phải làm nhiệm vụ chăm sóc Rikka chứ không được đi chơi đâu cả . Tôi cứ nghĩ rằng chuyện này sẽ đơn giản tuy nhiên ngay sau khi anh trai tôi đi công tác Rikka đã bắt đầu lộ rõ bản chất của một cô tiểu dâm nữ . Tôi thật sự không thể nào tin được rằng chuyện này lại xảy ra với mình các ông ạ .', '...', 1, 'uploads/movie/64eb288a5de3f-WLbEoCF_1e7gdHVlxns-4mKUfBO2rzA53QM.webp', 5, 2, 1, 2, 4, 2, 'phimbo', '2003', 0, '2 Tiếng 45 phút', '...', '2023-08-27 10:42:18', '2023-08-27 19:36:32', 1, 14600),
(70, 'Liên tục bị sếp của chồng', 0, 'Constantly being bullied by her husband\'s boss', 'lien-tuc-bi-sep', 'Liên tục bị sếp của chồng làm tình – Nanase Asahina', '...', 1, 'uploads/movie/64ecc8d9ed9da-cqmPrwKWJ3TC_I7RX8paOQViuZFsjSgE-bo.webp', -1, 4, 0, 3, 4, 2, 'phimbo', NULL, 0, '2 Tiếng 3 phút', '...', '2023-08-28 16:18:33', '2023-08-28 16:18:33', 1, 87398);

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
(117, 70, 4, '2023-08-28 16:18:34', '2023-08-28 16:18:34');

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
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Trần Minh Chiến', 'tranchien021@gmail.com', NULL, '$2y$10$WCohDfcmqisLvR35PjThvuFT3du1R5fOeaiu3UkfJ1K68SzRgDZhe', NULL, '2022-12-01 08:50:39', '2022-12-01 08:50:39');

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
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `country`
--
ALTER TABLE `country`
  MODIFY `country_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `episode`
--
ALTER TABLE `episode`
  MODIFY `episode_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `genre`
--
ALTER TABLE `genre`
  MODIFY `genre_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `info`
--
ALTER TABLE `info`
  MODIFY `info_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `movie`
--
ALTER TABLE `movie`
  MODIFY `movie_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT for table `movie_genre`
--
ALTER TABLE `movie_genre`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=118;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

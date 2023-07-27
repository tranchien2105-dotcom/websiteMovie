-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 27, 2023 at 04:42 PM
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
(2, 'Phim thuyết minh', 'phim-thuyet-minh', 'Hehe', 1, 1, '2022-12-03 03:04:19', '2022-12-04 05:34:13'),
(3, 'Phim cấp 3', 'phim-moi', 'Phim', 0, 1, '2022-12-03 03:54:52', '2022-12-04 05:34:13'),
(4, 'Phim hoạt hình', 'phim-hoat-hinh', 'Phim hoạt hình', 2, 1, '2022-12-03 07:49:50', '2022-12-04 05:34:13');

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
(3, '<iframe width=\"100%\" height=\"500\" src=\"https://www.youtube.com/embed/oKo612hrjnk\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 25, '1', '2022-12-08 18:15:41', '2022-12-09 08:29:21'),
(8, '<iframe width=\"100%\" height=\"500\" src=\"https://www.youtube.com/embed/C3GqqnJ9ID0\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 45, '1', '2022-12-09 15:57:48', '2022-12-09 15:57:48'),
(10, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/oKo612hrjnk\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 44, 'HD', '2022-12-10 13:45:30', '2022-12-10 13:45:30'),
(11, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/H2C1bIC5S6s\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 49, '1', '2022-12-10 14:58:57', '2022-12-10 14:58:57'),
(12, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/S9WM1-NVO_c\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 49, '2', '2022-12-10 14:59:25', '2022-12-10 14:59:25'),
(13, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/S9WM1-NVO_c\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 48, 'HD', '2022-12-10 15:29:41', '2022-12-10 15:29:41'),
(14, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/H2C1bIC5S6s\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 48, 'fullHD', '2022-12-10 15:30:16', '2022-12-10 15:30:16'),
(15, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/oKo612hrjnk\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 50, 'Cam', '2022-12-10 15:49:27', '2022-12-10 15:49:27'),
(16, '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/eaEtpdnl3Nw\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 51, 'HDCam', '2022-12-10 15:59:52', '2022-12-10 15:59:52');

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
  `movie_hot` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `movie`
--

INSERT INTO `movie` (`movie_id`, `movie_title`, `movie_topview`, `movie_en`, `movie_slug`, `movie_description`, `movie_trailer`, `movie_status`, `movie_image`, `sotap`, `movie_resolution`, `movie_subtitle`, `genre_id`, `country_id`, `category_id`, `movie_about`, `movie_year`, `movie_season`, `movie_time`, `movie_tags`, `created_at`, `updated_at`, `movie_hot`) VALUES
(9, 'Cố gắng đón các cô gái trong ngục tối có sai không? Phần 2', 0, 'Is It Wrong to Try to Pick Up Girls in a Dungeon? Season 2', 'co-gang-don-cac-co-gai-trong-nguc-toi-co-sai-khong-phan-2', 'Orario là một thành phố khổng lồ với nhiều \"Dungeon\" - mê cung dưới lòng đất. Tại đây nhà thám hiểm Bell Cranel gặp nữ thần Steer của mình và cả hai bắt đầu một cuộc phiêu lưu mới. Nữ thần đánh dấu lại đó là \"câu chuyện của bộ tộc.\"', 'https://youtu.be/NyVYXRD1Ans', 1, 'uploads/movie/638cabfa80b46-co-gang-don-cac-co-gai-trong-nguc-toi-co-sai-khong-phan-2-54514-1-300x450.jpg', 1, 5, 0, 2, 2, 2, 'phimle', '2022', 4, '25 phút /1 tập', NULL, '2022-12-03 17:18:55', '2023-01-27 08:44:27', 1),
(10, 'Anna Vietsub - HD', 0, 'Anna', 'anna-vietsub-hd', 'Phim là câu chuyện xoay quanh nhân vật Yoo Mi . Yoo Mi mắc hội chứng rối loạn nhân cách chống đối xã hội, là một bệnh nhân có thói quen nói dối và niềm tin vào thế giới hư cấu không có thật. Bắt đầu từ một lời nói dối nhỏ, cô đã nhập vai hoàn hảo vào một người khác và sống cuộc đời hoàn toàn khác.\r\n\r\nHyun Joo là một người phụ nữ sống cuộc sống của mình, giữ mình trên tất cả mọi người, đối xử với họ không tử tế cũng không ác ý. Cô có một mối quan hệ căng thẳng với Yoo Mi. Ji Hoon là chồng của Yoo Mi, người có tham vọng và định hướng tương lai. Ji Won là một tiền bối đáng tin cậy, người duy nhất mà Yoo Mi tin tưởng.', NULL, 1, 'uploads/movie/638cabac14f13-anna-7572-1-300x450.jpg', 1, 1, 0, 2, 2, 2, 'phimle', '2022', 5, '133 phút', NULL, '2022-12-03 17:21:29', '2022-12-06 10:06:28', 1),
(11, 'KHI EM 18', 1, 'When I\'m 18', 'khi-em-18', 'Khi Em 18 (18 Year Old Rikka Ono) kể về khoảnh khắc bước chân vào làng giải trí của thiên thần xinh đẹp sinh năm 2002 Nhật Bản Rikka Ono.', NULL, 1, 'uploads/movie/638cae3986223-6396Capture.png', 1, 4, 0, 2, 2, 2, 'phimle', '2010', 15, '265 phút', NULL, '2022-12-04 14:27:05', '2022-12-06 10:03:19', 1),
(12, 'DÀN HAREM CUỐI CÙNG 2022 VIETSUB', 1, 'Shuumatsu no Harem Vietsub', 'dan-harem-cuoi-cung-2022-vietsub', 'Shuumatsu no Harem, Dàn Harem Cuối Cùng 2021 10/?? 18+ Uncen\r\nVirus Man-Killer: một căn bệnh gây chết người đã xóa sổ 99,9% đàn ông trên thế giới. Mizuhara Reito đã ngủ yên suốt 5 năm để Tachibana Erisa ở lại phía sau, người tình trong mộng của anh. Khi Reito tỉnh dậy sau lần “đóng băng” dài, anh đã xuất hiện trong thế giới mới khao khát tình dục tràn trề, nơi anh chính là tài nguyên quý giá nhất của hành tinh. Reito và 4 người đàn ông khác đã được sống trong một cuộc sống xa hoa cùng một nhiệm vụ vô cùng đơn giản là: tái tạo thế giới bằng cách thụ thai! Tuy nhiên, tất cả những gì Reito muốn là tìm lại Tachibana yêu dấu của mình, người đã mất tích 3 năm trước. Reito có thể thoát khỏi sự cám dỗ và tìm thấy tình yêu đích thực hay không?', NULL, 1, 'uploads/movie/638caee4657b4-4609dan_harem_cuoi_cung_shuumatsu_no_harem_worlds_end_harem.jpg', 1, 3, NULL, 2, 2, 4, 'phimle', NULL, 0, NULL, NULL, '2022-12-04 14:29:56', '2022-12-04 09:52:19', 1),
(13, 'DÁNG HÌNH ÂM THANH', 1, 'the silent voice', 'dang-hinh-am-thanh', 'Koe no Katachi (tựa Việt: Dáng Hình Thanh Âm) là anime chuyển thể do Kyoto Animation sản xuất, mang đậm chất “thật” bởi sự gần gũi quen thuộc của đời sống học đường và tình cảm của các em từ lúc học tiểu học đến khi lên cao trung. Bộ phim đã gói gọn nội dung từ bộ truyện tranh đình đám cùng tên đã từng được vinh dự trao giải Manga mới xuất sắc nhất năm (2008). Phim đề cao tình bạn trong sáng và chân thành. Đồng thời, phim còn gửi gắm đến  người xem những thông điệp và bài học về đạo lí làm người.', NULL, 1, 'uploads/movie/638cb08359b74-24433.jpg', 1, 2, 0, 2, 2, 2, 'phimle', '2014', 0, '133 phút', NULL, '2022-12-04 14:36:51', '2022-12-05 09:09:01', 1),
(14, 'CUỘC SỐNG Ở VÙNG ĐẤT TUYẾT', 2, 'Amakano Vietsub', 'cuoc-song-o-vung-dat-tuyet', 'Chỉ mới cuối tháng 11 thôi nhưng thị trấn suối nước nóng Yomase-machi. Nó đã trở thành một thiên đường mùa đông. Nơi đây với màu trắng của tuyết trang hoàng khắp nơi. Yuuki chuyển đến thị trấn phủ đầy tuyết này để giúp ông bà mình xúc tuyết tại ngôi nhà của họ.\r\n\r\nVốn dĩ Yamanouchi-sou ngày xưa là một nhà trọ. Tại đó, anh gặp gỡ nhiều tình cảm nồng ấm như Sayuki- một miko nhút nhát lo lắng về việc cô không thể chào hỏi người lạ tử tế. Hay Mizuki- một bà chị vừa có phần bí ẩn vừa có phần nghịch ngợm sống chung với anh. Koharu- linh vật năng nổ, tươi vui của quán cà phê địa phương. Dù cảm giác mất mát trong anh vẫn chưa phai nhòa. Nhưng anh đã rất cố gắng hòa nhập với cuộc sống ở vùng đất tuyết này. Trong khoảng thời gian đó, ông của anh khuyên anh hãy yêu khi còn trẻ và sống hết mình.', NULL, 1, 'uploads/movie/638cb0ed48711-593993407749_p0_master1200.jpg', 1, 4, NULL, 3, 3, 4, 'phimle', '2000', 0, NULL, NULL, '2022-12-04 14:38:37', '2022-12-04 14:38:37', 1),
(15, 'Y tá của tôi', 2, 'My Nurse', 'y-ta-cua-toi', 'Trước hoặc sau khi tóm tắt diễn biến bộ phim, bạn cần thể hiện cảm nhận của mình với bộ phim đó. Ở các đoạn sau, các bạn mới nên đi sâu vào các tình tiết khiến bạn có đánh giá tốt hay không tốt về bộ phim. Dưới đây là một số tính từ miêu tả phim nên sử dụng:', NULL, 1, 'uploads/movie/638ccdc149bc9-2245.jpg', 1, 0, 0, 2, 2, 2, 'phimle', '2003', 0, '160 phút', NULL, '2022-12-04 16:41:37', '2022-12-05 09:10:25', 1),
(16, 'Gia đình hành phúc', 1, 'Happy family', 'gia-dinh-hanh-phuc', 'Satoshi mới kết hôn cùng Miki, dù vậy cậu lại không có nhiều thời gian dành cho cô. Sắp tới có cuộc họp nên cậu phải hoàn thành bài thuyết trình thật gấp rút. Hinata, đồng nghiệp của cậu và cũng là bạn thân của Miki bỗng xuất hiện. Thấy Satoshi chưa hoàn thành nên cô giúp cậu một chút. Cô cũng đi lấy cà phê cho Satoshi nhưng vô tình làm đổ hết lên người cậu. Không thể đi về trong tình trạng này, Hinata đề nghị Satoshi tới nhà cô để thay áo, vì cô vẫn còn giữ quần áo của bạn trai cũ. Khi về đến nhà, Hinata liền mặc một bộ đồ vô cùng thiếu vải, núm vú của cô cứ ẩn hiện qua lớp vải mỏng làm con cặc của Satoshi nhanh chóng dựng đứng lên. Chuyến tàu cuối cùng cũng đã khởi hành, đang không biết phải làm sao thì Hinata hỏi chuyện của cậu và Miki, cô thậm chí còn hỏi chuyện tình dục của hai người. Vì bận rộn nên dù là vợ chồng son nhưng hai người không được làm tình với nhau. Satoshi cũng hỏi lại Hinata thì được biết cô đang không có người yêu, nhưng lại có... bạn tình. Mỗi khi cô đơn là Hinata lại đi tìm bạn tình mới. Theo cô, bạn tình cũng giống như bạn bè, không hề tính là ngoại tình, vậy tại sao hai người không thể làm bạn tình của nhau? Bị thuyết phục bởi lý luận cũng như cơ thể gợi cảm của Hinata, Satoshi đồng ý làm bạn tình của cô. Và thế là cả hai cùng làm tình suốt đêm, Satoshi được xả toàn bộ ham muốn tình dục mà cậu tích lũy bấy lâu nay!', NULL, 1, 'uploads/movie/638cce643621d-2149.jpg', 1, 4, NULL, 4, 4, 3, 'phimle', '2022', 0, NULL, NULL, '2022-12-04 16:44:20', '2022-12-05 08:58:00', 1),
(17, 'Cuộc sống hôn nhân', 1, 'Marriage life', 'cuoc-song-hon-nhan', 'Kết hôn ở độ tuổi mong muốn, có mái ấm của riêng mình, có một người chồng chu đáo luôn thấu hiểu cô. Hikari đã nghĩ mình sẽ sống một cuộc sống hạnh phúc tới suốt đời. Nhưng khi sống chung với nhau, trở thành gia đình của nhau, rõ ràng cô rất yêu Kota nhưng lại cảm thấy vô cùng xấu hổ khi bị chồng mình nhìn thấy lúc khỏa thân. Cảm giác đó ngày càng lớn dần và cô liên tục từ chối mỗi khi chồng muốn được ân ái với cô. Và một người đã xuất hiện để phá tan cuộc sống nặng nề, bế tắc đó của Hikari. Người đó chính là Yamamoto, sếp của Kota. Trong một lần Kota uống rượu say, Yamamoto đã phải đưa cậu ấy trở về nhà và có một thời gian ngắn nói chuyện với Hikari. Ấn tượng của cô về anh khá tốt, một người thẳng thắn, tốt bụng và xen lẫn cảm giác cô đơn. Hôm sau, vì quên hộp đựng danh thiếp nên Yamamoto đến lấy. Ngoài trời đang rất nóng nên Hikari mời anh vào trong uống chén trà. Trong thời gian này, hai người trò chuyện với nhau nhiều hơn. Hikari kể cho anh về cuộc sống cũng như cảm giác mà cô gặp phải khi gần gũi với chồng. Yamamoto cũng chia sẻ về việc vợ cũ của anh đã ngoại tình với người khác. Anh phát hiện ra nhưng không hề nói với cô ấy mà chỉ đứng ra ly hôn, nhận mọi tổn thương về mình. Từ lúc đó, Hikari liền cảm nhận được những khó khăn, cảm giác cô đơn, đau khổ cũng như sự trưởng thành, từng trải, bản lĩnh đàn ông của Yamamoto. Nhân dịp chồng đi công tác hai ngày cuối tuần, Hikari rủ Yamamoto sang nhà uống rượu. Đang uống rượu thì đột nhiên Hikari thổ lộ và chủ động hôn anh. Cô cũng bất ngờ khi mình lại làm như vậy. Có vẻ Yamamoto cũng không hề từ chối. Nghĩ vậy Hikari liền chủ động hơn nữa. Dù chỉ trong một thời gian ngắn ngủi nhưng cô muốn được ở bên cạnh anh, được sưởi ấm trái tim lạnh giá của anh, được mang lại niềm vui cho anh và được làm vợ của anh...', NULL, 1, 'uploads/movie/638ccef79ff58-2151.jpg', 1, 0, NULL, 4, 4, 3, 'phimle', '2009', 0, NULL, NULL, '2022-12-04 16:46:47', '2022-12-04 16:46:47', 1),
(18, 'Ngủ chung với sếp nữ', 2, 'Sleeping with female boss', 'ngu-chung-voi-sep-nu', 'Lần này Furukawa và Hatori được chỉ định cùng đi công tác, không may một cơn bão bất ngờ ập tới khiến hai người đành phải qua đêm tại đây. Vì không đặt trước phòng nên cả hai chỉ tìm được duy nhất một căn phòng đơn. Vì biết Hatori còn là trai tân nên Furukawa cũng không cảm thấy có vấn đề gì khi chung phòng với nhau. Dù có mang theo ô nhưng cả hai vẫn bị ướt khi đến khách sạn. Vì bị ướt nên chiếc áo sơ mi bám sát vào cơ thể khiến nó gần như trong suốt, Hatori không thể rời mắt khỏi bộ ngực của Furukawa! Thấy vậy, cô còn cố tình trêu chọc cậu khi cởi cúc áo làm lộ hoàn toàn chiếc áo lót bên trong. Hatori liền ôm chặt lấy cô, biết cậu trai tân này đang vô cùng \"khó chịu\" nên Furukawa đề nghị bú cặc cho cậu. Nhưng được ở chung với cô sếp xinh đẹp, được ngắm cơ thể của cô ấy, lại được cô ấy bú cặc cho thì làm sao có thể dừng lại được?! Mặc kệ Furukawa có can ngăn cậu thế đi nữa, Hatori vẫn đeo bao và đút con cặc to dài của mình vào bên trong cô sếp một cách vụng về. Vì là lần đầu nên cậu nhanh chóng xuất tinh. Furukawa không những không giận mà còn buồn cười vẻ ngây ngô, hậu đậu của cậu. Thế là cô quyết định sẽ chỉ dạy cậu cách chịch sao cho đúng. Và cô không ngờ cậu cấp dưới khi làm việc thì không ra sao nhưng trên giường lại là thiên tài chỉ một biết mười! Suốt một đêm, cậu đưa cô lên đỉnh hết lần này tới lần khác, cho cô tận hưởng sự sung sướng mà bạn trai cô chưa bao giờ làm được!', NULL, 1, 'uploads/movie/638cdfb690d94-2196.jpg', 1, 0, 0, 4, 3, 3, 'phimle', '2021', 0, NULL, NULL, '2022-12-04 17:58:14', '2022-12-04 17:58:14', 1),
(19, 'Nhục Bồ Đoàn: Cực Lạc Bảo Giám (2011)', 2, 'Shameless Bo Doan: Ultimate Bliss Bao Giam (2011)', 'nhuc-bo-doan-cuc-lac-bao-giam-2011', 'Bộ phim dựa trên tác phẩm văn học cổ Trung Quốc, kể về một nam thanh niên sau khi bị lôi kéo vào thế giới nhục dục của giới quý tộc mới nhận ra người vợ của mình mới là tình yêu đích thực.', NULL, 1, 'uploads/movie/638ce017036ef-140.jpg', 1, 0, 1, 2, 2, 2, 'phimle', '2022', 0, '255 phút', NULL, '2022-12-04 17:59:51', '2022-12-05 09:09:49', 1),
(20, 'Em nữ sinh bỡ ngỡ khi lần đầu sống chung với bạn trai', 1, 'The female student was surprised', 'em-nu-sinh-bo-ngo-khi-lan-dau-song-chung-voi-ban-trai', 'Mizuki là sinh viên năm cuối, cô đang yêu một người đàn ông trưởng thành có công việc ổn định. Được bạn trai rủ dọn qua sống chung do cũng sắp ra trường nên Mizuki nhanh chóng đồng ý. Cuộc sống mới cùng người đàn ông khác làm cô nữ sinh vô cùng bỡ ngỡ, nó giống như cuộc sống của một cặp vợ chồng mới cưới vậy, ngoài làm những công việc gia đình ra thì cô ấy phải phục vụ người đàn ông của mình mọi thứ như một người giúp việc. Đặc biệt trong khoản tình dục, tần suất làm tình đã tăng hẳn lên so với trước đây và thường không có kiểm soát. Cứ hứng lên lúc nào là bạn trai lại lôi cô ra thỏa mãn nhu cầu ở mọi vị trí trong nhà.', NULL, 1, 'uploads/movie/638ce081af69b-2157.jpg', 1, 4, 0, 4, 4, 3, 'phimle', '2022', 0, NULL, NULL, '2022-12-04 18:01:37', '2022-12-04 18:01:37', 1),
(22, 'BLEACH: HUYẾT CHIẾN NGÀN NĂM', 2, 'Bleach: Thousand-Year Blood War (2022)', 'bleach-huyet-chien-ngan-nam', 'Bleach: Huyết Chiến Ngàn Năm kể về mối thâm thù hàng nghìn năm giữa phe Thần Chết và các Quincy sẽ được hé lộ và giải quyết hết trong một lần. Tất cả các đội trưởng sẽ ra trận, Ichigo cũng thế. Cũng qua cuộc chiến này, Ichigo biết thêm về thân phận của mình và biết được câu chuyện về người mẹ quá cố.', NULL, 1, 'uploads/movie/638e1ff4afba8-Screenshot_2022-09-11_201832.png', 1, 0, 0, 2, 4, 4, 'phimle', NULL, 0, '25 phút / tập', 'xem phim Bleach: Huyết Chiến Ngàn Năm vietsub, phim Bleach: Thousand-Year Blood War vietsub, xem Bleach: Huyết Chiến Ngàn Năm vietsub online tap 1, tap 2, tap 3, tap 4, phim Bleach: Thousand-Year Blood War ep 5, ep 6, ep 7, ep 8, ep 9, ep 10, xem Bleach: Huyết Chiến Ngàn Năm tập 11, tập 12, tập 13, tập 14, tập 15, phim Bleach: Huyết Chiến Ngàn Năm tap 16, tap 17, tap 18, tap 19, tap 20, xem phim Bleach: Huyết Chiến Ngàn Năm tập 21, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, Bleach: Huyết Chiến Ngàn Năm tap cuoi, Bleach: Thousand-Year Blood War vietsub tron bo, review Bleach: Huyết Chiến Ngàn Năm netflix, Bleach: Huyết Chiến Ngàn Năm wetv, Bleach: Huyết Chiến Ngàn Năm phimmoi, Bleach: Huyết Chiến Ngàn Năm youtube, Bleach: Huyết Chiến Ngàn Năm dongphym, Bleach: Huyết Chiến Ngàn Năm vieon, phim keeng, bilutv, biphim, hdvip, hayghe, motphim, tvhay, zingtv, fptplay, phim1080, luotphim, fimfast, dongphim, fullphim, phephim, vtvgiaitri Bleach: Huyết Chiến Ngàn Năm full, Bleach: Thousand-Year Blood War online, Bleach: Huyết Chiến Ngàn Năm Thuyết Minh, Bleach: Huyết Chiến Ngàn Năm Vietsub, Bleach: Huyết Chiến Ngàn Năm Lồng Tiếng', '2022-12-05 16:44:36', '2022-12-05 16:44:36', 1),
(23, 'Âm mưu đê tiện của ông bố chồng háo sắc', 0, 'The despicable plot of the eager father-in-law', 'am-muu-de-tien-cua-ong-bo-chong-hao-sac', 'Koichi là con trai của chủ một công ty nổi tiếng, Tabuchi. Dù sắp bước qua tuổi 30 nhưng cậu luôn lười biếng, không chịu làm việc, cả ngày chỉ nằm nhà cầm cái điện thoại. Lo lắng con trai sẽ ế vợ, và một phần cũng hy vọng sau khi kết hôn Koichi sẽ thay đổi, Tabuchi quyết định phải mai mối cho cậu. Đối tượng ông nhắm đến là Nao, con gái của trưởng phòng công ty đối tác. Có một cô gái xinh đẹp như vậy làm vợ của mình thì đương nhiên Koichi vui vẻ ra mặt. Nao thì không hề muốn, nhưng trước quyền lực của Tabuchi, cô đành phải đồng ý. Ông ta cũng yêu cầu Nao không được đụ với bất kỳ ai, kể cả Koichi cho đến khi kết hôn. Một năm sau, cuối cùng Koichi và Nao cũng kết hôn với nhau. Đêm đó, Koichi háo hức muốn được \"động phòng\" với cô dâu xinh đẹp, nhưng vì quá lo lắng khiến cậu không thể cương lên được. Hôm sau, Koichi phải đi công tác trong vòng năm ngày, ở nhà chỉ còn Tabuchi và Nao. Cô nhanh chóng trở về phòng và tự thủ dâm, mong muốn được vơi đi ham muốn tình dục đã tích lũy bấy lâu nay của mình. Nhưng cô đâu ngờ rằng, toàn bộ đều bị camera mà Tabuchi lắp đặt từ trước thu hết lại. Thực ra, hôn nhân của hai người chỉ là âm mưu để ông ta có thể chiếm lấy Nao, biến cô thành \"vợ\" của ông ta. Ngày Koichi đi công tác, ông ta đã từng bước đào tạo, dạy dỗ Nao trở thành một cô con dâu dâm đãng, lúc nào cũng thèm con cặc của ông ta, sẵn sàng cho ông ta đụ dù Koichi đã trở về...', 'https://youtu.be/NyVYXRD1Ans', 1, 'uploads/movie/638f87df4fb97-2267.jpg', 1, 5, 1, 6, 2, 2, 'phimle', NULL, 2, '133 phút', 'Hoc Sinh, Emiri Suzuhara, Lac Trong Rung, Eimi Fukada, Tam Chung Me Con, Gia Dinh, Yua Mikami Bo Me Massage Xxx Asa Tsukino Nu Tsubasa Amami ,Chi Dau, Sakura Miura, TSUBAKI SANNOMIYA, Gai Xinh, Em Trai, Massage Kana Momonogi', '2022-12-08 14:15:50', '2022-12-08 14:15:50', 1),
(24, 'Gia đình bạn tôi', 0, 'My Friend', 'gia-dinh-ban-toi', 'Chồng Yuka qua đời vì tai nạn giao thông nên cô đã một mình nuôi dạy Kosuke. Kosuke là một nhà văn, cậu dường như đang viết lại một tác phẩm về tình cảm của mình dành cho mẹ. Tình cảm cậu dành cho mẹ vượt trên cả tình mẫu tử, nhưng cậu luôn giấu đi cảm xúc thật của mình. Yuka cũng vậy, vì Kosuke ngày càng giống người chồng quá cố khiến cảm xúc của cô dành cho cậu con trai của mình dần thay đổi sang một thứ cảm xúc sai trái. Cả hai liên tục thủ dâm khi nghĩ về nhau, mỗi lần như vậy họ đều cố tình mở cửa phòng để đối phương có thể phát hiện. Mặc dù vậy nhưng cả hai chưa hề vượt qua ranh giới cuối cùng của đạo đức. Nhưng tới đêm trước ngày thành hôn của Kosuke, sau khi tâm sự với mẹ, Kosuke trở về phòng viết tiếp tiểu thuyết nhưng cậu lại không kiềm chế mà thủ dâm khi nghĩ về mẹ. Lần này Yuka không còn đứng nhìn nữa, cô vào trong phòng và muốn được ở bên Kosuke. Cả hai thể hiện cảm xúc thật của mình và dần vượt qua ranh giới cuối cùng...', 'https://youtu.be/NyVYXRD1Ans', 1, 'uploads/movie/638f8948a5148-1940.jpg', 1, 0, 0, 4, 4, 3, 'phimle', NULL, 0, '255 phút', 'Chồng Yuka qua đời vì tai nạn giao thông nên cô đã một mình nuôi dạy Kosuke. Kosuke là một nhà văn, cậu dường như đang viết lại một tác phẩm về tình cảm của mình dành cho mẹ. Tình cảm cậu dành cho mẹ vượt trên cả tình mẫu tử, nhưng cậu luôn giấu đi cảm xúc thật của mình. Yuka cũng vậy, vì Kosuke ngày càng giống người chồng quá cố khiến cảm xúc của cô dành cho cậu con trai của mình dần thay đổi sang một thứ cảm xúc sai trái. Cả hai liên tục thủ dâm khi nghĩ về nhau, mỗi lần như vậy họ đều cố tình mở cửa phòng để đối phương có thể phát hiện. Mặc dù vậy nhưng cả hai chưa hề vượt qua ranh giới cuối cùng của đạo đức. Nhưng tới đêm trước ngày thành hôn của Kosuke, sau khi tâm sự với mẹ, Kosuke trở về phòng viết tiếp tiểu thuyết nhưng cậu lại không kiềm chế mà thủ dâm khi nghĩ về mẹ. Lần này Yuka không còn đứng nhìn nữa, cô vào trong phòng và muốn được ở bên Kosuke. Cả hai thể hiện cảm xúc thật của mình và dần vượt qua ranh giới cuối cùng...', '2022-12-06 18:26:16', '2022-12-06 18:26:16', 1),
(25, 'NGỦ VỚI CHỊ DÂU', 0, 'SLEEP WITH SISTER INSTRUCTIONS', 'ngu-voi-chi-dau', 'Chồng đi làm xa, trong nhà thiếu hơi đàn ông nên cô chị dâu xinh đẹp đã gọi đứa em trai chồng lên ở cùng cho an toàn. Thậm chí vì tính cách trẻ con còn sợ ma nên cô đã kêu cu cậu lên giường ngủ cùng cho đỡ sợ. Nghĩ đơn giản là chỉ ngủ cùng cho chị được chấn an, vả lại hai người còn là chị em sẽ không có chuyện gì xảy ra nên cu cậu đã đồng ý. Không ngờ rằng mọi chuyện sau đó lại khác hoàn toàn so với những suy nghĩ ban đầu của cậu. Nằm gần nhau, chị dâu liên tục cọ sát thân thể nóng rực của mình vào người cậu đồng thời do hai người trùm chăn nên cặp vú bự của chị ta cũng được dí sát vào mặt cậu. Quá kích thích, nóng bỏng cu cậu không thể kiềm chế được bản thân nên đã làm điều sai trái với luân thường đạo lí, loạn luân với chị dâu.', 'https://youtu.be/NyVYXRD1Ans', 1, 'uploads/movie/638f89a498721-1447.jpg', 1, 4, 0, 4, 2, 2, 'phimbo', NULL, 0, '255 phút', 'Chồng đi làm xa, trong nhà thiếu hơi đàn ông nên cô chị dâu xinh đẹp đã gọi đứa em trai chồng lên ở cùng cho an toàn. Thậm chí vì tính cách trẻ con còn sợ ma nên cô đã kêu cu cậu lên giường ngủ cùng cho đỡ sợ. Nghĩ đơn giản là chỉ ngủ cùng cho chị được chấn an, vả lại hai người còn là chị em sẽ không có chuyện gì xảy ra nên cu cậu đã đồng ý. Không ngờ rằng mọi chuyện sau đó lại khác hoàn toàn so với những suy nghĩ ban đầu của cậu. Nằm gần nhau, chị dâu liên tục cọ sát thân thể nóng rực của mình vào người cậu đồng thời do hai người trùm chăn nên cặp vú bự của chị ta cũng được dí sát vào mặt cậu. Quá kích thích, nóng bỏng cu cậu không thể kiềm chế được bản thân nên đã làm điều sai trái với luân thường đạo lí, loạn luân với chị dâu.', '2022-12-09 18:55:42', '2022-12-09 18:55:42', 1),
(26, 'Cô chị gái họ dâm đãng của tôi', 0, 'My lustful cousin sister', 'co-chi-gai-ho-dam-dang-cua-toi', 'Vì phải tham gia khóa học mùa hè ngắn hạn trong bốn ngày nên tôi quyết định đến ở nhờ nhà vợ chồng chị gái. Anh chị chào đón tôi vô cùng nồng nhiệt, có điều anh rể không hề biết đến một bí mật... Đó là tôi và chị đã từng đụ nhau! Chuyện là trước khi chị Suzume đi lấy chồng, vì là chị gái nên chị ấy luôn bắt tôi phải đụ chị. Lâu rồi không gặp, tôi có thể thấy được ánh mắt thèm thuồng của chị ấy khi nhìn vào vị trí đũng quần của tôi. Và quả nhiên khi anh rể vừa vắng mặt, chị liền lao tới sờ vào con cặc của tôi. Tôi liên tục gạt tay chị ra và chạy đi. Nhưng sự thực thì tôi vẫn nhớ cơ thể của chị, nhớ cặp vú to tròn mềm mại, nhớ những lần được đút cặc vào bên trong cái lồn ướt át của chị. Chỉ vừa nghĩ đến thôi là con cặc của tôi đã dựng đứng lên, đang định thủ dâm thì chị Suzume mở cửa bước vào. Lần này không thể tránh được nữa, chị liền cho tôi ngắm bộ ngực của chị, liên tục nói những lời dâm đãng vào tai để giúp tôi nứng hơn. Và trong suốt bốn ngày này, chỉ cần vắng mặt anh rể, chị sẽ lại đến sục cặc cho tôi, cho tôi đụ vú, thậm chí đụ lồn của chị!', 'https://youtu.be/NyVYXRD1Ans', 1, 'uploads/movie/638f8a2552050-2244.jpg', 1, 3, 0, 6, 2, 2, 'phimle', NULL, 0, '160 phút', 'Vì phải tham gia khóa học mùa hè ngắn hạn trong bốn ngày nên tôi quyết định đến ở nhờ nhà vợ chồng chị gái. Anh chị chào đón tôi vô cùng nồng nhiệt, có điều anh rể không hề biết đến một bí mật... Đó là tôi và chị đã từng đụ nhau! Chuyện là trước khi chị Suzume đi lấy chồng, vì là chị gái nên chị ấy luôn bắt tôi phải đụ chị. Lâu rồi không gặp, tôi có thể thấy được ánh mắt thèm thuồng của chị ấy khi nhìn vào vị trí đũng quần của tôi. Và quả nhiên khi anh rể vừa vắng mặt, chị liền lao tới sờ vào con cặc của tôi. Tôi liên tục gạt tay chị ra và chạy đi. Nhưng sự thực thì tôi vẫn nhớ cơ thể của chị, nhớ cặp vú to tròn mềm mại, nhớ những lần được đút cặc vào bên trong cái lồn ướt át của chị. Chỉ vừa nghĩ đến thôi là con cặc của tôi đã dựng đứng lên, đang định thủ dâm thì chị Suzume mở cửa bước vào. Lần này không thể tránh được nữa, chị liền cho tôi ngắm bộ ngực của chị, liên tục nói những lời dâm đãng vào tai để giúp tôi nứng hơn. Và trong suốt bốn ngày này, chỉ cần vắng mặt anh rể, chị sẽ lại đến sục cặc cho tôi, cho tôi đụ vú, thậm chí đụ lồn của chị!', '2022-12-08 13:38:46', '2022-12-08 13:38:46', 1),
(27, 'Trói tay, hành hạ em Rei Mizuna xinh đẹp', 0, 'Tie your hands, torment the beautiful Rei Mizuna', 'troi-tay-hanh-ha-em-rei-mizuna-xinh-dep', 'Vẻ ngoài quá xinh đẹp và thân hình quyến rũ là nguyên nhân khiến Mizuna lọt vào tầm ngắm của những tên cuồng dâm. Với những mưu mô quỷ quyệt cùng nhiều năm kinh nghiệm trong nghề thì hắn đã dễ dàng bắt cóc được cô, vừa tỉnh dậy thì cô đã bị trói tay và đang ở tư thế cùng bộ đồ vô cùng gợi cảm. Hắn bắt đầu từ từ lột quần áo của cô và bắt đầu thực hiện ý muốn của mình. Tuy bị bắt cóc cưỡng hiếp nhưng cô không hề chống cự la hét gì, chắc bởi vì tên cuồng dâm đã quá chuyên nghiệp trong việc làm tình, biết cách làm phụ nữ sướng nên cô cũng chỉ biết thỏa mãn trong tư thế trói tay mà thôi.', 'https://youtu.be/NyVYXRD1Ans', 1, 'uploads/movie/638f8a83d1e10-696.jpg', 1, 4, 0, 6, 2, 2, 'phimle', NULL, 0, '150 phút', 'Vẻ ngoài quá xinh đẹp và thân hình quyến rũ là nguyên nhân khiến Mizuna lọt vào tầm ngắm của những tên cuồng dâm. Với những mưu mô quỷ quyệt cùng nhiều năm kinh nghiệm trong nghề thì hắn đã dễ dàng bắt cóc được cô, vừa tỉnh dậy thì cô đã bị trói tay và đang ở tư thế cùng bộ đồ vô cùng gợi cảm. Hắn bắt đầu từ từ lột quần áo của cô và bắt đầu thực hiện ý muốn của mình. Tuy bị bắt cóc cưỡng hiếp nhưng cô không hề chống cự la hét gì, chắc bởi vì tên cuồng dâm đã quá chuyên nghiệp trong việc làm tình, biết cách làm phụ nữ sướng nên cô cũng chỉ biết thỏa mãn trong tư thế trói tay mà thôi.', '2022-12-07 18:42:36', '2022-12-07 18:42:36', 1),
(29, 'Chồng thất nghiệp, vợ dùng cơ thể để trả tiền thuê nhà', 0, 'Husband is unemployed, wife uses her body to pay rent', 'chong-that-nghiep-vo-dung-co-the-de-tra-tien-thue-nha', 'Chồng của Yu hiện đang thất nghiệp, dù đã đi xin việc ở khắp nơi nhưng vẫn chưa được nơi nào chịu nhận anh vào làm việc. Khoản thu nhập ít ỏi từ việc làm thêm của Yu không đủ trang trải cho cả gia đình. Tiền nhà sáu tháng nay chưa đóng, anh chủ nhà liền gợi ý Yu dùng cơ thể để trả. Lúc đầu Yu quyết không đồng ý, nhưng vì không lấy đâu ra tiền, bây giờ bị đuổi khỏi nhà thì hai vợ chồng chỉ có thể ngủ ngoài đường. Yêu chồng, muốn anh không phải lo nghĩ nhiều mà chỉ cần tập trung vào công việc, Yu quyết định trao thân cho anh chủ nhà để được trừ bớt số tiền đang nợ. Ba lần đụ được trừ đi một tháng, không được đút cặc vào trong lồn thì chỉ tính bằng một nửa so với bình thường. Từ đó Yu liên tục đến phục vụ tình dục cho anh chủ nhà. Nhưng con cặc khổng lồ cùng kỹ thuật điêu luyện của anh ta đã sớm chinh phục được Yu. Cho cô được tận hưởng cảm giác sung sướng mà cô chưa từng được biết đến. Và cứ như vậy, Yu đã \"trả\" xong toàn bộ tiền nhà một cách nhanh chóng. Chồng của Yu cũng đã tìm được việc, cô không còn lý do gì để tiếp tục đến cho anh chủ nhà đụ nữa. Vì để chúc mừng dịp chồng Yu tìm được việc, anh chủ nhà mời cả hai sang ăn tối. Vì đang vui nên chồng của Yu uống hơi nhiều, anh nhanh chóng gục xuống bàn và ngủ thiếp đi. Nhân cơ hội này, Yu chủ động quyến rũ, gạ chịch anh chủ nhà ngay khi chồng đang ở bên cạnh. Dù anh chủ nhà đã nói cô không cần phải làm những chuyện như này nữa, nhưng Yu vẫn không thể kiềm chế bản thân, cô muốn được đụ, muốn được tận hưởng cảm giác sung sướng mà chỉ anh ta mới có thể mang lại cho cô...', 'https://youtu.be/NyVYXRD1Ans', 1, 'uploads/movie/6390cb39c08b6-2264.jpg', 1, 5, 0, 5, 2, 2, 'phimle', NULL, 0, '255 phút', 'a,d,csc,s,asds,we,ew', '2022-12-08 13:38:30', '2022-12-08 13:38:30', 1),
(41, 'Nàng y tá dâm đãng của tôi', 0, 'Nàng y tá dâm đãng của tôi', 'nang-y-ta-dam-dang-cua-toi', 'Yuzuno là một nữ y tá vô cùng dâm đãng, ngoài công việc chăm sóc bệnh nhân ra thi cô còn kiêm luôn cả phục vụ nhu cầu sinh lý cho họ. Cứ bệnh nhân nam nào vừa nhập viện là lại phải nhập thủ tục thông qua cô nàng bằng hình thức bú cu và thủ dâm trước mặt họ. Thậm chí đến cả bác sĩ tại đây cũng bị cô gạ gẫm và đe doạ sẽ tiết lộ chuyện ngửi lén đồ lót của các nữ bệnh nhân khác nếu anh ta không làm thoả mãn cơn thèm khát tình dục của cô y tá dâm loạn này.', 'https://youtu.be/NyVYXRD1Ans', 1, 'uploads/movie/6390d7703f9bf-2186.jpg', 1, 0, 0, 4, 2, 2, 'phimle', NULL, 0, '255 phút', 'sd,sdas,dsd,wew,dsc,a', '2022-12-07 18:42:48', '2022-12-07 18:42:48', 1),
(42, 'BÍ MẬT CỦA CÔ HÀNG XÓM TRỞ THÀNH BẠN TÌNH', 0, 'Boku ni SeFri ga Dekita Riyuu Vietsub', 'bi-mat-cua-co-hang-xom-tro-thanh-ban-tinh', 'Cậu bé Anon vì một số chuyện gia đình nên phải chuyển tới căn hộ mới. Thật tình cờ khi ở bên cạnh có cô hàng xóm Hitomi vô cùng xinh đẹp và khiêu gợi. Vì biết rằng, một cô gái xinh đẹp và đã có chồng chắc chắn sẽ không bao giờ để ý tới mình. Nên Anon mỗi ngày chỉ dám ngó trộm sang ban công của cô Hitomi để xem cô ấy thay đồ. Mỗi đêm, cậu đều tưởng tượng tới hình bóng của cô Hitomi để quay tay. Cho tới một hôm bị cô Hitomi phát hiện, tưởng chừng như kèo này đi đời rồi. Thế nhưng cô ấy lại đề nghị sẽ giữ bí mật nếu Anon trở thành bạn tình của mình...', 'https://youtu.be/gg6M0AAlW7U', 1, 'uploads/movie/6391f2cd7a72b-4233Boku-ni-Sexfriend-ga-Dekita-Riyuu-Episode-2.jpg', 2, 4, 1, 6, 2, 2, 'phimbo', NULL, 0, '16 phút', 'ca,dsad,fqwf,qwqw,gwq', '2022-12-09 18:55:03', '2022-12-09 18:55:03', 1),
(44, 'Chồng bất lực chốn trong tủ', 0, 'IPX-292 Helpless husband', 'chong-bat-luc-chon-trong-tu', 'Hai năm trước, Momo được giới thiệu vào bộ phận của chúng tôi, tôi được chỉ định hướng dẫn cho cô ấy. Tôi đã yêu Momo ngay từ cái nhìn đầu tiên. Sau khi lấy hết can đảm, cuối cùng tôi cũng dám rủ cô ấy đi hẹn hò. Một thời gian sau tôi tỏ tình với cô ấy và không lâu sau chúng tôi kết hôn. Momo là mối tình đầu của tôi và lần đầu tiên của tôi cũng là dành cho cô ấy. Tôi đã khóc khi một người phụ nữ xinh đẹp và hoàn hảo như Momo thực sự trở thành của tôi. Nhưng đến hiện tại, vì gặp tai nạn nên tôi chỉ có thể ở nhà, Momo phải vất vả đi kiếm tiền, sự tự tin của tôi ngày càng lớn dần, liệu tôi có xứng với cô ấy? \"Kết hôn với anh em có thực sự hạnh phúc không?\" Tôi thường xuyên hỏi Momo câu đó, lần nào cô ấy cũng trả lời là tất nhiên rồi. Nhưng dạo gần đây Momo dường như có chút đó hơi khác, thường xuyên về muộn và không nghe máy. Hôm nay cũng vậy, cô ấy dành nhiều thời gian hơn để lựa đồ và trang điểm. Có lẽ... hôm nay vợ tôi sẽ bị người đàn ông khác chiếm lấy. Để biết được sự thật, tôi để máy nghe lén vào trong túi sách của Momo. Và đúng như tôi nghĩ, Momo đã đến nhà của bạn trai cũ và cả hai cùng làm tình một cách điên dại. Tôi chưa bao giờ nghe cô ấy rên rỉ dâm đãng như vậy khi làm tình với tôi. Cảm giác thất bại nhưng không hiểu sao tôi lại thấy nứng vô cùng. Đến tối, tôi quyết định nói chuyện với Momo. Tôi không trách cô ấy, tôi chỉ đơn giản là không xứng được ở bên em. Tôi quyết định cả hai nên rời xa nhau, Momo liền lao đến tôi, thể hiện khả năng tình dục vô cùng thành thạo của cô ấy khiến tôi không thể ngờ được. Dù không nói nhưng tôi biết Momo không muốn phải xa tôi. Do đó tôi quyết định sẽ cho phép Momo và tên bạn trai cũ thỏa sức làm tình với nhau nhưng phải có sự chứng kiến của tôi, vì tôi cũng cảm thấy nứng vô cùng khi nhìn vợ mình bị người khác đụ. Sau khi những giây phút thăng hoa qua đi, tôi liền tự hỏi, liệu đây có phải là những gì tôi muốn?', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/vQFEzw1pLIk\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 1, 'uploads/movie/6391f832ce714-8494Screenshot 2022-10-04 234408.png', 4, 0, 0, 4, 4, 2, 'phimle', NULL, 0, '255 phút', 'dsad,dsad,dsada', '2022-12-09 18:46:52', '2022-12-09 18:46:52', 1),
(45, 'Xem phim VỊ SẾP ƯỚT ÁT', 0, 'My Boss Is Very Wet', 'xem-phim-vi-sep-uot-at', 'Khi một anh nhân viên đang đi ra ngoài gặp khách hàng cùng sếp nữ của mình là Minami Kojima thì bất chợt trời đổ mưa to. Cả người anh và cô ấy đều ướt sũng. Cứ như vậy thì cả hai sẽ bị cảm lạnh nên sếp đã đề nghị trú mưa tại khách sạn gần đó. Do bị dính nước mưa nên bộ đồ công sở của cô ấy dính sát vào cơ thể làm lộ ra thân hình quyến rũ cùng chiếc áo lót tuyệt đẹp. Nhìn cô ấy ngồi trên giường như vậy làm anh nhân viên không kiềm chế được mà chiếm lấy cô ấy. Lúc đầu cô ấy cũng chống cự nhưng về sau cô ấy cũng cô ấy cũng hoà vào cuộc chơi trong suốt 3 tiếng ở lại khách sạn…', NULL, 1, 'uploads/movie/639355f701847-1745Capture.png', 2, 4, 0, 3, 4, 3, 'phimle', NULL, 0, '255 phút', 'd,dsad,sadsa,dr,wqf,qw,q', '2022-12-09 15:36:23', '2022-12-09 15:36:23', 1),
(46, 'MỐI TÌNH NGANG TRÁI', 0, 'Crossover Love', 'moi-tinh-ngang-trai', 'Mẹ mất sớm làm cho cha của Mikami Yua phải sống trong cảnh giường đơn chiếu chiếc không người bầu bạn. Còn Mikami Yua thì càng lớn càng giống mẹ cô. Cũng khuôn mặt đó, cũng dòng máu đó, và đặc biệt thân hình đó càng ngày càng đẹp, thậm chí có phần đẹp hơn cả mẹ cô. Nhìn mà xem, bộ ngực to lớn kia mẹ cô làm sao mà bằng. Bờ mông vừa to vừa tròn kia mẹ cô lại càng không bằng. Thủ hỏi một anh gà trống nuôi con, bị cấm dục nhiều năm như thế mỗi khi trông thấy làm sao mà chịu được. Cả Yua Mikami cũng vậy, cô chỉ quen thuộc với người đàn ông duy nhất là cha mình, nên tình cảm cô dành cho cha có phần vượt mức bình thường. Liệu mối tình ngang trái giữa cha và con gái này sẽ đi về đâu.', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/vQFEzw1pLIk\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 1, 'uploads/movie/6393729338b77-2812Capture.png', 5, 4, 0, 6, 2, 2, 'phimle', NULL, 0, '150 phút', 'dsd,dsd,sfs,gsag,sdsa', '2022-12-09 17:41:04', '2022-12-09 17:41:04', 1),
(47, 'CHỌN CHỊ GÁI LÀM VỢ', 0, 'Ane Yome Quartet Vietsub', 'chon-chi-gai-lam-vo', 'Một người em trai phải chọn một trong những người chị của cậu ấy làm vợ, trước kì nghỉ hè. Liệu cậu ấy sẽ chọn ai đây?', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/vQFEzw1pLIk\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 1, 'uploads/movie/63937318e05a5-3671Lovely-Day-Boku-to-Kanojo-no-Nana-Nichikan-250x350.jpg', 2, 2, 0, 3, 4, 3, 'phimle', NULL, 0, '255 phút', 'dd,a,dwf,fwqv,cxz,z', '2022-12-09 17:40:40', '2022-12-09 17:40:40', 1),
(48, 'NỮ ANH HÙNG SYLVIA LÊN ĐƯỜNG LÀM NHIỆM VỤ', 0, 'Renseijutsushi Colette no H na Sakusei Monogatari Vietsub', 'nu-anh-hung-sylvia-len-duong-lam-nhiem-vu', 'Colette là một dược sư mới trong thị trấn, trong lần nhận ủy thác thì bắt gặp nữ anh hùng Sylvia. Thế là hai người cùng nhau lên đường làm nhiệm vụ. Tuy nhiên, họ lại bắt gặp một con quái thú khổng lồ với con cặc to bự trên đường làm nhiệm vụ...', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/-ZeBeZpnpZ4\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 1, 'uploads/movie/63937ac5ea6d2-2943h8VJLNf.jpg', 6, 4, 0, 3, 4, 3, 'phimle', NULL, 0, '17 phút', 'dd,asd,sad,ww,qfwq,fwqv,', '2022-12-09 18:13:26', '2022-12-09 18:13:26', 1),
(49, '100 ĐIỀU TÔI MUỐN LÀM TRƯỚC KHI TRỞ THÀNH XÁC SỐNG', 0, 'Kanojo ga Yatsu ni Idakareta Hi Vietsub', '100-dieu-toi-muon-lam-truoc-khi-tro-thanh-xac-song', '100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống kể về một thanh niên 24 tuổi làm việc quá sức cuối cùng quyết định tận hưởng cuộc sống và lập danh sách việc muốn làm khi thây ma làn tràn khắp đất nước.', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/H2C1bIC5S6s\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 1, 'uploads/movie/64c27cdf6d54a-100-dieu-toi-muon-lam-truoc-khi-tro-thanh-xac-song.jpg', 12, 0, 1, 8, 4, 4, 'phimbo', NULL, 0, '25 phút', 'xem phim 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống vietsub, phim Zom 100: Bucket List of the Dead vietsub, xem 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống vietsub online tap 1, tap 2, tap 3, tap 4, phim Zom 100: Bucket List of the Dead ep 5, ep 6, ep 7, ep 8, ep 9, ep 10, xem 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống tập 11, tập 12, tập 13, tập 14, tập 15, phim 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống tap 16, tap 17, tap 18, tap 19, tap 20, xem phim 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống tập 21, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống tap cuoi, Zom 100: Bucket List of the Dead vietsub tron bo, review 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống netflix, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống wetv, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống phimmoi, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống youtube, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống dongphym, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống vieon, phim keeng, bilutv, biphim, hdvip, hayghe, motphim, tvhay, zingtv, fptplay, phim1080, luotphim, fimfast, dongphim, fullphim, phephim, vtvgiaitri 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống full, Zom 100: Bucket List of the Dead online, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống Thuyết Minh, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống Vietsub, 100 Điều Tôi Muốn Làm Trước Khi Trở Thành Xác Sống Lồng Tiếng', '2023-07-27 14:19:11', '2023-07-27 14:19:11', 1),
(50, 'Lại Chén Con Gái Của Đồng Đội', 0, 'Big Ass Married Woman', 'lai-chen-con-gai-cua-dong-doi', 'Chồng thường xuyên phải đi công tác vắng nhà khiến cho Yu Shinoda luôn trong trạng thái khát tình. Cô ước mong được một lần thỏa thích làm chuyện chăn gối với chồng nhưng không được. Một ngày, cô đang xài iPhone chụp ảnh tự sướng ngoài cửa thì bắt gặp cậu sinh viên Yuki mới đi học về. Xấu hổ quá, cô chạy vào nhà mà đánh rơi điện thoại. Yuki nhặt được và đem trả lại nó cho cô. Trong lúc vô tình, hai người lại cuốn lấy nhau không rời.', '<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/H2C1bIC5S6s\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 1, 'uploads/movie/64c27ba400b49-lai-chen-con-gai-cua-dong-doi_62185b1cd74be.jpeg', 1, 4, 0, 6, 4, 3, 'phimle', NULL, 0, '120 phút', 'đ,,a,dá,gqg,weq,gqw,xzc,', '2023-07-27 14:13:56', '2023-07-27 14:13:56', 1),
(51, 'Dĩnh Nhi Bị Mất Trí Nhớ', 0, 'BF-672 The neighbor\'s wife asked to chase insects for her and the end', 'dinh-nhi-bi-mat-tri-nho', 'Cô gái hàng xóm là một người vô cùng xinh đẹp. Ngay từ lần đầu tiên gặp gỡ, tôi đã bị vẻ đẹp của cô ấy hấp dẫn. Nhưng có vẻ ham muốn tình dục của người phụ nữ này vô cùng lớn. Mỗi tối tôi đều nghe thấy tiếng rên rỉ khi làm tình của cô ấy. Và sáng nào cũng có một người đàn ông lạ mặt khác nhau bước ra khỏi căn hộ bên cạnh. Dường như cô ấy cũng để ý tới tôi, liên tục đưa những bộ phận nhạy cảm của mình gần sát vào người tôi, cố tình phơi bộ ngực khổng lồ và chiếc quần lót quyến rũ của cô ấy ra trước mắt tôi! Và một ngày, bỗng dưng cô ấy tỏ vẻ hoảng sợ và nhờ tôi qua nhà để giúp đuổi côn trùng. Con trùng thì không thấy mà chỉ thấy cô ấy cố tình làm lộ quần lót ra trước mặt tôi! Con cặc của tôi nhanh chóng cương cứng lên và không để vụt mất cơ hội này, cô ấy liền cởi quần của tôi ra và bú cặc cho tôi! Dường như con cặc của tôi đúng hợp với khẩu vị của cô ấy. Nhưng ngày sau, tôi liên tục bị cô ấy quyến rũ hết lần này tới lần khác. Và khi tôi không thể kiềm chế được trước vẻ đẹp hoàn mỹ của cô hàng xóm, những ngày tháng bị vắt kiệt tinh trùng của tôi bắt đầu...', 'https://www.youtube.com/embed/eaEtpdnl3Nw', 1, 'uploads/movie/64c27ac6354b8-dinh-nhi-bi-mat-tri-nho_62185bf7e8347.jpeg', 1, 4, 0, 4, 4, 3, 'phimle', NULL, 0, '255 phút', 'd,sdsa,gwqg,qewq,wq,xz,xzcsacs,dsa,', '2023-07-27 14:10:14', '2023-07-27 14:10:14', 1);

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
(6, 41, 4, '2022-12-07 18:12:00', '2022-12-07 18:12:00'),
(11, 27, 4, '2022-12-07 18:42:36', '2022-12-07 18:42:36'),
(12, 27, 5, '2022-12-07 18:42:36', '2022-12-07 18:42:36'),
(13, 27, 6, '2022-12-07 18:42:36', '2022-12-07 18:42:36'),
(20, 29, 4, '2022-12-08 13:38:19', '2022-12-08 13:38:19'),
(22, 29, 3, '2022-12-08 13:38:24', '2022-12-08 13:38:24'),
(23, 29, 5, '2022-12-08 13:38:31', '2022-12-08 13:38:31'),
(24, 26, 3, '2022-12-08 13:38:46', '2022-12-08 13:38:46'),
(25, 26, 4, '2022-12-08 13:38:46', '2022-12-08 13:38:46'),
(26, 26, 6, '2022-12-08 13:38:46', '2022-12-08 13:38:46'),
(27, 23, 3, '2022-12-08 14:15:50', '2022-12-08 14:15:50'),
(28, 23, 4, '2022-12-08 14:15:50', '2022-12-08 14:15:50'),
(29, 23, 6, '2022-12-08 14:15:50', '2022-12-08 14:15:50'),
(30, 42, 3, '2022-12-08 14:21:01', '2022-12-08 14:21:01'),
(31, 42, 4, '2022-12-08 14:21:01', '2022-12-08 14:21:01'),
(32, 42, 6, '2022-12-08 14:21:01', '2022-12-08 14:21:01'),
(33, 25, 3, '2022-12-08 14:26:41', '2022-12-08 14:26:41'),
(34, 25, 4, '2022-12-08 14:26:41', '2022-12-08 14:26:41'),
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
(63, 49, 8, '2023-07-27 14:19:11', '2023-07-27 14:19:11');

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
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `country`
--
ALTER TABLE `country`
  MODIFY `country_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `episode`
--
ALTER TABLE `episode`
  MODIFY `episode_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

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
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `movie`
--
ALTER TABLE `movie`
  MODIFY `movie_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `movie_genre`
--
ALTER TABLE `movie_genre`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

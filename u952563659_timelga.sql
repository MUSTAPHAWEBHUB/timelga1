-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : mer. 15 oct. 2025 à 14:12
-- Version du serveur : 11.8.3-MariaDB-log
-- Version de PHP : 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `u952563659_timelga`
--

-- --------------------------------------------------------

--
-- Structure de la table `addresses`
--

CREATE TABLE `addresses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `locality` varchar(255) NOT NULL,
  `address` text NOT NULL,
  `city` varchar(255) NOT NULL,
  `state` varchar(255) NOT NULL,
  `country` varchar(255) NOT NULL,
  `landmark` varchar(255) DEFAULT NULL,
  `zip` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'home',
  `isdefault` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `addresses`
--

INSERT INTO `addresses` (`id`, `user_id`, `name`, `phone`, `locality`, `address`, `city`, `state`, `country`, `landmark`, `zip`, `type`, `isdefault`, `created_at`, `updated_at`) VALUES
(1, 2, 'mustapha', '2343454656', 'EWF', 'qfdqefq', 'deqdeq', 'dfdsds', 'MOROCCO', 'WDEW', '090909', 'home', 1, '2025-08-04 15:57:14', '2025-08-04 15:57:14'),
(5, 9, 'Mustapha Talha', '0702850465', 'dkfje', 'Morocco', 'Casablanca', 'Morocco', 'MOROCCO', 'mustaphatalha560@gmail.com', '020202', 'home', 1, '2025-09-24 11:40:52', '2025-09-24 11:40:52');

-- --------------------------------------------------------

--
-- Structure de la table `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `brands`
--

INSERT INTO `brands` (`id`, `name`, `slug`, `image`, `created_at`, `updated_at`) VALUES
(14, 'Calvin Klein', 'calvin-klein', '1758628145.png', '2025-09-14 21:05:00', '2025-09-23 11:49:05'),
(15, 'Casio', 'casio', '1758628132.png', '2025-09-14 21:05:29', '2025-09-23 11:48:52'),
(16, 'Claude Bernard', 'claude-bernard', '1758628117.png', '2025-09-14 21:06:04', '2025-09-23 11:48:37'),
(17, 'Daniel Klein', 'daniel-klein', '1758628094.png', '2025-09-14 21:06:35', '2025-09-23 11:48:14'),
(18, 'Daniel Wellington', 'daniel-wellington', '1758628062.png', '2025-09-14 21:07:35', '2025-09-23 11:47:42'),
(19, 'Emporio Amrani', 'emporio-amrani', '1758628024.png', '2025-09-14 21:08:12', '2025-09-23 11:47:04'),
(20, 'Fastina', 'fastina', '1758627927.png', '2025-09-14 21:08:43', '2025-09-23 11:45:27'),
(21, 'Guess', 'guess', '1758627907.png', '2025-09-14 21:09:13', '2025-09-23 11:45:07'),
(22, 'Kenneth Cole', 'kenneth-cole', '1758627891.png', '2025-09-14 21:10:00', '2025-09-23 11:44:51'),
(23, 'Longines', 'longines', '1758627865.png', '2025-09-14 21:10:30', '2025-09-23 11:44:25'),
(24, 'Lorus', 'lorus', '1758627851.png', '2025-09-14 21:11:03', '2025-09-23 11:44:11'),
(25, 'Lotus', 'lotus', '1758038488.png', '2025-09-14 21:11:31', '2025-09-16 16:01:28'),
(26, 'Maserati', 'maserati', '1758627801.png', '2025-09-14 21:12:02', '2025-09-23 11:43:21'),
(27, 'Michael Kors', 'michael-kors', '1758627788.png', '2025-09-14 21:13:02', '2025-09-23 11:43:08'),
(28, 'Plusar', 'plusar', '1758627769.png', '2025-09-14 21:13:28', '2025-09-23 11:42:49'),
(29, 'Royal London', 'royal-london', '1758627755.png', '2025-09-14 21:13:59', '2025-09-23 11:42:35'),
(30, 'Santa Barbara Polo and Racquet Club', 'santa-barbara-polo-and-racquet-club', '1758627742.png', '2025-09-14 21:15:09', '2025-09-23 11:42:22'),
(31, 'Sector', 'sector', '1758627727.png', '2025-09-14 21:15:35', '2025-09-23 11:42:07'),
(32, 'Seiko', 'seiko', '1758627713.png', '2025-09-14 21:16:11', '2025-09-23 11:41:53'),
(33, 'Swatch', 'swatch', '1758627702.png', '2025-09-14 21:16:36', '2025-09-23 11:41:42'),
(34, 'Tommy Hilfiger', 'tommy-hilfiger', '1758628155.png', '2025-09-14 21:17:23', '2025-09-23 11:49:15'),
(35, 'Tissot', 'tissot', '1758627624.png', '2025-09-14 21:17:55', '2025-09-23 11:40:24'),
(36, 'Flik Falk', 'flik-falk', '1758628250.jpg', '2025-09-14 21:18:36', '2025-09-23 11:50:50'),
(38, 'Balmain', 'balmain', '1758627610.png', '2025-09-14 21:24:22', '2025-09-23 11:40:10'),
(39, 'Henry London', 'henry-london', '1759313784.jpg', '2025-10-01 10:16:24', '2025-10-01 10:16:24');

-- --------------------------------------------------------

--
-- Structure de la table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `parent_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `image`, `parent_id`, `created_at`, `updated_at`) VALUES
(11, 'KIDS', 'kids', '1758033508.jpg', NULL, '2025-09-14 21:01:18', '2025-09-16 14:39:31'),
(13, 'Men\'s Watches', 'mens-watches', '1758033499.jpg', NULL, '2025-09-14 21:02:41', '2025-09-16 14:38:19'),
(14, 'Women\'s Watche', 'womens-watche', '1758033403.jpg', NULL, '2025-09-14 21:03:36', '2025-09-16 14:36:43');

-- --------------------------------------------------------

--
-- Structure de la table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `comment` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `email`, `phone`, `comment`, `created_at`, `updated_at`) VALUES
(2, 'Brianna Belton', 'briannawebsolution@gmail.com', '1201201200', 'Hello team, \"timelga.com\"\r\n\r\nWe can quickly promote your website We can place your website on top of the Natural Listings on Google, Yahoo and Bing.\r\n\r\n Because of this you\'re losing a ton of calls to your competitors!\r\n\r\nWe can place your website on Google\'s 1st page.\r\n\r\nLet me know if you\'re interested, and I\'ll send you information about our company and the cost of our services by email.\r\n\r\n\r\nThank you,\r\n\r\n\r\n\r\n\r\nBrianna Belton', '2025-09-11 06:29:58', '2025-09-11 06:29:58'),
(3, 'Daniel Edwards', 'danieledwards.websoluion3@gmail.com', '8454479454', 'Hello,\r\n\r\nFollowing the completion of your website, we conducted a quick backend check to ensure everything was functioning smoothly. However, the results revealed that your website is currently not appearing on major search engines like Google and Bing when relevant keywords related to your business are searched.\r\n\r\nThis is primarily due to the lack of proper SEO (Search Engine Optimization), which is currently incomplete. Without it, your website will struggle to appear in search results, meaning your target audience won’t be able to find you and your site won’t receive the traffic or conversions it was designed to generate.\r\n\r\nPlease share your phone number and a convenient time for a brief call. We’d be happy to guide you on how we can help you attract more traffic.\r\n\r\nThanks,\r\nDaniel Edwards', '2025-09-11 16:09:13', '2025-09-11 16:09:13'),
(4, 'Search Index', 'domain@searchindexer.pro', '7853242255', 'Hi,\r\n\r\nRegister timelga.com in the Google Search Index and it will be displayed in search results. Visit now:\r\n\r\nhttps://SearchRegister.org/', '2025-09-12 15:15:09', '2025-09-12 15:15:09'),
(5, 'Brianna Belton', 'briannawebsolution@gmail.com', '1201201200', '\"Hi,\r\nI visited your website online and discovered that it was not showing up in any search results for the majority of keywords related to your company on Google, Yahoo, or Bing.\r\n\r\nDo you want more targeted visitors on your website?\r\n\r\nWe can place your website on Google’s 1st Page. yahoo, AOL, Bing. Etc.\r\n\r\nIf interested, kindly provide me your name, phone number, and email.\r\n\r\nRegards,\r\nBrianna Belton\"', '2025-09-14 06:41:22', '2025-09-14 06:41:22'),
(6, 'Nikita', 'nikita.rocketdigitaltech@gmail.com', '7532833829', 'Hi http://timelga.com,\r\n\r\nCould you please tell me if you want to show your website on top in Google searches and to increase organic traffic on your website.\r\n\r\nWe are a digital marketing company that deals in SEO and we can bring your website to the first page of Google as we are helping more than 100+ websites to get them top in Google.\r\n\r\nPlease let me know if you would like to discuss this opportunity.\r\n\r\nIf you are interested, I can send you our past work, pricing and proposals.\r\n\r\nThank you,\r\nNikita', '2025-09-15 14:36:39', '2025-09-15 14:36:39'),
(7, 'SEO Directory', 'join@seodlrectory.site', '5193763536', 'Hi,\r\n\r\njoin our Search Engine - optmized directory for a quick improvement in traffic.\r\n\r\n\r\nAdd timelga.com to SEODIRECTORY now! ->\r\n\r\n\r\nhttps://seodirectory.site', '2025-09-15 20:48:18', '2025-09-15 20:48:18'),
(8, 'Nikita', 'nikita@rocketdigitaltech.com', '7532833829', 'Hi http://timelga.com,\r\n\r\nI noticed that your website has great potential but is not currently ranking in the top search results on Google.\r\n\r\nI specialize in SEO and can help your business rank in the Top 3 positions, get more visibility, and ultimately increase your customer base – guaranteed!\r\n\r\nWould you like me to send a quick SEO proposal with pricing and strategies?\r\n\r\nBest regards,\r\nNikita', '2025-09-29 17:13:51', '2025-09-29 17:13:51'),
(9, 'Daniel Edwards', 'daniel.websolution9@gmail.com', '8453630323', 'Hello,\r\n\r\nFollowing the completion of your website, we conducted a quick backend check to ensure everything was functioning smoothly. However, the results revealed that your website is currently not appearing on major search engines like Google and Bing when relevant keywords related to your business are searched.\r\n\r\nThis is primarily due to the lack of proper SEO (Search Engine Optimization), which is currently incomplete. Without it, your website will struggle to appear in search results, meaning your target audience won’t be able to find you and your site won’t receive the traffic or conversions it was designed to generate.\r\n\r\nPlease share your phone number and a convenient time for a brief call. We’d be happy to guide you on how we can help you attract more traffic.\r\n\r\nThanks,\r\nDaniel Edwards', '2025-10-13 14:29:19', '2025-10-13 14:29:19');

-- --------------------------------------------------------

--
-- Structure de la table `failed_jobs`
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
-- Structure de la table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_07_30_133845_create_brands_table', 1),
(5, '2025_08_01_112122_create_categories_table', 1),
(6, '2025_08_01_152058_create_products_table', 1),
(7, '2025_08_04_132419_create_orders_table', 1),
(8, '2025_08_04_132445_create_order_items_table', 1),
(9, '2025_08_04_132522_create_addresses_table', 1),
(10, '2025_08_04_132600_create_transactions_table', 1),
(11, '2025_08_05_151248_add_status_and_canceled_date_to_orders_table', 2),
(12, '2025_08_05_152410_add_delivered_date_to_orders_table', 3),
(13, '2025_08_05_162007_create_slides_table', 4),
(14, '2025_08_06_102345_create_month_names_table', 5),
(15, '2025_08_06_120535_create_contacts_table', 6);

-- --------------------------------------------------------

--
-- Structure de la table `month_names`
--

CREATE TABLE `month_names` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `month_names`
--

INSERT INTO `month_names` (`id`, `name`) VALUES
(1, 'January'),
(2, 'February'),
(3, 'March'),
(4, 'April'),
(5, 'May'),
(6, 'June'),
(7, 'July'),
(8, 'August'),
(9, 'September'),
(10, 'October'),
(11, 'November'),
(12, 'December');

-- --------------------------------------------------------

--
-- Structure de la table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `discount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `tax` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total` decimal(10,2) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `locality` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `landmark` varchar(255) DEFAULT NULL,
  `zip` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'ordered',
  `delivered_date` timestamp NULL DEFAULT NULL,
  `canceled_date` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `quantity` int(11) NOT NULL,
  `options` longtext DEFAULT NULL,
  `rstatus` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `short_description` varchar(255) DEFAULT NULL,
  `description` text NOT NULL,
  `regular_price` decimal(8,2) NOT NULL,
  `sale_price` decimal(8,2) DEFAULT NULL,
  `SKU` varchar(255) NOT NULL,
  `stock_status` enum('instock','outofstock') NOT NULL,
  `featured` tinyint(1) NOT NULL DEFAULT 0,
  `quantity` int(10) UNSIGNED NOT NULL DEFAULT 10,
  `image` varchar(255) DEFAULT NULL,
  `images` text DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `brand_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `products`
--

INSERT INTO `products` (`id`, `name`, `slug`, `short_description`, `description`, `regular_price`, `sale_price`, `SKU`, `stock_status`, `featured`, `quantity`, `image`, `images`, `category_id`, `brand_id`, `created_at`, `updated_at`) VALUES
(62, 'Swatch Gw718 Men\'s & Children\'s Watch', 'swatch-gw718-mens-childrens-watch', 'Swatch Gw718 Men\'s & Children\'s Watch', 'Swatch Gw718 Men\'s & Children\'s Watch', 1200.00, 995.00, 'ewf', 'instock', 0, 21, '1758999832.jpg', '17589998320.jpg', 13, 33, '2025-09-27 19:03:52', '2025-09-27 19:03:52'),
(63, 'Swatch Gz711 Men\'s & Children\'s Watch', 'swatch-gz711-mens-childrens-watch', 'Swatch Gz711 Men\'s & Children\'s Watch', 'Swatch Gz711 Men\'s & Children\'s Watch', 1360.00, 1150.00, 'q', 'instock', 0, 12, '1758999975.jpg', '17589999750.jpg', 13, 33, '2025-09-27 19:06:15', '2025-09-27 19:06:15'),
(64, 'Swatch Gb754 Men\'s & Children\'s Watch', 'swatch-gb754-mens-childrens-watch', 'Swatch Gb754 Men\'s & Children\'s Watch', 'Swatch Gb754 Men\'s & Children\'s Watch', 1300.00, 950.00, 'w', 'instock', 0, 12, '1759000055.jpg', '17590000550.jpg', 13, 33, '2025-09-27 19:07:35', '2025-09-27 19:07:35'),
(65, 'Swatch Sb01k100 Men\'s & Children\'s Watch', 'swatch-sb01k100-mens-childrens-watch', 'Swatch Sb01k100 Men\'s & Children\'s Watch', 'Swatch Sb01k100 Men\'s & Children\'s Watch', 1700.00, 1250.00, 'e', 'instock', 0, 12, '1759000182.jpg', '17590001820.jpg', 13, 33, '2025-09-27 19:09:42', '2025-09-27 19:09:42'),
(66, 'Swatch Men\'s Watch The Originals Suon143', 'swatch-mens-watch-the-originals-suon143', 'Swatch Men\'s Watch The Originals Suon143', 'Swatch Men\'s Watch The Originals Suon143', 1580.00, 1190.00, 'r', 'instock', 0, 12, '1759000278.jpg', '17590002780.jpg', 13, 33, '2025-09-27 19:11:18', '2025-09-27 19:11:18'),
(67, 'Swatch Irony watch', 'swatch-irony-watch', 'Swatch Irony watch', 'Swatch Irony watch', 2200.00, 1950.00, 't', 'instock', 0, 12, '1759000363.jpg', '17590003630.jpg', 13, 33, '2025-09-27 19:12:43', '2025-09-27 19:12:43'),
(68, 'Swatch After Dinner Men\'s Watch', 'swatch-after-dinner-mens-watch', 'Swatch After Dinner Men\'s Watch', 'Swatch After Dinner Men\'s Watch', 1800.00, 1600.00, 'y', 'instock', 0, 12, '1759000509.jpg', '17590005090.jpg', 13, 33, '2025-09-27 19:15:09', '2025-09-27 19:15:09'),
(69, 'Swacth Ss08k103 Women\'s Watch', 'swacth-ss08k103-womens-watch', 'Swacth Ss08k103 Women\'s Watch', 'Swacth Ss08k103 Women\'s Watch', 2700.00, 1350.00, 'ar', 'instock', 0, 12, '1759000896.jpg', '17590008960.jpg', 14, 33, '2025-09-27 19:21:36', '2025-09-27 19:21:36'),
(70, 'Seiko Srpe53k1 Men\'s Watch', 'seiko-srpe53k1-mens-watch', 'Seiko Srpe53k1 Men\'s Watch', 'Seiko Srpe53k1 Men\'s Watch', 4020.00, 3750.00, 'u', 'instock', 0, 12, '1759001255.png', '17590012550.jpg', 13, 32, '2025-09-27 19:27:35', '2025-09-27 19:27:35'),
(71, 'Montre Femme Swacth So34b700', 'montre-femme-swacth-so34b700', 'Montre Femme Swacth So34b700', 'Montre Femme Swacth So34b700', 2750.00, 1250.00, 'aw', 'instock', 0, 12, '1759001260.jpg', '17590012600.jpg', 14, 33, '2025-09-27 19:27:40', '2025-09-27 19:27:40'),
(72, 'Seiko Srpe55k1 Men\'s Watch', 'seiko-srpe55k1-mens-watch', 'Seiko Srpe55k1 Men\'s Watch', 'Seiko Srpe55k1 Men\'s Watch', 4090.00, 3590.00, 'i', 'instock', 0, 12, '1759001342.jpg', '17590013420.jpg', 13, 32, '2025-09-27 19:29:02', '2025-09-27 19:29:02'),
(73, 'Montre Femme Swacth So34700', 'montre-femme-swacth-so34700', 'Montre Femme Swacth So34700', 'Montre Femme Swacth So34700', 2750.00, 1250.00, 'ae', 'instock', 0, 13, '1759001348.jpg', '17590013480.jpg', 14, 33, '2025-09-27 19:29:08', '2025-09-27 19:29:08'),
(74, 'Seiko Srpk31k1 Men\'s Watch', 'seiko-srpk31k1-mens-watch', 'Seiko Srpk31k1 Men\'s Watch', 'Seiko Srpk31k1 Men\'s Watch', 4700.00, 4290.00, 'o', 'instock', 0, 12, '1759001424.jpg', '17590014240.jpg', 13, 32, '2025-09-27 19:30:24', '2025-09-27 19:30:24'),
(75, 'Montre Femme Swacth S03m100', 'montre-femme-swacth-s03m100', 'Montre Femme Swacth S03m100', 'Montre Femme Swacth S03m100', 2500.00, 1400.00, 'we', 'instock', 0, 14, '1759001467.jpg', '17590014670.jpg', 14, 33, '2025-09-27 19:31:07', '2025-09-27 19:31:07'),
(76, 'Seiko Srpg29k1 Men\'s Watch', 'seiko-srpg29k1-mens-watch', 'Seiko Srpg29k1 Men\'s Watch', 'Seiko Srpg29k1 Men\'s Watch', 4200.00, 3790.00, 'p', 'instock', 1, 12, '1759001516.jpg', '17590015160.jpg', 13, 32, '2025-09-27 19:31:56', '2025-09-27 19:31:56'),
(77, 'Montre Femme Swacth So34m700', 'montre-femme-swacth-so34m700', 'Montre Femme Swacth So34m700', 'Montre Femme Swacth So34m700', 2700.00, 1250.00, 'dd', 'instock', 0, 12, '1759001591.jpg', '17590015910.jpg', 14, 33, '2025-09-27 19:33:11', '2025-09-27 19:33:11'),
(78, 'Seiko Srpj81k1 Men\'s Watch', 'seiko-srpj81k1-mens-watch', 'Seiko Srpj81k1 Men\'s Watch', 'Seiko Srpj81k1 Men\'s Watch', 4800.00, 3590.00, 'a', 'instock', 0, 12, '1759001624.jpg', '17590016240.jpg', 13, 32, '2025-09-27 19:33:44', '2025-09-27 19:33:44'),
(79, 'Montre Femme & Enfants Swatch S029z112', 'montre-femme-enfants-swatch-s029z112', 'Montre Femme & Enfants Swatch S029z112', 'Montre Femme & Enfants Swatch S029z112', 2500.00, 1095.00, 'aw3', 'instock', 0, 11, '1759001680.jpg', '17590016800.jpg', 14, 33, '2025-09-27 19:34:40', '2025-09-27 19:34:40'),
(80, 'Seiko Srpk11k1 Men\'s Watch', 'seiko-srpk11k1-mens-watch', 'Seiko Srpk11k1 Men\'s Watch', 'Seiko Srpk11k1 Men\'s Watch', 4900.00, 4250.00, 's', 'instock', 0, 12, '1759001746.jpg', '17590017460.jpg', 13, 33, '2025-09-27 19:35:46', '2025-09-27 19:35:46'),
(81, 'Montre Femme & Enfants Swatch S029k105', 'montre-femme-enfants-swatch-s029k105', 'Montre Femme & Enfants Swatch S029k105', 'Montre Femme & Enfants Swatch S029k105', 2500.00, 1195.00, 'ww', 'instock', 0, 11, '1759001768.jpg', '17590017680.jpg', 14, 33, '2025-09-27 19:36:08', '2025-09-27 19:36:08'),
(82, 'Seiko Srpk33k1 Men\'s Watch', 'seiko-srpk33k1-mens-watch', 'Seiko Srpk33k1 Men\'s Watch', 'Seiko Srpk33k1 Men\'s Watch', 4700.00, 4250.00, 'df', 'instock', 0, 12, '1759001827.jpg', '17590018270.jpg', 13, 32, '2025-09-27 19:37:07', '2025-09-27 19:37:07'),
(83, 'Montre Femme & Enfants Swatch Lp158', 'montre-femme-enfants-swatch-lp158', 'Montre Femme & Enfants Swatch Lp158', 'Montre Femme & Enfants Swatch Lp158', 1500.00, 850.00, 'eee', 'instock', 0, 11, '1759001843.jpg', '17590018430.jpg', 14, 33, '2025-09-27 19:37:24', '2025-09-27 19:37:24'),
(84, 'Montre Femme & Enfants Swatch Lk394', 'montre-femme-enfants-swatch-lk394', 'Montre Femme & Enfants Swatch Lk394', 'Montre Femme & Enfants Swatch Lk394', 1500.00, 850.00, 'qq', 'instock', 0, 23, '1759001909.jpg', '17590019090.jpg', 14, 33, '2025-09-27 19:38:29', '2025-09-27 19:38:29'),
(85, 'Seiko Ssa441j1 Men\'s Watch', 'seiko-ssa441j1-mens-watch', 'Seiko Ssa441j1 Men\'s Watch', 'Seiko Ssa441j1 Men\'s Watch', 6900.00, 5990.00, 'sda', 'instock', 1, 12, '1759001920.jpg', '17590019210.jpg', 13, 32, '2025-09-27 19:38:41', '2025-09-27 19:38:41'),
(86, 'Montre Femme & Enfants Swatch Gv136', 'montre-femme-enfants-swatch-gv136', 'Montre Femme & Enfants Swatch Gv136', 'Montre Femme & Enfants Swatch Gv136', 1500.00, 995.00, 'aaa', 'instock', 0, 11, '1759001988.jpg', '17590019880.jpg', 14, 33, '2025-09-27 19:39:48', '2025-09-27 19:39:48'),
(87, 'Seiko Srko37p1 Men\'s Watch', 'seiko-srko37p1-mens-watch', 'Seiko Srko37p1 Men\'s Watch', 'Seiko Srko37p1 Men\'s Watch', 4560.00, 4190.00, 'qwe', 'instock', 0, 12, '1759002035.jpg', '17590020360.jpg', 13, 32, '2025-09-27 19:40:36', '2025-09-27 19:40:36'),
(88, 'Montre Femme & Enfants Swatch Ge292', 'montre-femme-enfants-swatch-ge292', 'Montre Femme & Enfants Swatch Ge292', 'Montre Femme & Enfants Swatch Ge292', 1500.00, 995.00, 'se', 'instock', 0, 11, '1759002059.jpg', '17590020600.jpg', 14, 33, '2025-09-27 19:41:00', '2025-09-27 19:41:00'),
(89, 'Seiko Srpe45j1 Men\'s Watch', 'seiko-srpe45j1-mens-watch', 'Seiko Srpe45j1 Men\'s Watch', 'Seiko Srpe45j1 Men\'s Watch', 5980.00, 5490.00, 'weq', 'instock', 1, 12, '1759002112.jpg', '17590021120.jpg', 13, 32, '2025-09-27 19:41:52', '2025-09-27 19:41:52'),
(90, 'Montre Femme & Enfants Swatch Gn274', 'montre-femme-enfants-swatch-gn274', 'Montre Femme & Enfants Swatch Gn274', 'Montre Femme & Enfants Swatch Gn274', 1750.00, 950.00, 'tt', 'instock', 0, 12, '1759002121.jpg', '17590021210.jpg', 14, 33, '2025-09-27 19:42:01', '2025-09-27 19:42:01'),
(91, 'Seiko Srpj17j1 Men\'s Watch', 'seiko-srpj17j1-mens-watch', 'Seiko Srpj17j1 Men\'s Watch', 'Seiko Srpj17j1 Men\'s Watch', 5980.00, 5490.00, 'wqeq', 'instock', 0, 12, '1759002191.jpg', '17590021910.jpg', 13, 32, '2025-09-27 19:43:11', '2025-09-27 19:43:11'),
(92, 'Montre Femme & Enfants Swatch Gp174', 'montre-femme-enfants-swatch-gp174', 'Montre Femme & Enfants Swatch Gp174', 'Montre Femme & Enfants Swatch Gp174', 1700.00, 995.00, 'dde', 'instock', 0, 11, '1759002242.jpg', '17590022420.jpg', 14, 33, '2025-09-27 19:44:02', '2025-09-27 19:44:02'),
(93, 'Seiko Srpc17k1 Men\'s Watch', 'seiko-srpc17k1-mens-watch', 'Seiko Srpc17k1 Men\'s Watch', 'Seiko Srpc17k1 Men\'s Watch', 7000.00, 6590.00, 'qwqs', 'instock', 0, 12, '1759002292.jpg', '17590022920.jpg', 13, 32, '2025-09-27 19:44:52', '2025-09-27 19:44:52'),
(94, 'Seiko Ssc815p1 Men\'s Watch', 'seiko-ssc815p1-mens-watch', 'Seiko Ssc815p1 Men\'s Watch', 'Seiko Ssc815p1 Men\'s Watch', 8900.00, 8290.00, 'qwse', 'instock', 0, 12, '1759002690.jpg', '17590026900.jpg', 13, 32, '2025-09-27 19:51:30', '2025-09-27 19:51:30'),
(95, 'Seiko Ssab405j1 Men\'s Watch', 'seiko-ssab405j1-mens-watch', 'Seiko Ssab405j1 Men\'s Watch', 'Seiko Ssab405j1 Men\'s Watch', 5900.00, 5590.00, 'swe', 'instock', 1, 12, '1759002802.jpg', '17590028030.jpg', 13, 32, '2025-09-27 19:53:23', '2025-09-27 19:53:23'),
(96, 'Seiko Srpe51k1 Men\'s Watch', 'seiko-srpe51k1-mens-watch', 'Seiko Srpe51k1 Men\'s Watch', 'Seiko Srpe51k1 Men\'s Watch', 3990.00, 3790.00, '1a', 'instock', 0, 23, '1759003097.jpg', '17590030970.jpg', 13, 32, '2025-09-27 19:58:17', '2025-09-27 19:58:17'),
(97, 'Seiko Srpe57k1 Men\'s Watch', 'seiko-srpe57k1-mens-watch', 'Seiko Srpe57k1 Men\'s Watch', 'Seiko Srpe57k1 Men\'s Watch', 3890.00, 3550.00, 'e3', 'instock', 0, 12, '1759003186.jpg', '17590031860.jpg', 13, 32, '2025-09-27 19:59:46', '2025-09-27 19:59:46'),
(98, 'Seiko Ssc737p1 Men\'s Watch', 'seiko-ssc737p1-mens-watch', 'Seiko Ssc737p1 Men\'s Watch', 'Seiko Ssc737p1 Men\'s Watch', 4900.00, 4390.00, 'ew2', 'instock', 0, 23, '1759003941.jpg', '17590039410.jpg', 13, 32, '2025-09-27 20:12:21', '2025-09-27 20:12:21'),
(99, 'Prospex Men\'s Watch Solar Quartz Chronograph', 'prospex-mens-watch-solar-quartz-chronograph', 'Prospex Men\'s Watch Solar Quartz Chronograph', 'Prospex Men\'s Watch Solar Quartz Chronograph', 8900.00, 8290.00, 'dew', 'instock', 0, 12, '1759004145.jpg', '17590041450.jpg', 13, 32, '2025-09-27 20:15:45', '2025-09-27 20:15:45'),
(100, 'Emporio Armani Ar1881 Men\'s Watch', 'emporio-armani-ar1881-mens-watch', 'Emporio Armani Ar1881 Men\'s Watch', 'Explore the Emporio Armani watch collection, designed for people who lead a modern lifestyle and want to maintain an effortless sophisticated look. Armani watches are characterized by avant-garde yet durable designs matched with modern shapes and materials, which can be expected from Giorgio Armani\'s main fashion show brand. Available in gold, silver and pink, with accents of gloss black, cut gray and deep blue, Emporio Armani watches complete the modern man\'s outfit.', 2900.00, 2500.00, '2w2', 'instock', 0, 12, '1759015888.jpg', '17590158880.jpg', 13, 19, '2025-09-27 23:31:29', '2025-09-27 23:33:56'),
(101, 'Emporio Armani Ar80014 Men\'s Watch', 'emporio-armani-ar80014-mens-watch', 'Emporio Armani Ar80014 Men\'s Watch', 'Explore the Emporio Armani watch collection, designed for people who lead a modern lifestyle and want to maintain an effortless sophisticated look. Armani watches are characterized by avant-garde yet durable designs matched with modern shapes and materials, which can be expected from Giorgio Armani\'s main fashion show brand. Available in gold, silver and pink, with accents of gloss black, cut gray and deep blue, Emporio Armani watches complete the modern man\'s outfit.', 2900.00, 2700.00, 'de1', 'instock', 0, 12, '1759015971.jpg', '17590159710.jpg', 13, 19, '2025-09-27 23:32:51', '2025-09-27 23:33:44'),
(102, 'Pulsar Pt3a43x1 Men\'s Watch', 'pulsar-pt3a43x1-mens-watch', 'Pulsar Pt3a43x1 Men\'s Watch', 'Pulsar Pt3a43x1 Men\'s Watch', 1900.00, 1390.00, '1w1w1', 'instock', 0, 12, '1759016122.jpg', '17590161220.jpg', 13, 28, '2025-09-27 23:35:22', '2025-09-27 23:35:22'),
(103, 'Pulsar Pt3a01x1 Men\'s Watch', 'pulsar-pt3a01x1-mens-watch', 'Pulsar Pt3a01x1 Men\'s Watch', 'Pulsar Pt3a01x1 Men\'s Watch', 1600.00, 1290.00, 'eee3', 'instock', 0, 12, '1759016193.jpg', '17590161930.jpg', 13, 28, '2025-09-27 23:36:33', '2025-09-27 23:36:33'),
(104, 'Pulsar Men\'s Watch Pz5063x1', 'pulsar-mens-watch-pz5063x1', 'Pulsar Men\'s Watch Pz5063x1', 'Pulsar Men\'s Watch Pz5063x1', 2700.00, 2150.00, 'ee2', 'instock', 0, 12, '1759016280.jpg', '17590162800.jpg', 13, 28, '2025-09-27 23:38:00', '2025-09-27 23:38:00'),
(105, 'Pulsar Men\'s Watch Pz6033x1', 'pulsar-mens-watch-pz6033x1', 'Pulsar Men\'s Watch Pz6033x1', 'Pulsar Men\'s Watch Pz6033x1', 2500.00, 2290.00, 'ww12', 'instock', 1, 12, '1759016372.jpg', '17590163720.jpg', 13, 28, '2025-09-27 23:39:32', '2025-09-27 23:39:32'),
(106, 'Pulsar Pt3a59x1 Men\'s Watch', 'pulsar-pt3a59x1-mens-watch', 'Pulsar Pt3a59x1 Men\'s Watch', 'Pulsar Pt3a59x1 Men\'s Watch', 2000.00, 1890.00, 'dd2', 'instock', 0, 12, '1759016443.jpg', '17590164430.jpg', 13, 28, '2025-09-27 23:40:43', '2025-09-27 23:40:43'),
(107, 'Pulsar Pt3a77x1 Men\'s Watch', 'pulsar-pt3a77x1-mens-watch', 'Pulsar Pt3a77x1 Men\'s Watch', 'Pulsar Pt3a77x1 Men\'s Watch', 1800.00, 1690.00, 'fds', 'instock', 0, 12, '1759016519.jpg', '17590165190.jpg', 13, 28, '2025-09-27 23:41:59', '2025-09-27 23:41:59'),
(108, 'Pulsar Pt3a51x1 Men\'s Watch', 'pulsar-pt3a51x1-mens-watch', 'Pulsar Pt3a51x1 Men\'s Watch', 'Pulsar Pt3a51x1 Men\'s Watch', 1900.00, 1790.00, 'sssw', 'instock', 0, 12, '1759016588.jpg', '17590165880.jpg', 13, 28, '2025-09-27 23:43:08', '2025-09-27 23:43:08'),
(109, 'Pulsar Men\'s Watch Pt3829x1', 'pulsar-mens-watch-pt3829x1', 'Pulsar Men\'s Watch Pt3829x1', 'Pulsar Men\'s Watch Pt3829x1', 1500.00, 1390.00, 'fe', 'instock', 0, 12, '1759016699.jpg', '17590166990.jpg', 13, 28, '2025-09-27 23:44:59', '2025-09-27 23:44:59'),
(110, 'Pulsar Pt3a73x1 Men\'s Watch', 'pulsar-pt3a73x1-mens-watch', 'Pulsar Pt3a73x1 Men\'s Watch', 'Pulsar Pt3a73x1 Men\'s Watch', 1700.00, 1590.00, 'ssa', 'instock', 0, 12, '1759016775.jpg', '17590167750.jpg', 13, 28, '2025-09-27 23:46:15', '2025-09-27 23:46:15'),
(111, 'Pulsar Pt3a47x1 Men\'s Watch', 'pulsar-pt3a47x1-mens-watch', 'Pulsar Pt3a47x1 Men\'s Watch', 'Pulsar Pt3a47x1 Men\'s Watch', 1799.00, 1390.00, '22wq', 'instock', 0, 12, '1759016869.jpg', '17590168690.jpg', 13, 28, '2025-09-27 23:47:50', '2025-09-27 23:47:50'),
(112, 'Pulsar Pt3003x1 Men\'s Watch', 'pulsar-pt3003x1-mens-watch', 'Pulsar Pt3003x1 Men\'s Watch', 'Pulsar Pt3003x1 Men\'s Watch', 1800.00, 1490.00, '123', 'instock', 0, 12, '1759016956.jpg', '17590169560.jpg', 13, 28, '2025-09-27 23:49:16', '2025-09-27 23:49:16'),
(113, 'Pulsar Pt3a45x1 Men\'s Watch', 'pulsar-pt3a45x1-mens-watch', 'Pulsar Pt3a45x1 Men\'s Watch', 'Pulsar Pt3a45x1 Men\'s Watch', 1900.00, 1590.00, 'fdr', 'instock', 0, 12, '1759017069.jpg', '17590170690.jpg', 13, 28, '2025-09-27 23:51:09', '2025-09-27 23:51:09'),
(114, 'Pulsar Men\'s Watch Pm3133x1', 'pulsar-mens-watch-pm3133x1', 'Pulsar Men\'s Watch Pm3133x1', 'Pulsar Men\'s Watch Pm3133x1', 1900.00, 1690.00, 'ddes', 'instock', 0, 12, '1759017256.jpg', '17590172560.jpg', 13, 28, '2025-09-27 23:54:16', '2025-09-27 23:54:16'),
(115, 'Pulsar Pt3a41x1 Men\'s Watch', 'pulsar-pt3a41x1-mens-watch', 'Pulsar Pt3a41x1 Men\'s Watch', 'Pulsar Pt3a41x1 Men\'s Watch', 1800.00, 1390.00, 'cd', 'instock', 1, 12, '1759017360.jpg', '17590173600.jpg', 13, 28, '2025-09-27 23:56:00', '2025-09-27 23:56:00'),
(116, 'Pulsar Pt3a49x1 Men\'s Watch', 'pulsar-pt3a49x1-mens-watch', 'Pulsar Pt3a49x1 Men\'s Watch', 'Pulsar Pt3a49x1 Men\'s Watch', 1600.00, 1390.00, 'ffr', 'instock', 0, 12, '1759017480.jpg', '17590174800.jpg', 13, 28, '2025-09-27 23:58:00', '2025-09-27 23:58:00'),
(117, 'Pulsar Pt3009x1 Men\'s Watch', 'pulsar-pt3009x1-mens-watch', 'Pulsar Pt3009x1 Men\'s Watch', 'Pulsar Pt3009x1 Men\'s Watch', 1400.00, 1290.00, 'wedq', 'instock', 0, 12, '1759017553.jpg', '17590175530.jpg', 13, 28, '2025-09-27 23:59:13', '2025-09-27 23:59:13'),
(118, 'Pulsar Men\'s Watch Pt3961x1', 'pulsar-mens-watch-pt3961x1', 'Pulsar Men\'s Watch Pt3961x1', 'Pulsar Men\'s Watch Pt3961x1', 1800.00, 1690.00, 'ffvv', 'instock', 0, 12, '1759017658.jpg', '17590176580.jpg', 13, 28, '2025-09-28 00:00:58', '2025-09-28 00:00:58'),
(119, 'Pulsar Pt3441 Men\'s Watch', 'pulsar-pt3441-mens-watch', 'Pulsar Pt3441 Men\'s Watch', 'Pulsar Pt3441 Men\'s Watch', 1900.00, 1690.00, 'gf', 'instock', 0, 12, '1759017777.jpg', '17590177770.jpg', 13, 28, '2025-09-28 00:02:57', '2025-09-28 00:02:57'),
(120, 'Men\'s Sport Chrono Black Leather Watch Pt3923x1', 'mens-sport-chrono-black-leather-watch-pt3923x1', 'Men\'s Sport Chrono Black Leather Watch Pt3923x1', 'Men\'s Sport Chrono Black Leather Watch Pt3923x1', 1900.00, 1590.00, 'ddse', 'instock', 1, 12, '1759017912.jpg', '17590179120.jpg', 13, 28, '2025-09-28 00:05:12', '2025-09-28 00:05:12'),
(121, 'Men\'s Sport Chrono Black Leather Watch Pt3833x1', 'mens-sport-chrono-black-leather-watch-pt3833x1', 'Men\'s Sport Chrono Black Leather Watch Pt3833x1', 'Men\'s Sport Chrono Black Leather Watch Pt3833x1', 1600.00, 1290.00, 'dsc', 'instock', 0, 12, '1759017999.jpg', '17590179990.jpg', 13, 28, '2025-09-28 00:06:39', '2025-09-28 00:06:39'),
(122, 'Pulsar Sport Chrono Steel Men\'s Watch Pt3743x1', 'pulsar-sport-chrono-steel-mens-watch-pt3743x1', 'Pulsar Sport Chrono Steel Men\'s Watch Pt3743x1', 'Pulsar Sport Chrono Steel Men\'s Watch Pt3743x1', 2000.00, 1450.00, 'wwew', 'instock', 0, 12, '1759018128.jpg', '17590181280.jpg', 13, 28, '2025-09-28 00:08:48', '2025-09-28 00:08:48'),
(123, 'Pulsar Sport Chrono Pt3005x1 watch', 'pulsar-sport-chrono-pt3005x1-watch', 'Pulsar Sport Chrono Pt3005x1 watch', 'Pulsar Sport Chrono Pt3005x1 watch', 1800.00, 1450.00, 'werw', 'instock', 0, 12, '1759018244.jpg', '17590182440.jpg', 13, 28, '2025-09-28 00:10:44', '2025-09-28 00:10:44'),
(124, 'Pulsar Sport watch Pt3969x1', 'pulsar-sport-watch-pt3969x1', 'Pulsar Sport watch Pt3969x1', 'Pulsar Sport watch Pt3969x1', 1600.00, 1390.00, 'ffre', 'instock', 0, 12, '1759018342.jpg', '17590183420.jpg', 13, 28, '2025-09-28 00:12:22', '2025-09-28 00:12:22'),
(125, 'Pulsar Tradition watch Pt3929x1', 'pulsar-tradition-watch-pt3929x1', 'Pulsar Tradition watch Pt3929x1', 'Pulsar Tradition watch Pt3929x1', 2000.00, 1590.00, 'ffdrs', 'instock', 0, 12, '1759018423.jpg', '17590184230.jpg', 13, 28, '2025-09-28 00:13:43', '2025-09-28 00:13:43'),
(126, 'Pulsar Tradition watch Pt3927x1', 'pulsar-tradition-watch-pt3927x1', 'Pulsar Tradition watch Pt3927x1', 'Pulsar Tradition watch Pt3927x1', 1900.00, 1790.00, 'fgf', 'instock', 0, 12, '1759018520.jpg', '17590185200.jpg', 13, 28, '2025-09-28 00:15:20', '2025-09-28 00:15:20'),
(127, 'Pulsar watch Px3091x1', 'pulsar-watch-px3091x1', 'Pulsar watch Px3091x1', 'Pulsar watch Px3091x1', 1800.00, 1490.00, 'drds', 'instock', 0, 12, '1759018630.jpg', '17590186300.jpg', 13, 28, '2025-09-28 00:17:10', '2025-09-28 00:17:10'),
(128, 'Pulsar Px7009x1 watch', 'pulsar-px7009x1-watch', 'Pulsar Px7009x1 watch', 'Pulsar Px7009x1 watch', 2900.00, 2390.00, 'fdfdf', 'instock', 0, 12, '1759018703.jpg', '17590187030.jpg', 13, 28, '2025-09-28 00:18:23', '2025-09-28 00:18:23'),
(129, 'Montre Pulsar Pt3749x1', 'montre-pulsar-pt3749x1', 'Montre Pulsar Pt3749x1', 'Montre Pulsar Pt3749x1', 2800.00, 1250.00, 'vvc', 'instock', 0, 12, '1759018828.jpg', '17590188280.jpg', 13, 28, '2025-09-28 00:20:28', '2025-09-28 00:20:28'),
(130, 'Pulsar Chrono Pt3817x1 watch', 'pulsar-chrono-pt3817x1-watch', 'Pulsar Chrono Pt3817x1 watch', 'Pulsar Chrono Pt3817x1 watch', 1700.00, 1290.00, 'fdf', 'instock', 0, 12, '1759018914.jpg', '17590189140.jpg', 13, 28, '2025-09-28 00:21:54', '2025-09-28 00:21:54'),
(131, 'Pulsar Chrono Pt3007x1 watch', 'pulsar-chrono-pt3007x1-watch', 'Pulsar Chrono Pt3007x1 watch', 'Pulsar Chrono Pt3007x1 watch', 1700.00, 1250.00, 'gvgv', 'instock', 0, 12, '1759019005.jpg', '17590190050.jpg', 13, 28, '2025-09-28 00:23:25', '2025-09-28 00:23:25'),
(132, 'Pulsar Chrono Pt3921x1 watch', 'pulsar-chrono-pt3921x1-watch', 'Pulsar Chrono Pt3921x1 watch', 'Pulsar Chrono Pt3921x1 watch', 1800.00, 1290.00, 'vfvfd', 'instock', 0, 12, '1759019099.jpg', '17590190990.jpg', 13, 28, '2025-09-28 00:24:59', '2025-09-28 00:24:59'),
(133, 'Men\'s Watch Sector R3251578011', 'mens-watch-sector-r3251578011', 'Men\'s Watch Sector R3251578011', 'Men\'s Watch Sector R3251578011', 1800.00, 1590.00, 'gfd', 'instock', 0, 12, '1759019210.jpg', '17590192100.jpg', 13, 31, '2025-09-28 00:26:50', '2025-09-28 00:26:50'),
(134, 'Men\'s Watch Sector R3273776001', 'mens-watch-sector-r3273776001', 'Men\'s Watch Sector R3273776001', 'Men\'s Watch Sector R3273776001', 2800.00, 2490.00, 'wswse', 'instock', 0, 12, '1759019334.jpg', '17590193340.jpg', 13, 31, '2025-09-28 00:28:54', '2025-09-28 00:28:54'),
(135, 'Men\'s Watch Sector R3273661032', 'mens-watch-sector-r3273661032', 'Men\'s Watch Sector R3273661032', 'Men\'s Watch Sector R3273661032', 2800.00, 2290.00, 'vfvfc', 'instock', 0, 12, '1759019423.jpg', '17590194240.jpg', 13, 31, '2025-09-28 00:30:24', '2025-09-28 00:30:51'),
(136, 'Men\'s Watch Sector R3273643002', 'mens-watch-sector-r3273643002', 'Men\'s Watch Sector R3273643002', 'Men\'s Watch Sector R3273643002', 3000.00, 2790.00, 'bvbv', 'instock', 0, 12, '1759019591.jpg', '17590195910.jpg', 13, 31, '2025-09-28 00:33:11', '2025-09-28 00:33:11'),
(137, 'Men\'s Watch Sector R3273776003', 'mens-watch-sector-r3273776003', 'Men\'s Watch Sector R3273776003', 'Men\'s Watch Sector R3273776003', 2600.00, 2290.00, 'dcdcs', 'instock', 0, 12, '1759019662.jpg', '17590196620.jpg', 13, 31, '2025-09-28 00:34:22', '2025-09-28 00:34:22'),
(138, 'Men\'s Watch Sector R3273643008', 'mens-watch-sector-r3273643008', 'Men\'s Watch Sector R3273643008', 'Men\'s Watch Sector R3273643008', 3000.00, 2790.00, 'cxc', 'instock', 0, 12, '1759019747.jpg', '17590197470.jpg', 13, 31, '2025-09-28 00:35:47', '2025-09-28 00:35:47'),
(139, 'Men\'s Watch Sector R3271602009', 'mens-watch-sector-r3271602009', 'Men\'s Watch Sector R3271602009', 'Men\'s Watch Sector R3271602009', 2600.00, 2290.00, 'vfvfcs', 'instock', 0, 12, '1759019827.jpg', '17590198270.jpg', 13, 31, '2025-09-28 00:37:07', '2025-09-28 00:37:07'),
(140, 'Lotus Men\'s Watch 18836/2', 'lotus-mens-watch-188362', 'Lotus Men\'s Watch 18836/2', 'Lotus Men\'s Watch 18836/2', 2099.00, 1895.00, 'dsdsa', 'instock', 0, 12, '1759019946.jpg', '17590199460.jpg', 13, 25, '2025-09-28 00:39:06', '2025-09-28 00:39:06'),
(141, 'Lotus Men\'s Watch 18836/3', 'lotus-mens-watch-188363', 'Lotus Men\'s Watch 18836/3', 'Lotus Men\'s Watch 18836/3', 2090.00, 1895.00, 'bvn', 'instock', 0, 12, '1759020030.jpg', '17590200300.jpg', 13, 25, '2025-09-28 00:40:30', '2025-09-28 00:40:30'),
(142, 'Lotus Men\'s Watch 18855/2', 'lotus-mens-watch-188552', 'Lotus Men\'s Watch 18855/2', 'Lotus Men\'s Watch 18855/2', 2000.00, 1895.00, 'vcvxv', 'instock', 0, 12, '1759020102.jpg', '17590201020.jpg', 13, 25, '2025-09-28 00:41:42', '2025-09-28 00:41:42'),
(143, 'Lotus Men\'s Watch 18854/3', 'lotus-mens-watch-188543', 'Lotus Men\'s Watch 18854/3', 'Lotus Men\'s Watch 18854/3', 1930.00, 1600.00, 'fvcd', 'instock', 1, 12, '1759020180.jpg', '17590201800.jpg', 13, 25, '2025-09-28 00:43:00', '2025-09-28 00:43:00'),
(144, 'Lotus Men\'s Watch 18855/1', 'lotus-mens-watch-188551', 'Lotus Men\'s Watch 18855/1', 'Lotus Men\'s Watch 18855/1', 2032.00, 1895.00, 'cccx', 'instock', 0, 12, '1759020253.jpg', '17590202530.jpg', 13, 25, '2025-09-28 00:44:13', '2025-09-28 00:44:13'),
(145, 'Michael Kors Mk5550 Men\'s Watch', 'michael-kors-mk5550-mens-watch', 'Michael Kors Mk5550 Men\'s Watch', 'Michael Kors Mk5550 Men\'s Watch', 2890.00, 2690.00, 'ght', 'instock', 0, 12, '1759020364.jpg', '17590203640.jpg', 13, 27, '2025-09-28 00:46:04', '2025-09-28 00:46:04'),
(146, 'Michael Kors Mk8276 Men\'s Watch', 'michael-kors-mk8276-mens-watch', 'Michael Kors Mk8276 Men\'s Watch', 'Michael Kors Mk8276 Men\'s Watch', 3500.00, 3150.00, 'vcbx', 'instock', 0, 12, '1759020467.jpg', '17590204670.jpg', 13, 27, '2025-09-28 00:47:47', '2025-09-28 00:47:47'),
(147, 'Michael Kors Mk8280 Men\'s Watch', 'michael-kors-mk8280-mens-watch', 'Michael Kors Mk8280 Men\'s Watch', 'Michael Kors Mk8280 Men\'s Watch', 3700.00, 3090.00, 'jhf', 'instock', 0, 12, '1759020555.jpg', '17590205550.jpg', 13, 27, '2025-09-28 00:49:16', '2025-09-28 00:49:16'),
(148, 'Michael Kors Mk8602 Men\'s Watch', 'michael-kors-mk8602-mens-watch', 'Michael Kors Mk8602 Men\'s Watch', 'Michael Kors Mk8602 Men\'s Watch', 3600.00, 3000.00, 'vbcb', 'instock', 0, 12, '1759020642.jpg', '17590206420.jpg', 13, 27, '2025-09-28 00:50:42', '2025-09-28 00:50:42'),
(149, 'Michael Kors Mk8320 Men\'s Watch', 'michael-kors-mk8320-mens-watch', 'Michael Kors Mk8320 Men\'s Watch', 'Michael Kors Mk8320 Men\'s Watch', 3900.00, 3200.00, 'dfvcs', 'instock', 0, 12, '1759020714.jpg', '17590207140.jpg', 13, 27, '2025-09-28 00:51:54', '2025-09-28 00:51:54'),
(150, 'Michael Kors Mk8465 Men\'s Watch', 'michael-kors-mk8465-mens-watch', 'Michael Kors Mk8465 Men\'s Watch', 'Michael Kors Mk8465 Men\'s Watch', 3400.00, 3450.00, 'vvvvc', 'instock', 0, 12, '1759020870.jpg', '17590208700.jpg', 13, 27, '2025-09-28 00:54:30', '2025-09-28 00:54:30'),
(151, 'Michael Kors Mk5976 Men\'s Watch', 'michael-kors-mk5976-mens-watch', 'Michael Kors Mk5976 Men\'s Watch', 'Michael Kors Mk5976 Men\'s Watch', 3700.00, 3100.00, 'vvvvvc', 'instock', 0, 12, '1759020943.jpg', '17590209430.jpg', 13, 27, '2025-09-28 00:55:43', '2025-09-28 00:55:43'),
(152, 'Michael Kors Mk8369 Men\'s Watch', 'michael-kors-mk8369-mens-watch', 'Michael Kors Mk8369 Men\'s Watch', 'Michael Kors Mk8369 Men\'s Watch', 3200.00, 2850.00, 'dddssa', 'instock', 0, 12, '1759021009.jpg', '17590210090.jpg', 13, 27, '2025-09-28 00:56:49', '2025-09-28 00:56:49'),
(153, 'Royal London Men\'s Watch 41323-06', 'royal-london-mens-watch-41323-06', 'Royal London Men\'s Watch 41323-06', 'Royal London Men\'s Watch 41323-06', 3000.00, 2690.00, 'vcvcvc', 'instock', 0, 12, '1759021258.jpg', '17590212580.jpg', 13, 29, '2025-09-28 01:00:58', '2025-09-28 01:00:58'),
(154, 'Royal London Men\'s Watch 41299-01', 'royal-london-mens-watch-41299-01', 'Royal London Men\'s Watch 41299-01', 'Royal London Men\'s Watch 41299-01', 2800.00, 2290.00, 'oo', 'instock', 0, 12, '1759021344.jpg', '17590213440.jpg', 13, 29, '2025-09-28 01:02:24', '2025-09-28 01:02:24'),
(155, 'Royal London Men\'s Watch 41297-03', 'royal-london-mens-watch-41297-03', 'Royal London Men\'s Watch 41297-03', 'Royal London Men\'s Watch 41297-03', 2500.00, 2190.00, 'dfsfs', 'instock', 0, 12, '1759021431.jpg', '17590214310.jpg', 13, 29, '2025-09-28 01:03:51', '2025-09-28 01:03:51'),
(156, 'Kenneth Cole Men\'s Watch Kc14946011', 'kenneth-cole-mens-watch-kc14946011', 'Kenneth Cole Men\'s Watch Kc14946011', 'Kenneth Cole Men\'s Watch Kc14946011', 2400.00, 2190.00, 'bvbvbv', 'instock', 0, 12, '1759021553.jpg', '17590215540.jpeg', 13, 22, '2025-09-28 01:05:54', '2025-09-28 01:06:28'),
(157, 'Kenneth Cole Men\'s Watch Kc15057009', 'kenneth-cole-mens-watch-kc15057009', 'Kenneth Cole Men\'s Watch Kc15057009', 'Kenneth Cole Men\'s Watch Kc15057009', 2000.00, 1690.00, 'vbvbvb', 'instock', 0, 12, '1759021662.jpg', '17590216620.jpg', 13, 22, '2025-09-28 01:07:42', '2025-09-28 01:07:42'),
(158, 'Kenneth Cole Men\'s Watch Kc14946010', 'kenneth-cole-mens-watch-kc14946010', 'Kenneth Cole Men\'s Watch Kc14946010', 'Kenneth Cole Men\'s Watch Kc14946010', 2900.00, 2290.00, 'nbnb', 'instock', 0, 12, '1759021741.jpg', '17590217410.jpg', 13, 22, '2025-09-28 01:09:01', '2025-09-28 01:09:01'),
(159, 'Kenneth Cole Men\'s Watch Kc3994', 'kenneth-cole-mens-watch-kc3994', 'Kenneth Cole Men\'s Watch Kc3994', 'Kenneth Cole Men\'s Watch Kc3994', 2000.00, 1690.00, 'gs', 'instock', 0, 12, '1759021829.jpg', '17590218290.jpg', 13, 22, '2025-09-28 01:10:29', '2025-09-28 01:10:29'),
(160, 'Kenneth Cole Men\'s Watch Kc9207', 'kenneth-cole-mens-watch-kc9207', 'Kenneth Cole Men\'s Watch Kc9207', 'Kenneth Cole Men\'s Watch Kc9207', 2000.00, 1490.00, '13', 'instock', 0, 12, '1759021914.jpg', '17590219140.jpg', 13, 22, '2025-09-28 01:11:54', '2025-09-28 01:11:54'),
(161, 'Kenneth Cole Men\'s Watch Kc15059004', 'kenneth-cole-mens-watch-kc15059004', 'Kenneth Cole Men\'s Watch Kc15059004', 'Kenneth Cole Men\'s Watch Kc15059004', 1900.00, 1390.00, 'dfcx', 'instock', 0, 12, '1759021990.jpg', '17590219900.jpg', 13, 22, '2025-09-28 01:13:10', '2025-09-28 01:13:10'),
(162, 'Kenneth Cole Men\'s Watch Kc15059005', 'kenneth-cole-mens-watch-kc15059005', 'Kenneth Cole Men\'s Watch Kc15059005', 'Kenneth Cole Men\'s Watch Kc15059005', 2000.00, 1690.00, 'wwwww', 'instock', 0, 12, '1759022067.jpg', '17590220670.jpg', 13, 22, '2025-09-28 01:14:27', '2025-09-28 01:14:27'),
(163, 'Kenneth Cole Monroe Watch', 'kenneth-cole-monroe-watch', 'Kenneth Cole Monroe Watch', 'Kenneth Cole Monroe Watch', 2000.00, 1690.00, 'cxcx', 'instock', 0, 12, '1759022149.jpg', '17590221490.jpg', 13, 22, '2025-09-28 01:15:50', '2025-09-28 01:15:50'),
(164, 'Claude Bernard Men\'s Watch 53007 37j Br', 'claude-bernard-mens-watch-53007-37j-br', 'Claude Bernard Men\'s Watch 53007 37j Br', 'Claude Bernard Men\'s Watch 53007 37j Br', 2800.00, 2350.00, 'vcvcv', 'instock', 0, 12, '1759069958.jpg', '17590699580.jpg', 13, 16, '2025-09-28 14:32:38', '2025-09-28 14:32:38'),
(165, 'Claude Bernard 10222 3ca Buin1 Men\'s Watch', 'claude-bernard-10222-3ca-buin1-mens-watch', 'Claude Bernard 10222 3ca Buin1 Men\'s Watch', 'Claude Bernard 10222 3ca Buin1 Men\'s Watch', 5030.00, 4700.00, 'nvnvn', 'instock', 0, 12, '1759070052.jpg', '17590700520.jpg', 13, 16, '2025-09-28 14:34:12', '2025-09-28 14:34:12'),
(166, 'Claude Bernard Men\'s Watch 10222 3ca Nv', 'claude-bernard-mens-watch-10222-3ca-nv', 'Claude Bernard Men\'s Watch 10222 3ca Nv', 'Claude Bernard Men\'s Watch 10222 3ca Nv', 5030.00, 4700.00, 'ffds', 'instock', 0, 12, '1759070133.jpg', '17590701330.jpg', 13, 17, '2025-09-28 14:35:33', '2025-09-28 14:35:33'),
(167, 'Claude Bernard 10222 37rc Brir1 Men\'s Watch', 'claude-bernard-10222-37rc-brir1-mens-watch', 'Claude Bernard 10222 37rc Brir1 Men\'s Watch', 'Claude Bernard 10222 37rc Brir1 Men\'s Watch', 5300.00, 4850.00, 'mn', 'instock', 0, 12, '1759070233.jpg', '17590702330.jpg', 13, 16, '2025-09-28 14:37:13', '2025-09-28 14:37:13'),
(168, 'Claude Bernard Men\'s Watch 10222 37rc Buir1', 'claude-bernard-mens-watch-10222-37rc-buir1', 'Claude Bernard Men\'s Watch 10222 37rc Buir1', 'Claude Bernard Men\'s Watch 10222 37rc Buir1', 5300.00, 4850.00, 'l,l', 'instock', 0, 12, '1759070311.jpg', '17590703110.jpg', 13, 16, '2025-09-28 14:38:31', '2025-09-28 14:38:31'),
(169, 'Claude Bernard Men\'s Watch 63003 3m2 Ain', 'claude-bernard-mens-watch-63003-3m2-ain', 'Claude Bernard Men\'s Watch 63003 3m2 Ain', 'Claude Bernard Men\'s Watch 63003 3m2 Ain', 4000.00, 3300.00, '\'\'', 'instock', 0, 12, '1759070378.jpg', '17590703780.jpg', 13, 16, '2025-09-28 14:39:38', '2025-09-28 14:39:38'),
(170, 'Claude Bernard Men\'s Watch 63003 3m2 Buin', 'claude-bernard-mens-watch-63003-3m2-buin', 'Claude Bernard Men\'s Watch 63003 3m2 Buin', 'Claude Bernard Men\'s Watch 63003 3m2 Buin', 3600.00, 3300.00, '\';', 'instock', 1, 12, '1759070451.jpg', '17590704510.jpg', 13, 16, '2025-09-28 14:40:51', '2025-09-28 14:40:51'),
(171, 'Claude Bernard Men\'s Watch 63003 3m2 Nin', 'claude-bernard-mens-watch-63003-3m2-nin', 'Claude Bernard Men\'s Watch 63003 3m2 Nin', 'Claude Bernard Men\'s Watch 63003 3m2 Nin', 3600.00, 3300.00, '..,', 'instock', 0, 12, '1759070539.jpg', '17590705390.jpg', 13, 16, '2025-09-28 14:42:19', '2025-09-28 14:42:19'),
(172, 'Claude Bernard 63003 3 Nin Men\'s Watch', 'claude-bernard-63003-3-nin-mens-watch', 'Claude Bernard 63003 3 Nin Men\'s Watch', 'Claude Bernard 63003 3 Nin Men\'s Watch', 3000.00, 2550.00, '\'\'\';', 'instock', 0, 12, '1759070615.jpg', '17590706150.jpg', 13, 16, '2025-09-28 14:43:35', '2025-09-28 14:43:35'),
(173, 'Claude Bernard Men\'s Watch 63003 3 Ain', 'claude-bernard-mens-watch-63003-3-ain', 'Claude Bernard Men\'s Watch 63003 3 Ain', 'Claude Bernard Men\'s Watch 63003 3 Ain', 3000.00, 2550.00, ';;;;;;', 'instock', 0, 12, '1759070702.jpg', '17590707020.jpg', 13, 16, '2025-09-28 14:45:02', '2025-09-28 14:45:02'),
(174, 'Claude Bernard 63003 3 Buin Men\'s Watch', 'claude-bernard-63003-3-buin-mens-watch', 'Claude Bernard 63003 3 Buin Men\'s Watch', 'Claude Bernard 63003 3 Buin Men\'s Watch', 2900.00, 2550.00, 'ewewewe', 'instock', 0, 12, '1759070777.jpg', '17590707770.jpg', 13, 16, '2025-09-28 14:46:17', '2025-09-28 14:46:17'),
(175, 'Claude Bernard 63003 37r Brir Men\'s Watch', 'claude-bernard-63003-37r-brir-mens-watch', 'Claude Bernard 63003 37r Brir Men\'s Watch', 'Claude Bernard 63003 37r Brir Men\'s Watch', 3200.00, 2750.00, ';l\'', 'instock', 0, 12, '1759070867.jpg', '17590708670.jpg', 13, 16, '2025-09-28 14:47:47', '2025-09-28 14:47:47'),
(176, 'Claude Bernard Men\'s Watch 630003 37r Buir', 'claude-bernard-mens-watch-630003-37r-buir', 'Claude Bernard Men\'s Watch 630003 37r Buir', 'Claude Bernard Men\'s Watch 630003 37r Buir', 3060.00, 2750.00, '\\]', 'instock', 0, 12, '1759070982.jpg', '17590709820.jpg', 13, 16, '2025-09-28 14:49:42', '2025-09-28 14:49:42'),
(177, 'Claude Bernard 41001 37r Brir Men\'s Watch', 'claude-bernard-41001-37r-brir-mens-watch', 'Claude Bernard 41001 37r Brir Men\'s Watch', 'Claude Bernard 41001 37r Brir Men\'s Watch', 4300.00, 3950.00, ']]', 'instock', 0, 12, '1759071064.jpg', '17590710650.jpg', 13, 16, '2025-09-28 14:51:05', '2025-09-28 14:51:05'),
(178, 'Claude Bernard Men\'s Watch 01002 3m Ain', 'claude-bernard-mens-watch-01002-3m-ain', 'Claude Bernard Men\'s Watch 01002 3m Ain', 'Claude Bernard Men\'s Watch 01002 3m Ain', 4890.00, 4300.00, 'n,', 'instock', 0, 12, '1759071140.jpg', '17590711400.jpg', 13, 16, '2025-09-28 14:52:20', '2025-09-28 14:52:20'),
(179, 'Claude Bernard Men\'s Watch 01002 37r Air', 'claude-bernard-mens-watch-01002-37r-air', 'Claude Bernard Men\'s Watch 01002 37r Air', 'Claude Bernard Men\'s Watch 01002 37r Air', 4500.00, 4050.00, '\\\']', 'instock', 0, 12, '1759071219.jpg', '17590712190.jpg', 13, 16, '2025-09-28 14:53:39', '2025-09-28 14:53:39'),
(180, 'Claude Bernard Men\'s Watch 01002 37r Buir', 'claude-bernard-mens-watch-01002-37r-buir', 'Claude Bernard Men\'s Watch 01002 37r Buir', 'Claude Bernard Men\'s Watch 01002 37r Buir', 4500.00, 4050.00, '][][', 'instock', 0, 12, '1759071301.jpg', '17590713010.jpg', 13, 16, '2025-09-28 14:55:01', '2025-09-28 14:55:01'),
(181, 'Claude Bernard Men\'s Watch 01002 3 Ain', 'claude-bernard-mens-watch-01002-3-ain', 'Claude Bernard Men\'s Watch 01002 3 Ain', 'Claude Bernard Men\'s Watch 01002 3 Ain', 4100.00, 3650.00, '\\/', 'instock', 0, 12, '1759071383.jpg', '17590713830.jpg', 13, 16, '2025-09-28 14:56:23', '2025-09-28 14:56:23'),
(182, 'Claude Bernard Men\'s Watch 01002 3 Buin', 'claude-bernard-mens-watch-01002-3-buin', 'Claude Bernard Men\'s Watch 01002 3 Buin', 'Claude Bernard Men\'s Watch 01002 3 Buin', 4000.00, 3650.00, '=-', 'instock', 0, 12, '1759071475.jpg', '17590714750.jpg', 13, 16, '2025-09-28 14:57:55', '2025-09-28 14:57:55'),
(183, 'Claude Bernard Men\'s Watch 01002 3 Nin', 'claude-bernard-mens-watch-01002-3-nin', 'Claude Bernard Men\'s Watch 01002 3 Nin', 'Claude Bernard Men\'s Watch 01002 3 Nin', 3990.00, 3650.00, '\';\\', 'instock', 0, 12, '1759071561.jpg', '17590715610.jpg', 13, 16, '2025-09-28 14:59:21', '2025-09-28 14:59:21'),
(184, 'Claude Bernard Men\'s Watch 01002 3m2 Nin', 'claude-bernard-mens-watch-01002-3m2-nin', 'Claude Bernard Men\'s Watch 01002 3m2 Nin', 'Claude Bernard Men\'s Watch 01002 3m2 Nin', 4900.00, 4500.00, '12qe', 'instock', 0, 12, '1759071643.jpg', '17590716430.jpg', 13, 16, '2025-09-28 15:00:43', '2025-09-28 15:00:43'),
(185, 'Claude Bernard Men\'s Watch 01002 3m2 Buin', 'claude-bernard-mens-watch-01002-3m2-buin', 'Claude Bernard Men\'s Watch 01002 3m2 Buin', 'Claude Bernard Men\'s Watch 01002 3m2 Buin', 5000.00, 4500.00, '\\s', 'instock', 0, 12, '1759071786.jpg', '17590717860.jpg', 13, 16, '2025-09-28 15:03:06', '2025-09-28 15:03:06'),
(186, 'Claude Bernard Men\'s Watch 01002 3m2 Ain', 'claude-bernard-mens-watch-01002-3m2-ain', 'Claude Bernard Men\'s Watch 01002 3m2 Ain', 'Claude Bernard Men\'s Watch 01002 3m2 Ain', 5000.00, 4500.00, '\\a\'', 'instock', 0, 12, '1759071881.jpg', '17590718820.jpg', 13, 16, '2025-09-28 15:04:42', '2025-09-28 15:04:42'),
(187, 'Claude Bernard 85017 37r Air2 Men\'s Watch', 'claude-bernard-85017-37r-air2-mens-watch', 'Claude Bernard 85017 37r Air2 Men\'s Watch', 'Claude Bernard 85017 37r Air2 Men\'s Watch', 8300.00, 7950.00, '12qwe', 'instock', 1, 12, '1759071975.jpg', '17590719750.jpg', 13, 16, '2025-09-28 15:06:15', '2025-09-28 15:06:15'),
(188, 'Claude Bernard Men\'s Watch 85017 3m2 Rbun', 'claude-bernard-mens-watch-85017-3m2-rbun', 'Claude Bernard Men\'s Watch 85017 3m2 Rbun', 'Claude Bernard Men\'s Watch 85017 3m2 Rbun', 8500.00, 7950.00, '2345', 'instock', 0, 12, '1759072068.jpg', '17590720680.jpg', 13, 16, '2025-09-28 15:07:48', '2025-09-28 15:07:48'),
(189, 'Guess Gw0056g1 Men\'s Watch', 'guess-gw0056g1-mens-watch', 'Guess Gw0056g1 Men\'s Watch', 'Guess Gw0056g1 Men\'s Watch', 2800.00, 2400.00, ',xm', 'instock', 0, 12, '1759072177.jpg', '17590721770.jpg', 13, 21, '2025-09-28 15:09:37', '2025-09-28 15:09:37'),
(190, 'Guess Men\'s Watch W0379g3', 'guess-mens-watch-w0379g3', 'Guess Men\'s Watch W0379g3', 'Guess Men\'s Watch W0379g3', 2300.00, 1999.00, ';\'[p', 'instock', 0, 12, '1759072275.jpg', '17590722750.jpg', 13, 21, '2025-09-28 15:11:15', '2025-09-28 15:11:15'),
(191, 'Guess Fuel Men\'s Watch W0802g1', 'guess-fuel-mens-watch-w0802g1', 'Guess Fuel Men\'s Watch W0802g1', 'Guess Fuel Men\'s Watch W0802g1', 2300.00, 1890.00, '\'s\'', 'instock', 0, 12, '1759072353.jpg', '17590723540.jpg', 13, 16, '2025-09-28 15:12:34', '2025-09-28 15:12:34'),
(192, 'Guess Surge Men\'s Watch W1168g3', 'guess-surge-mens-watch-w1168g3', 'Guess Surge Men\'s Watch W1168g3', 'Guess Surge Men\'s Watch W1168g3', 2900.00, 2390.00, '\\a\'f', 'instock', 0, 12, '1759072503.jpg', '17590725030.jpg', 13, 16, '2025-09-28 15:15:03', '2025-09-28 15:15:03'),
(193, 'Daniel Wellington Classic Reading 40 watch', 'daniel-wellington-classic-reading-40-watch', 'Daniel Wellington Classic Reading 40 watch', 'Daniel Wellington Classic Reading 40 watch', 2300.00, 1990.00, '\';\';\'', 'instock', 0, 12, '1759072654.jpg', '17590726540.jpg', 13, 16, '2025-09-28 15:17:34', '2025-09-28 15:17:34'),
(194, 'Daniel Wellington Dapper York 38 watch', 'daniel-wellington-dapper-york-38-watch', 'Daniel Wellington Dapper York 38 watch', 'Daniel Wellington Dapper York 38 watch', 2300.00, 1799.00, '\\\'][', 'instock', 0, 12, '1759072750.jpg', '17590727510.jpg', 13, 18, '2025-09-28 15:19:11', '2025-09-28 15:19:11'),
(195, 'Daniel Wellington Classic Glasgow 36 watch', 'daniel-wellington-classic-glasgow-36-watch', 'Daniel Wellington Classic Glasgow 36 watch', 'Daniel Wellington Classic Glasgow 36 watch', 1900.00, 1599.00, '\'g\'', 'instock', 0, 12, '1759072834.jpg', '17590728340.jpg', 13, 18, '2025-09-28 15:20:34', '2025-09-28 15:20:34'),
(196, 'Daniel Wellington Classic Cambridge 40 watch', 'daniel-wellington-classic-cambridge-40-watch', 'Daniel Wellington Classic Cambridge 40 watch', 'Daniel Wellington Classic Cambridge 40 watch', 2090.00, 1799.00, 'cbvmsa', 'instock', 0, 12, '1759072926.jpg', '17590729260.jpg', 13, 18, '2025-09-28 15:22:07', '2025-09-28 15:22:07'),
(197, 'Lorus Rl447bx9 Men\'s Watch', 'lorus-rl447bx9-mens-watch', 'Lorus Rl447bx9 Men\'s Watch', 'Lorus Rl447bx9 Men\'s Watch', 2000.00, 1790.00, '[p[p[', 'instock', 0, 12, '1759073038.jpg', '17590730380.jpg', 13, 24, '2025-09-28 15:23:58', '2025-09-28 15:23:58'),
(198, 'Lorus Rl443bx9 Men\'s Watch', 'lorus-rl443bx9-mens-watch', 'Lorus Rl443bx9 Men\'s Watch', 'Lorus Rl443bx9 Men\'s Watch', 2300.00, 1890.00, 'jds', 'instock', 0, 12, '1759073119.jpg', '17590731190.jpg', 13, 24, '2025-09-28 15:25:19', '2025-09-28 15:25:19'),
(199, 'Lorus Rh357ax9 Men\'s Watch', 'lorus-rh357ax9-mens-watch', 'Lorus Rh357ax9 Men\'s Watch', 'Lorus Rh357ax9 Men\'s Watch', 1200.00, 990.00, '\'a\'a\'k', 'instock', 0, 12, '1759073215.jpg', '17590732150.jpg', 13, 24, '2025-09-28 15:26:55', '2025-09-28 15:26:55'),
(200, 'Lorus Rp621cx-9 watch', 'lorus-rp621cx-9-watch', 'Lorus Rp621cx-9 watch', 'Lorus Rp621cx-9 watch', 1500.00, 1190.00, ';sls', 'instock', 0, 12, '1759073287.jpg', '17590732870.jpg', 13, 24, '2025-09-28 15:28:08', '2025-09-28 15:28:08'),
(201, 'Santa Barbara Men\'s Watch Sb1102222', 'santa-barbara-mens-watch-sb1102222', 'Santa Barbara Men\'s Watch Sb1102222', 'Santa Barbara Men\'s Watch Sb1102222', 3000.00, 2800.00, 'kdskj', 'instock', 0, 12, '1759073426.jpg', '17590734260.jpg', 13, 30, '2025-09-28 15:30:27', '2025-09-28 15:30:27'),
(202, 'Santa Barbara Men\'s Watch Sb1102005', 'santa-barbara-mens-watch-sb1102005', 'Santa Barbara Men\'s Watch Sb1102005', 'Santa Barbara Men\'s Watch Sb1102005', 2800.00, 2300.00, 'eqp', 'instock', 0, 12, '1759073535.jpg', '17590735350.jpg', 13, 30, '2025-09-28 15:32:15', '2025-09-28 15:32:15'),
(203, 'Santa Barbara Men\'s Watch Sb1102255', 'santa-barbara-mens-watch-sb1102255', 'Santa Barbara Men\'s Watch Sb1102255', 'Santa Barbara Men\'s Watch Sb1102255', 3000.00, 2850.00, 'lskd', 'instock', 0, 12, '1759073610.jpg', '17590736100.jpg', 13, 30, '2025-09-28 15:33:30', '2025-09-28 15:33:30'),
(204, 'Santa Barbara Men\'s Watch Sb1102142', 'santa-barbara-mens-watch-sb1102142', 'Santa Barbara Men\'s Watch Sb1102142', 'Santa Barbara Men\'s Watch Sb1102142', 2900.00, 2490.00, 'werdf', 'instock', 0, 12, '1759073692.jpg', '17590736920.jpg', 13, 30, '2025-09-28 15:34:52', '2025-09-28 15:34:52'),
(205, 'Santa Barbara Men\'s Watch Sb1102163', 'santa-barbara-mens-watch-sb1102163', 'Santa Barbara Men\'s Watch Sb1102163', 'Santa Barbara Men\'s Watch Sb1102163', 2900.00, 2500.00, '\'sa', 'instock', 0, 12, '1759074232.jpg', '17590742320.jpg', 13, 30, '2025-09-28 15:43:52', '2025-09-28 15:43:52'),
(206, 'Santa Barbara Men\'s Watch Sb1102095', 'santa-barbara-mens-watch-sb1102095', 'Santa Barbara Men\'s Watch Sb1102095', 'Santa Barbara Men\'s Watch Sb1102095', 3000.00, 2450.00, '[\'[;p', 'instock', 0, 12, '1759074320.jpg', '17590743200.jpg', 13, 30, '2025-09-28 15:45:20', '2025-09-28 15:45:20'),
(207, 'Santa Barbara Men\'s Watch Sb1102153', 'santa-barbara-mens-watch-sb1102153', 'Santa Barbara Men\'s Watch Sb1102153', 'Santa Barbara Men\'s Watch Sb1102153', 2300.00, 2000.00, 'fdde', 'instock', 0, 12, '1759074398.jpg', '17590743980.jpg', 13, 30, '2025-09-28 15:46:38', '2025-09-28 15:46:38'),
(208, 'Santa Barbara Men\'s Watch Sb1101952', 'santa-barbara-mens-watch-sb1101952', 'Santa Barbara Men\'s Watch Sb1101952', 'Santa Barbara Men\'s Watch Sb1101952', 2800.00, 2300.00, 'fdsqe', 'instock', 0, 12, '1759074496.jpg', '17590744960.jpg', 13, 30, '2025-09-28 15:48:16', '2025-09-28 15:48:16'),
(209, 'Santa Barbara Men\'s Watch Sb1101956', 'santa-barbara-mens-watch-sb1101956', 'Santa Barbara Men\'s Watch Sb1101956', 'Santa Barbara Men\'s Watch Sb1101956', 2600.00, 2300.00, 'dfdfdfs', 'instock', 0, 12, '1759074584.jpg', '17590745840.jpg', 13, 30, '2025-09-28 15:49:44', '2025-09-28 15:49:44'),
(210, 'Santa Barbara Men\'s Watch Sb1102394', 'santa-barbara-mens-watch-sb1102394', 'Santa Barbara Men\'s Watch Sb1102394', 'Santa Barbara Men\'s Watch Sb1102394', 2300.00, 2000.00, 'wewewewew', 'instock', 0, 12, '1759074678.jpg', '17590746780.jpg', 13, 30, '2025-09-28 15:51:18', '2025-09-28 15:51:18'),
(211, 'Santa Barbara Men\'s Watch Sb1102393', 'santa-barbara-mens-watch-sb1102393', 'Santa Barbara Men\'s Watch Sb1102393', 'Santa Barbara Men\'s Watch Sb1102393', 2300.00, 2000.00, 'cvcvcvvc', 'instock', 0, 12, '1759074775.jpg', '17590747750.jpeg', 13, 30, '2025-09-28 15:52:55', '2025-09-28 15:52:55'),
(212, 'Flik Flak Children\'s Watch Fbnp147', 'flik-flak-childrens-watch-fbnp147', 'Flik Flak Children\'s Watch Fbnp147', 'Flik Flak Children\'s Watch Fbnp147', 800.00, 650.00, 'dfdes', 'instock', 0, 12, '1759075395.jpg', '17590753960.jpg', 11, 36, '2025-09-28 16:03:16', '2025-09-28 16:03:16'),
(213, 'Flik Flak Children\'s Watch Zfcsp053', 'flik-flak-childrens-watch-zfcsp053', 'Flik Flak Children\'s Watch Zfcsp053', 'Flik Flak Children\'s Watch Zfcsp053', 1000.00, 850.00, 'sjdhowheoiu', 'instock', 0, 12, '1759075617.jpg', '17590756170.jpg', 11, 36, '2025-09-28 16:06:57', '2025-09-28 16:06:57'),
(214, 'Flik Flak Children\'s Watch Zfpsp049', 'flik-flak-childrens-watch-zfpsp049', 'Flik Flak Children\'s Watch Zfpsp049', 'Flik Flak Children\'s Watch Zfpsp049', 900.00, 800.00, '2323231', 'instock', 0, 12, '1759075722.jpg', '17590757220.jpg', 11, 36, '2025-09-28 16:08:42', '2025-09-28 16:08:42'),
(215, 'Flik Flak Children\'s Watch Zfpsp058', 'flik-flak-childrens-watch-zfpsp058', 'Flik Flak Children\'s Watch Zfpsp058', 'Flik Flak Children\'s Watch Zfpsp058', 900.00, 800.00, 'p;p', 'instock', 0, 12, '1759075820.jpg', '17590758200.jpg', 11, 36, '2025-09-28 16:10:20', '2025-09-28 16:10:20'),
(216, 'Flik Flak Children\'s Watch Zfflp006', 'flik-flak-childrens-watch-zfflp006', 'Flik Flak Children\'s Watch Zfflp006', 'Flik Flak Children\'s Watch Zfflp006', 1000.00, 900.00, 'ererd', 'instock', 0, 12, '1759075958.jpg', '17590759580.png', 13, 36, '2025-09-28 16:12:39', '2025-09-28 16:12:39'),
(217, 'Children\'s Watch Flik Flak Zfbnp187', 'childrens-watch-flik-flak-zfbnp187', 'Children\'s Watch Flik Flak Zfbnp187', 'Children\'s Watch Flik Flak Zfbnp187', 800.00, 650.00, 'dfdfdfds', 'instock', 0, 12, '1759076052.jpg', '17590760530.jpg', 11, 36, '2025-09-28 16:14:13', '2025-09-28 16:14:13'),
(218, 'Flik Flak Zfbnp178 Children\'s Watch', 'flik-flak-zfbnp178-childrens-watch', 'Flik Flak Zfbnp178 Children\'s Watch', 'Flik Flak Zfbnp178 Children\'s Watch', 800.00, 650.00, '232324', 'instock', 0, 12, '1759076154.jpg', '17590761540.jpg', 11, 36, '2025-09-28 16:15:54', '2025-09-28 16:15:54'),
(219, 'Flik Flak Children\'s Watch Zfpnp079', 'flik-flak-childrens-watch-zfpnp079', 'Flik Flak Children\'s Watch Zfpnp079', 'Flik Flak Children\'s Watch Zfpnp079', 800.00, 650.00, 'kjks', 'instock', 0, 12, '1759078044.jpg', '17590780440.jpg', 11, 36, '2025-09-28 16:47:24', '2025-09-28 16:47:24'),
(220, 'Flik Flak Zfbnp150 Children\'s Watch', 'flik-flak-zfbnp150-childrens-watch', 'Flik Flak Zfbnp150 Children\'s Watch', 'Flik Flak Zfbnp150 Children\'s Watch', 800.00, 650.00, '235', 'instock', 0, 12, '1759078161.jpg', '17590781610.jpg', 11, 36, '2025-09-28 16:49:21', '2025-09-28 16:49:21'),
(221, 'Flik Flak Zfpnp121 Children\'s Watch', 'flik-flak-zfpnp121-childrens-watch', 'Flik Flak Zfpnp121 Children\'s Watch', 'Flik Flak Zfpnp121 Children\'s Watch', 800.00, 700.00, ';plp', 'instock', 0, 12, '1759078295.jpg', '17590782950.jpg', 11, 36, '2025-09-28 16:51:36', '2025-09-28 16:51:36'),
(222, 'Flik Flak Children\'s Watch Zfpsp047', 'flik-flak-childrens-watch-zfpsp047', 'Flik Flak Children\'s Watch Zfpsp047', 'Flik Flak Children\'s Watch Zfpsp047', 850.00, 750.00, '\'[;', 'instock', 0, 12, '1759078384.jpg', '17590783840.jpg', 11, 36, '2025-09-28 16:53:04', '2025-09-28 16:53:04'),
(223, 'Flik Flak Zfbnp191 Children\'s Watch', 'flik-flak-zfbnp191-childrens-watch', 'Flik Flak Zfbnp191 Children\'s Watch', 'Flik Flak Zfbnp191 Children\'s Watch', 800.00, 650.00, '\\]][', 'instock', 0, 12, '1759078538.jpg', '17590785380.jpg', 11, 36, '2025-09-28 16:55:38', '2025-09-28 16:55:38'),
(224, 'Casio Ae-1500wh-8bvdf Men\'s Watch', 'casio-ae-1500wh-8bvdf-mens-watch', 'Casio Ae-1500wh-8bvdf Men\'s Watch', 'Casio Ae-1500wh-8bvdf Men\'s Watch', 900.00, 799.00, '23e', 'instock', 0, 12, '1759230447.jpg', '17592304480.jpg', 13, 15, '2025-09-30 11:07:28', '2025-09-30 11:07:28'),
(225, 'Casio Mdv-107d-3a1 Men\'s Watch', 'casio-mdv-107d-3a1-mens-watch', 'Casio Mdv-107d-3a1 Men\'s Watch', 'Casio Mdv-107d-3a1 Men\'s Watch', 1999.00, 1399.00, ';.,', 'instock', 0, 12, '1759230547.jpg', '17592305470.jpg', 13, 15, '2025-09-30 11:09:07', '2025-09-30 11:09:07'),
(226, 'Casio Mtp-1375-1avdf Men\'s Watch', 'casio-mtp-1375-1avdf-mens-watch', 'Casio Mtp-1375-1avdf Men\'s Watch', 'Casio Mtp-1375-1avdf Men\'s Watch', 1700.00, 1199.00, 'wsx', 'instock', 0, 12, '1759230627.jpg', '17592306270.jpg', 13, 15, '2025-09-30 11:10:28', '2025-09-30 11:10:28'),
(227, 'Casio Mtp-1375d-2avdf Men\'s Watch', 'casio-mtp-1375d-2avdf-mens-watch', 'Casio Mtp-1375d-2avdf Men\'s Watch', 'Casio Mtp-1375d-2avdf Men\'s Watch', 1500.00, 1199.00, '.,ml', 'instock', 0, 12, '1759230711.jpg', '17592307110.jpg', 13, 15, '2025-09-30 11:11:51', '2025-09-30 11:11:51'),
(228, 'Casio Mtp-1375d-3avdf Men\'s Watch', 'casio-mtp-1375d-3avdf-mens-watch', 'Casio Mtp-1375d-3avdf Men\'s Watch', 'Casio Mtp-1375d-3avdf Men\'s Watch', 1800.00, 1299.00, 'waz', 'instock', 0, 12, '1759230789.jpg', '17592307890.jpg', 13, 15, '2025-09-30 11:13:09', '2025-09-30 11:13:09'),
(229, 'Casio Mtp-e725d-1avdf Men\'s Watch', 'casio-mtp-e725d-1avdf-mens-watch', 'Casio Mtp-e725d-1avdf Men\'s Watch', 'Casio Mtp-e725d-1avdf Men\'s Watch', 1400.00, 989.00, 'edc', 'instock', 1, 12, '1759230867.jpg', '17592308670.jpg', 13, 15, '2025-09-30 11:14:27', '2025-09-30 11:14:27'),
(230, 'Casio Mtp-v004d-1b2ud Men\'s Watch', 'casio-mtp-v004d-1b2ud-mens-watch', 'Casio Mtp-v004d-1b2ud Men\'s Watch', 'Casio Mtp-v004d-1b2ud Men\'s Watch', 1000.00, 799.00, 'rfv', 'instock', 0, 12, '1759230947.jpg', '17592309470.jpg', 13, 15, '2025-09-30 11:15:47', '2025-09-30 11:15:47'),
(231, 'Casio Mtp-v004d-2bvdf Men\'s Watch', 'casio-mtp-v004d-2bvdf-mens-watch', 'Casio Mtp-v004d-2bvdf Men\'s Watch', 'Casio Mtp-v004d-2bvdf Men\'s Watch', 1000.00, 799.00, 'esz', 'instock', 0, 12, '1759231020.jpg', '17592310200.jpg', 13, 15, '2025-09-30 11:17:00', '2025-09-30 11:17:00');
INSERT INTO `products` (`id`, `name`, `slug`, `short_description`, `description`, `regular_price`, `sale_price`, `SKU`, `stock_status`, `featured`, `quantity`, `image`, `images`, `category_id`, `brand_id`, `created_at`, `updated_at`) VALUES
(233, 'Casio Mtp-v006l-1b2udf Men\'s Watch', 'casio-mtp-v006l-1b2udf-mens-watch', 'Casio Mtp-v006l-1b2udf Men\'s Watch', 'Casio Mtp-v006l-1b2udf Men\'s Watch', 1000.00, 799.00, 'wdsx', 'instock', 0, 12, '1759231173.jpg', '17592311730.jpg', 13, 15, '2025-09-30 11:19:33', '2025-09-30 11:19:33'),
(234, 'Casio Mtp-vd03b-3avdf Men\'s Watch', 'casio-mtp-vd03b-3avdf-mens-watch', 'Casio Mtp-vd03b-3avdf Men\'s Watch', 'Casio Mtp-vd03b-3avdf Men\'s Watch', 1700.00, 1199.00, 'rfvd', 'instock', 0, 12, '1759231258.jpg', '17592312580.jpg', 13, 15, '2025-09-30 11:20:58', '2025-09-30 11:20:58'),
(235, 'Casio Mtp-vd03d-1audf Men\'s Watch', 'casio-mtp-vd03d-1audf-mens-watch', 'Casio Mtp-vd03d-1audf Men\'s Watch', 'Casio Mtp-vd03d-1audf Men\'s Watch', 1300.00, 949.00, '1wdc', 'instock', 0, 12, '1759231345.jpg', '17592313460.jpg', 13, 15, '2025-09-30 11:22:26', '2025-09-30 11:22:26'),
(236, 'Casio Mtp-vd03d-2audf Men\'s Watch', 'casio-mtp-vd03d-2audf-mens-watch', 'Casio Mtp-vd03d-2audf Men\'s Watch', 'Casio Mtp-vd03d-2audf Men\'s Watch', 1300.00, 949.00, 'tgb', 'instock', 0, 12, '1759231420.jpg', '17592314200.jpg', 13, 14, '2025-09-30 11:23:40', '2025-09-30 11:23:40'),
(237, 'Casio Mtp-vd03d-3a1udf Men\'s Watch', 'casio-mtp-vd03d-3a1udf-mens-watch', 'Casio Mtp-vd03d-3a1udf Men\'s Watch', 'Casio Mtp-vd03d-3a1udf Men\'s Watch', 1300.00, 900.00, 'wsxda', 'instock', 0, 12, '1759231528.jpg', '17592315280.jpg', 13, 15, '2025-09-30 11:25:29', '2025-09-30 11:25:29'),
(238, 'Casio Mtp-vt01gl-2budf Men\'s Watch', 'casio-mtp-vt01gl-2budf-mens-watch', 'Casio Mtp-vt01gl-2budf Men\'s Watch', 'Casio Mtp-vt01gl-2budf Men\'s Watch', 1200.00, 800.00, 'wsesz', 'instock', 0, 12, '1759231604.jpg', '17592316040.jpg', 13, 15, '2025-09-30 11:26:44', '2025-09-30 11:27:09'),
(239, 'Casio Mtp-vt01l-3budf Men\'s Watch', 'casio-mtp-vt01l-3budf-mens-watch', 'Casio Mtp-vt01l-3budf Men\'s Watch', 'Casio Mtp-vt01l-3budf Men\'s Watch', 1000.00, 800.00, 'fvd', 'instock', 0, 12, '1759231701.jpg', '17592317010.jpg', 13, 15, '2025-09-30 11:28:21', '2025-09-30 11:28:21'),
(240, 'Casio Mtp-100l-1avdf Men\'s Watch', 'casio-mtp-100l-1avdf-mens-watch', 'Casio Mtp-100l-1avdf Men\'s Watch', 'Casio Mtp-100l-1avdf Men\'s Watch', 1500.00, 1199.00, 'qwsc', 'instock', 0, 12, '1759231777.jpg', '17592317770.jpg', 13, 15, '2025-09-30 11:29:37', '2025-09-30 11:29:37'),
(241, 'Casio Mtp-1302dd-5av Men\'s Watch', 'casio-mtp-1302dd-5av-mens-watch', 'Casio Mtp-1302dd-5av Men\'s Watch', 'Casio Mtp-1302dd-5av Men\'s Watch', 1300.00, 979.00, 'okmn', 'instock', 0, 12, '1759231854.jpg', '17592318540.jpg', 13, 15, '2025-09-30 11:30:54', '2025-09-30 11:30:54'),
(242, 'Casio Mtp-e700b-1evdf Men\'s Watch', 'casio-mtp-e700b-1evdf-mens-watch', 'Casio Mtp-e700b-1evdf Men\'s Watch', 'Casio Mtp-e700b-1evdf Men\'s Watch', 2000.00, 1400.00, '[;,d', 'instock', 0, 12, '1759231944.jpg', '17592319440.jpg', 13, 15, '2025-09-30 11:32:24', '2025-09-30 11:32:24'),
(243, 'Casio Mtp-e700d-1evdf Men\'s Watch', 'casio-mtp-e700d-1evdf-mens-watch', 'Casio Mtp-e700d-1evdf Men\'s Watch', 'Casio Mtp-e700d-1evdf Men\'s Watch', 1500.00, 1200.00, 'ijjb', 'instock', 0, 12, '1759232019.jpg', '17592320190.jpg', 13, 15, '2025-09-30 11:33:39', '2025-09-30 11:33:39'),
(244, 'Casio Mtp-vd03d-2a2v Men\'s Watch', 'casio-mtp-vd03d-2a2v-mens-watch', 'Casio Mtp-vd03d-2a2v Men\'s Watch', 'Casio Mtp-vd03d-2a2v Men\'s Watch', 1300.00, 900.00, 'ijmn', 'instock', 0, 12, '1759232087.jpg', '17592320870.jpg', 13, 15, '2025-09-30 11:34:47', '2025-09-30 11:34:47'),
(245, 'Casio Ltp-v300d-1a2vdf Men\'s Watch', 'casio-ltp-v300d-1a2vdf-mens-watch', 'Casio Ltp-v300d-1a2vdf Men\'s Watch', 'Casio Ltp-v300d-1a2vdf Men\'s Watch', 1500.00, 1100.00, 'ijg', 'instock', 0, 12, '1759232160.jpg', '17592321600.jpg', 13, 15, '2025-09-30 11:36:00', '2025-09-30 11:36:00'),
(246, 'Casio Mtp-b120b-8avdf Men\'s Watch', 'casio-mtp-b120b-8avdf-mens-watch', 'Casio Mtp-b120b-8avdf Men\'s Watch', 'Casio Mtp-b120b-8avdf Men\'s Watch', 2000.00, 1445.00, 'iuy', 'instock', 0, 12, '1759232230.jpg', '17592322300.jpg', 13, 15, '2025-09-30 11:37:10', '2025-09-30 11:37:10'),
(247, 'Casio Mtp-b125rl-5avdf Men\'s Watch', 'casio-mtp-b125rl-5avdf-mens-watch', 'Casio Mtp-b125rl-5avdf Men\'s Watch', 'Casio Mtp-b125rl-5avdf Men\'s Watch', 2100.00, 1345.00, 'jhgf', 'instock', 0, 12, '1759232302.jpg', '17592323020.jpg', 13, 15, '2025-09-30 11:38:22', '2025-09-30 11:38:22'),
(248, 'Casio Mtp-b310m-7avdf Men\'s Watch', 'casio-mtp-b310m-7avdf-mens-watch', 'Casio Mtp-b310m-7avdf Men\'s Watch', 'Casio Mtp-b310m-7avdf Men\'s Watch', 2100.00, 1545.00, 'Casio Mtp-b310m-7avdf Men\'s Watch', 'instock', 0, 12, '1759232389.jpg', '17592323890.jpg', 13, 15, '2025-09-30 11:39:50', '2025-09-30 11:39:50'),
(249, 'Casio Mtp-1314l-8avdf Men\'s Watch', 'casio-mtp-1314l-8avdf-mens-watch', 'Casio Mtp-1314l-8avdf Men\'s Watch', 'Casio Mtp-1314l-8avdf Men\'s Watch', 1460.00, 1160.00, 'Casio Mtp-1314l-8avdf Men\'s Watch', 'instock', 0, 12, '1759232695.jpg', '17592326950.jpg', 13, 15, '2025-09-30 11:44:55', '2025-09-30 11:44:55'),
(250, 'Casio Mtp-b125mg-3avdf Men\'s Watch', 'casio-mtp-b125mg-3avdf-mens-watch', 'Casio Mtp-b125mg-3avdf Men\'s Watch', 'Casio Mtp-b125mg-3avdf Men\'s Watch', 1845.00, 1445.00, 'Casio Mtp-b125mg-3avdf Men\'s Watch', 'instock', 0, 12, '1759233268.jpg', '17592332680.jpg', 13, 15, '2025-09-30 11:54:29', '2025-09-30 11:54:29'),
(251, 'Casio Mtp-b125mr-8avdf Men\'s Watch', 'casio-mtp-b125mr-8avdf-mens-watch', 'Casio Mtp-b125mr-8avdf Men\'s Watch', 'Casio Mtp-b125mr-8avdf Men\'s Watch', 2790.00, 2445.00, 'Casio Mtp-b125mr-8avdf Men\'s Watch', 'instock', 0, 12, '1759233366.jpg', '17592333670.jpg', 13, 15, '2025-09-30 11:56:07', '2025-09-30 11:56:07'),
(252, 'Casio Mtp-b120m-2avdf Men\'s Watch', 'casio-mtp-b120m-2avdf-mens-watch', 'Casio Mtp-b120m-2avdf Men\'s Watch', 'Casio Mtp-b120m-2avdf Men\'s Watch', 1790.00, 1445.00, 'Casio Mtp-b120m-2avdf Men\'s Watch', 'instock', 0, 12, '1759233450.jpg', '17592334500.jpg', 13, 15, '2025-09-30 11:57:30', '2025-09-30 11:57:30'),
(253, 'Casio Mtp-1375l-1avdf Men\'s Watch', 'casio-mtp-1375l-1avdf-mens-watch', 'Casio Mtp-1375l-1avdf Men\'s Watch', 'Casio Mtp-1375l-1avdf Men\'s Watch', 1900.00, 1300.00, 'Casio Mtp-1375l-1avdf Men\'s Watch', 'instock', 0, 12, '1759233532.jpg', '17592335320.jpg', 13, 15, '2025-09-30 11:58:52', '2025-09-30 11:58:52'),
(254, 'Casio Mtpb125m2avdf Men\'s Watch', 'casio-mtpb125m2avdf-mens-watch', 'Casio Mtpb125m2avdf Men\'s Watch', 'Casio Mtpb125m2avdf Men\'s Watch', 1790.00, 1250.00, 'Casio Mtpb125m2avdf Men\'s Watch', 'instock', 0, 12, '1759233603.jpg', '17592336030.jpg', 13, 15, '2025-09-30 12:00:03', '2025-09-30 12:00:03'),
(255, 'Casio Ca53wf3bdf Men\'s Watch', 'casio-ca53wf3bdf-mens-watch', 'Casio Ca53wf3bdf Men\'s Watch', 'Casio Ca53wf3bdf Men\'s Watch', 900.00, 750.00, 'Casio Ca53wf3bdf Men\'s Watch', 'instock', 0, 12, '1759233710.jpg', '17592337100.jpg', 13, 15, '2025-09-30 12:01:50', '2025-09-30 12:01:50'),
(256, 'Casio Ca53wf1bdf Men\'s Watch', 'casio-ca53wf1bdf-mens-watch', 'Casio Ca53wf1bdf Men\'s Watch', 'Casio Ca53wf1bdf Men\'s Watch', 900.00, 750.00, 'Casio Ca53wf1bdf Men\'s Watch', 'instock', 0, 12, '1759233783.jpg', '17592337840.jpg', 13, 15, '2025-09-30 12:03:04', '2025-09-30 12:03:04'),
(257, 'Casio A168wa1 Men\'s Watch', 'casio-a168wa1-mens-watch', 'Casio A168wa1 Men\'s Watch', 'Casio A168wa1 Men\'s Watch', 750.00, 550.00, 'Casio A168wa1 Men\'s Watch', 'instock', 0, 12, '1759233859.jpg', '17592338590.jpg', 13, 15, '2025-09-30 12:04:19', '2025-09-30 12:04:19'),
(258, 'Casio A159wgea5df Men\'s Watch', 'casio-a159wgea5df-mens-watch', 'Casio A159wgea5df Men\'s Watch', 'Casio A159wgea5df Men\'s Watch', 850.00, 750.00, 'Casio A159wgea5df Men\'s Watch', 'instock', 0, 12, '1759233951.jpg', '17592339510.jpg', 13, 15, '2025-09-30 12:05:52', '2025-09-30 12:05:52'),
(259, 'Casio A168weg1aef Men\'s Watch', 'casio-a168weg1aef-mens-watch', 'Casio A168weg1aef Men\'s Watch', 'Casio A168weg1aef Men\'s Watch', 1600.00, 1200.00, 'Casio A168weg1aef Men\'s Watch', 'instock', 0, 12, '1759234009.jpg', '17592340090.jpg', 13, 15, '2025-09-30 12:06:50', '2025-09-30 12:06:50'),
(260, 'Casio B640wc5adf Men\'s Watch', 'casio-b640wc5adf-mens-watch', 'Casio B640wc5adf Men\'s Watch', 'Casio B640wc5adf Men\'s Watch', 1050.00, 850.00, 'Casio B640wc5adf Men\'s Watch', 'instock', 0, 12, '1759234073.jpg', '17592340730.jpg', 13, 15, '2025-09-30 12:07:53', '2025-09-30 12:07:53'),
(261, 'Calvin Klein Minimal Men\'s Watch K3m2212n', 'calvin-klein-minimal-mens-watch-k3m2212n', 'Calvin Klein Minimal Men\'s Watch K3m2212n', 'Calvin Klein Minimal Men\'s Watch K3m2212n', 3060.00, 2650.00, 'Calvin Klein Minimal Men\'s Watch K3m2212n', 'instock', 0, 12, '1759234252.jpg', '17592342520.jpg', 13, 14, '2025-09-30 12:10:52', '2025-09-30 12:10:52'),
(262, 'Calvin Klein Minimal K3m2t126 watch', 'calvin-klein-minimal-k3m2t126-watch', 'Calvin Klein Minimal K3m2t126 watch', 'Calvin Klein Minimal K3m2t126 watch', 3120.00, 2550.00, 'Calvin Klein Minimal K3m2t126 watch', 'instock', 0, 12, '1759234352.jpg', '17592343520.jpg', 13, 14, '2025-09-30 12:12:32', '2025-09-30 12:12:32'),
(263, 'Calvin Klein City K2g2714n watch', 'calvin-klein-city-k2g2714n-watch', 'Calvin Klein City K2g2714n watch', 'Calvin Klein City K2g2714n watch', 4150.00, 3150.00, 'Calvin Klein City K2g2714n watch', 'instock', 0, 12, '1759234439.jpg', '17592344390.jpg', 13, 14, '2025-09-30 12:13:59', '2025-09-30 12:13:59'),
(264, 'Montre Calvin Klein K2g2g5c6', 'montre-calvin-klein-k2g2g5c6', 'Montre Calvin Klein K2g2g5c6', 'Montre Calvin Klein K2g2g5c6', 3100.00, 2900.00, 'Montre Calvin Klein K2g2g5c6', 'instock', 0, 12, '1759234536.jpg', '17592345360.jpg', 13, 14, '2025-09-30 12:15:36', '2025-09-30 12:15:36'),
(265, 'Calvin Klein City Date Watch', 'calvin-klein-city-date-watch', 'Calvin Klein City Date Watch', 'Calvin Klein City Date Watch', 3550.00, 3150.00, 'Calvin Klein City Date Watch', 'instock', 0, 12, '1759234626.jpg', '17592346260.jpg', 13, 14, '2025-09-30 12:17:06', '2025-09-30 12:17:06'),
(266, 'Calvin Klein City Watch', 'calvin-klein-city-watch', 'Calvin Klein City Watch', 'Calvin Klein City Watch', 4100.00, 3350.00, 'Calvin Klein City Watch', 'instock', 0, 12, '1759234704.jpg', '17592347040.jpg', 13, 14, '2025-09-30 12:18:24', '2025-09-30 12:18:24'),
(267, 'Calvin Klein Men\'s Watch 25200295', 'calvin-klein-mens-watch-25200295', 'Calvin Klein Men\'s Watch 25200295', 'Calvin Klein Men\'s Watch 25200295', 3120.00, 2599.00, 'Calvin Klein Men\'s Watch 25200295', 'instock', 0, 12, '1759237387.jpg', '17592373870.jpg', 13, 14, '2025-09-30 13:03:07', '2025-09-30 13:03:07'),
(268, 'Calvin Klein Men\'s Watch 25200296', 'calvin-klein-mens-watch-25200296', 'Calvin Klein Men\'s Watch 25200296', 'Calvin Klein Men\'s Watch 25200296', 2400.00, 2199.00, 'Calvin Klein Men\'s Watch 25200296', 'instock', 0, 12, '1759237710.jpg', '17592377100.jpg', 13, 14, '2025-09-30 13:08:30', '2025-09-30 13:12:52'),
(269, 'Calvin Klein Men\'s Watch 25200298', 'calvin-klein-mens-watch-25200298', 'Calvin Klein Men\'s Watch 25200298', 'Calvin Klein Men\'s Watch 25200298', 2400.00, 2199.00, 'Calvin Klein Men\'s Watch 25200298', 'instock', 0, 12, '1759237798.jpg', '17592377990.jpg', 13, 14, '2025-09-30 13:09:59', '2025-09-30 13:09:59'),
(270, 'Montre Homme Calvin Klein 25200300', 'montre-homme-calvin-klein-25200300', 'Montre Homme Calvin Klein 25200300', 'Montre Homme Calvin Klein 25200300', 2300.00, 2000.00, 'Montre Homme Calvin Klein 25200300', 'instock', 0, 12, '1759237881.jpg', '17592378810.jpg', 13, 14, '2025-09-30 13:11:21', '2025-09-30 13:11:21'),
(271, 'Calvin Klein Men\'s Watch K8m271c1', 'calvin-klein-mens-watch-k8m271c1', 'Calvin Klein Men\'s Watch K8m271c1', 'Calvin Klein Men\'s Watch K8m271c1', 2950.00, 2350.00, 'Calvin Klein Men\'s Watch K8m271c1', 'instock', 0, 12, '1759237960.jpg', '17592379610.jpg', 13, 14, '2025-09-30 13:12:41', '2025-09-30 13:12:41'),
(272, 'Calvin Klein Men\'s Watch 25200229', 'calvin-klein-mens-watch-25200229', 'Calvin Klein Men\'s Watch 25200229', 'Calvin Klein Men\'s Watch 25200229', 2930.00, 2390.00, 'Calvin Klein Men\'s Watch 25200229', 'instock', 0, 12, '1759238059.jpg', '17592380590.jpg', 13, 14, '2025-09-30 13:14:19', '2025-09-30 13:14:19'),
(273, 'Calvin Klein Men\'s Watch 25200258', 'calvin-klein-mens-watch-25200258', 'Calvin Klein Men\'s Watch 25200258', 'Calvin Klein Men\'s Watch 25200258', 2930.00, 2390.00, 'Calvin Klein Men\'s Watch 25200258', 'instock', 0, 12, '1759238145.jpg', '17592381460.jpg', 13, 14, '2025-09-30 13:15:46', '2025-09-30 13:15:46'),
(274, 'Calvin Klein Men\'s Watch 25200306', 'calvin-klein-mens-watch-25200306', 'Calvin Klein Men\'s Watch 25200306', 'Calvin Klein Men\'s Watch 25200306', 3030.00, 2700.00, 'Calvin Klein Men\'s Watch 25200306', 'instock', 0, 12, '1759238221.jpg', '17592382210.jpg', 13, 14, '2025-09-30 13:17:01', '2025-09-30 13:17:01'),
(275, 'Calvin Klein Men\'s Watch 25200261', 'calvin-klein-mens-watch-25200261', 'Calvin Klein Men\'s Watch 25200261', 'Calvin Klein Men\'s Watch 25200261', 2310.00, 1890.00, 'Calvin Klein Men\'s Watch 25200261', 'instock', 0, 12, '1759238304.jpg', '17592383040.jpg', 13, 14, '2025-09-30 13:18:24', '2025-09-30 13:18:24'),
(276, 'Calvin Klein Men\'s Watch 25200114', 'calvin-klein-mens-watch-25200114', 'Calvin Klein Men\'s Watch 25200114', 'Calvin Klein Men\'s Watch 25200114', 2630.00, 2150.00, 'Calvin Klein Men\'s Watch 25200114', 'instock', 0, 12, '1759238385.jpg', '17592383850.jpg', 13, 14, '2025-09-30 13:19:45', '2025-09-30 13:19:45'),
(277, 'Calvin Klein 25200030 Men\'s Watch', 'calvin-klein-25200030-mens-watch', 'Calvin Klein 25200030 Men\'s Watch', 'Calvin Klein 25200030 Men\'s Watch', 2359.00, 2050.00, 'Calvin Klein 25200030 Men\'s Watch', 'instock', 0, 12, '1759238470.jpg', '17592384710.jpg', 13, 14, '2025-09-30 13:21:11', '2025-09-30 13:21:11'),
(278, 'Calvin Klein Men\'s Watch 25200028', 'calvin-klein-mens-watch-25200028', 'Calvin Klein Men\'s Watch 25200028', 'Calvin Klein Men\'s Watch 25200028', 2359.00, 2050.00, 'Calvin Klein Men\'s Watch 25200028', 'instock', 0, 12, '1759238561.jpg', '17592385610.jpg', 13, 14, '2025-09-30 13:22:41', '2025-09-30 13:22:41'),
(279, 'Calvin Klein Men\'s Watch 25200111', 'calvin-klein-mens-watch-25200111', 'Calvin Klein Men\'s Watch 25200111', 'Calvin Klein Men\'s Watch 25200111', 2450.00, 2150.00, 'Calvin Klein Men\'s Watch 25200111', 'instock', 0, 12, '1759238699.jpg', '17592386990.jpg', 13, 14, '2025-09-30 13:24:59', '2025-09-30 13:24:59'),
(280, 'Calvin Klein Men\'s Watch 25200064', 'calvin-klein-mens-watch-25200064', 'Calvin Klein Men\'s Watch 25200064', 'Calvin Klein Men\'s Watch 25200064', 3100.00, 2550.00, 'Calvin Klein Men\'s Watch 25200064', 'instock', 0, 12, '1759238771.jpg', '17592387710.jpg', 13, 14, '2025-09-30 13:26:12', '2025-09-30 13:26:12'),
(281, 'Calvin Klein Men\'s Watch 25200051', 'calvin-klein-mens-watch-25200051', 'Calvin Klein Men\'s Watch 25200051', 'Calvin Klein Men\'s Watch 25200051', 2100.00, 1650.00, 'Calvin Klein Men\'s Watch 25200051', 'instock', 0, 12, '1759238846.jpg', '17592388460.jpg', 13, 14, '2025-09-30 13:27:26', '2025-09-30 13:27:26'),
(282, 'Calvin Klein Men\'s Watch 25200031', 'calvin-klein-mens-watch-25200031', 'Calvin Klein Men\'s Watch 25200031', 'Calvin Klein Men\'s Watch 25200031', 2100.00, 1750.00, 'Calvin Klein Men\'s Watch 25200031', 'instock', 0, 12, '1759238907.jpg', '17592389070.jpg', 13, 14, '2025-09-30 13:28:27', '2025-09-30 13:28:27'),
(283, 'Calvin Klein Men\'s Watch 25200062', 'calvin-klein-mens-watch-25200062', 'Calvin Klein Men\'s Watch 25200062', 'Calvin Klein Men\'s Watch 25200062', 3100.00, 2550.00, 'Calvin Klein Men\'s Watch 25200062', 'instock', 0, 12, '1759238975.jpg', '17592389760.jpg', 13, 14, '2025-09-30 13:29:36', '2025-09-30 13:29:36'),
(284, 'Calvin Klein Men\'s Watch 25200115', 'calvin-klein-mens-watch-25200115', 'Calvin Klein Men\'s Watch 25200115', 'Calvin Klein Men\'s Watch 25200115', 2430.00, 2250.00, 'Calvin Klein Men\'s Watch 25200115', 'instock', 0, 12, '1759239061.jpg', '17592390610.jpg', 13, 14, '2025-09-30 13:31:01', '2025-09-30 13:31:01'),
(285, 'Calvin Klein Men\'s Watch 25200057', 'calvin-klein-mens-watch-25200057', 'Calvin Klein Men\'s Watch 25200057', 'Calvin Klein Men\'s Watch 25200057', 2540.00, 2150.00, 'Calvin Klein Men\'s Watch 25200057', 'instock', 0, 12, '1759239158.jpg', '17592391580.jpg', 13, 14, '2025-09-30 13:32:38', '2025-09-30 13:32:38'),
(286, 'Calvin Klein Men\'s Watch K2g2g146', 'calvin-klein-mens-watch-k2g2g146', 'Calvin Klein Men\'s Watch K2g2g146', 'Calvin Klein Men\'s Watch K2g2g146', 3530.00, 3000.00, 'Calvin Klein Men\'s Watch K2g2g146', 'instock', 0, 12, '1759239286.jpeg', '17592392860.jpg', 13, 14, '2025-09-30 13:34:46', '2025-09-30 13:34:46'),
(287, 'Calvin Klein Men\'s Watch K7627126', 'calvin-klein-mens-watch-k7627126', 'Calvin Klein Men\'s Watch K7627126', 'Calvin Klein Men\'s Watch K7627126', 3999.00, 3650.00, 'Calvin Klein Men\'s Watch K7627126', 'instock', 0, 12, '1759239393.jpg', '17592393930.jpg', 13, 14, '2025-09-30 13:36:33', '2025-09-30 13:36:33'),
(288, 'Daniel Klein Men\'s Watch Dk120231', 'daniel-klein-mens-watch-dk120231', 'Daniel Klein Men\'s Watch Dk120231', 'Daniel Klein Men\'s Watch Dk120231', 1500.00, 1200.00, 'Daniel Klein Men\'s Watch Dk120231', 'instock', 0, 12, '1759239542.jpg', '17592395420.jpg', 13, 17, '2025-09-30 13:39:02', '2025-09-30 13:39:02'),
(289, 'Daniel Klein Men\'s Watch Dk119692', 'daniel-klein-mens-watch-dk119692', 'Daniel Klein Men\'s Watch Dk119692', 'Daniel Klein Men\'s Watch Dk119692', 1400.00, 1200.00, 'Daniel Klein Men\'s Watch Dk119692', 'instock', 0, 12, '1759239602.jpg', '17592396030.jpg', 13, 17, '2025-09-30 13:40:03', '2025-09-30 13:40:03'),
(290, 'Daniel Klein Men\'s Watch Dk117123', 'daniel-klein-mens-watch-dk117123', 'Daniel Klein Men\'s Watch Dk117123', 'Daniel Klein Men\'s Watch Dk117123', 1340.00, 1100.00, 'Daniel Klein Men\'s Watch Dk117123', 'instock', 0, 12, '1759239673.jpg', '17592396730.jpg', 13, 17, '2025-09-30 13:41:14', '2025-09-30 13:41:14'),
(291, 'Daniel Klein Men\'s Watch Dk11833-4', 'daniel-klein-mens-watch-dk11833-4', 'Daniel Klein Men\'s Watch Dk11833-4', 'Daniel Klein Men\'s Watch Dk11833-4', 1490.00, 1190.00, 'Daniel Klein Men\'s Watch Dk11833-4', 'instock', 0, 12, '1759239756.jpg', '17592397560.jpg', 13, 17, '2025-09-30 13:42:36', '2025-09-30 13:42:36'),
(292, 'Daniel Klein Men\'s Watch Dk.1.13131.3', 'daniel-klein-mens-watch-dk1131313', 'Daniel Klein Men\'s Watch Dk.1.13131.3', 'Daniel Klein Men\'s Watch Dk.1.13131.3', 1890.00, 1590.00, 'Daniel Klein Men\'s Watch Dk.1.13131.3', 'instock', 0, 12, '1759239850.jpg', '17592398500.jpg', 13, 17, '2025-09-30 13:44:10', '2025-09-30 13:44:10'),
(293, 'Daniel Klein Men\'s Watch Dk.1.13321.4', 'daniel-klein-mens-watch-dk1133214', 'Daniel Klein Men\'s Watch Dk.1.13321.4', 'Daniel Klein Men\'s Watch Dk.1.13321.4', 1990.00, 1700.00, 'Daniel Klein Men\'s Watch Dk.1.13321.4', 'instock', 0, 12, '1759239917.jpg', '17592399170.jpg', 13, 17, '2025-09-30 13:45:17', '2025-09-30 13:45:17'),
(294, 'Daniel Klein Men\'s Watch Dk.1.13269.2', 'daniel-klein-mens-watch-dk1132692', 'Daniel Klein Men\'s Watch Dk.1.13269.2', 'Daniel Klein Men\'s Watch Dk.1.13269.2', 1540.00, 1300.00, 'Daniel Klein Men\'s Watch Dk.1.13269.2', 'instock', 0, 12, '1759239998.jpg', '17592399990.jpg', 13, 17, '2025-09-30 13:46:39', '2025-09-30 13:46:39'),
(295, 'Daniel Klein Men\'s Watch Dk.1.13320.4', 'daniel-klein-mens-watch-dk1133204', 'Daniel Klein Men\'s Watch Dk.1.13320.4', 'Daniel Klein Men\'s Watch Dk.1.13320.4', 1990.00, 1490.00, 'Daniel Klein Men\'s Watch Dk.1.13320.4', 'instock', 0, 22, '1759240123.jpg', '17592401230.jpg', 13, 17, '2025-09-30 13:48:43', '2025-09-30 13:48:43'),
(296, 'Daniel Klein Men\'s Watch Dk.1.13320.3', 'daniel-klein-mens-watch-dk1133203', 'Daniel Klein Men\'s Watch Dk.1.13320.3', 'Daniel Klein Men\'s Watch Dk.1.13320.3', 1830.00, 1450.00, 'Daniel Klein Men\'s Watch Dk.1.13320.3', 'instock', 0, 12, '1759240198.jpg', '17592401980.jpg', 13, 17, '2025-09-30 13:49:58', '2025-09-30 13:49:58'),
(297, 'Daniel Klein Men\'s Watch Dk.1.13320.2', 'daniel-klein-mens-watch-dk1133202', 'Daniel Klein Men\'s Watch Dk.1.13320.2', 'Daniel Klein Men\'s Watch Dk.1.13320.2', 1890.00, 1450.00, 'Daniel Klein Men\'s Watch Dk.1.13320.2', 'instock', 0, 12, '1759240267.jpg', '17592402670.jpg', 13, 17, '2025-09-30 13:51:07', '2025-09-30 13:51:07'),
(298, 'Daniel Klein Dk120112 Men\'s Watch', 'daniel-klein-dk120112-mens-watch', 'Daniel Klein Dk120112 Men\'s Watch', 'Daniel Klein Dk120112 Men\'s Watch', 850.00, 700.00, 'Daniel Klein Dk120112 Men\'s Watch', 'instock', 0, 12, '1759240355.jpeg', '17592403550.jpeg', 13, 17, '2025-09-30 13:52:35', '2025-09-30 13:52:35'),
(299, 'Daniel Klein Men\'s Watch Dk120116', 'daniel-klein-mens-watch-dk120116', 'Daniel Klein Men\'s Watch Dk120116', 'Daniel Klein Men\'s Watch Dk120116', 980.00, 790.00, 'Daniel Klein Men\'s Watch Dk120116', 'instock', 0, 12, '1759240431.jpg', '17592404310.jpg', 13, 17, '2025-09-30 13:53:51', '2025-09-30 13:53:51'),
(300, 'Daniel Klein Men\'s Watch Dk118334', 'daniel-klein-mens-watch-dk118334', 'Daniel Klein Men\'s Watch Dk118334', 'Daniel Klein Men\'s Watch Dk118334', 870.00, 700.00, 'Daniel Klein Men\'s Watch Dk118334', 'instock', 0, 12, '1759240497.jpg', '17592404970.jpg', 13, 17, '2025-09-30 13:54:57', '2025-09-30 13:54:57'),
(301, 'Daniel Klein Men\'s Watch Dk121043', 'daniel-klein-mens-watch-dk121043', 'Daniel Klein Men\'s Watch Dk121043', 'Daniel Klein Men\'s Watch Dk121043', 890.00, 750.00, 'Daniel Klein Men\'s Watch Dk121043', 'instock', 0, 12, '1759240577.jpg', '17592405770.jpg', 13, 17, '2025-09-30 13:56:17', '2025-09-30 13:56:17'),
(302, 'Daniel Klein Men\'s Watch Dk120165', 'daniel-klein-mens-watch-dk120165', 'Daniel Klein Men\'s Watch Dk120165', 'Daniel Klein Men\'s Watch Dk120165', 980.00, 790.00, 'Daniel Klein Men\'s Watch Dk120165', 'instock', 0, 12, '1759240655.jpg', '17592406550.jpg', 13, 17, '2025-09-30 13:57:35', '2025-09-30 13:57:35'),
(303, 'Daniel Klein Men\'s Watch Dk117353', 'daniel-klein-mens-watch-dk117353', 'Daniel Klein Men\'s Watch Dk117353', 'Daniel Klein Men\'s Watch Dk117353', 1030.00, 850.00, 'Daniel Klein Men\'s Watch Dk117353', 'instock', 0, 12, '1759240737.jpg', '17592407370.jpg', 13, 17, '2025-09-30 13:58:57', '2025-09-30 13:58:57'),
(304, 'Daniel Klein Men\'s Watch Dk121041', 'daniel-klein-mens-watch-dk121041', 'Daniel Klein Men\'s Watch Dk121041', 'Daniel Klein Men\'s Watch Dk121041', 980.00, 750.00, 'Daniel Klein Men\'s Watch Dk121041', 'instock', 0, 12, '1759241555.jpg', '17592415550.jpg', 13, 17, '2025-09-30 14:12:35', '2025-09-30 14:12:35'),
(305, 'Daniel Klein Men\'s Watch Dk121062', 'daniel-klein-mens-watch-dk121062', 'Daniel Klein Men\'s Watch Dk121062', 'Daniel Klein Men\'s Watch Dk121062', 1360.00, 1150.00, 'Daniel Klein Men\'s Watch Dk121062', 'instock', 0, 12, '1759241634.jpg', '17592416340.jpg', 13, 17, '2025-09-30 14:13:54', '2025-09-30 14:13:54'),
(306, 'Daniel Klein Men\'s Watch Dk121142', 'daniel-klein-mens-watch-dk121142', 'Daniel Klein Men\'s Watch Dk121142', 'Daniel Klein Men\'s Watch Dk121142', 1400.00, 1200.00, 'Daniel Klein Men\'s Watch Dk121142', 'instock', 0, 12, '1759241694.jpg', '17592416940.jpg', 13, 17, '2025-09-30 14:14:54', '2025-09-30 14:14:54'),
(307, 'Daniel Klein Men\'s Watch Dk118864', 'daniel-klein-mens-watch-dk118864', 'Daniel Klein Men\'s Watch Dk118864', 'Daniel Klein Men\'s Watch Dk118864', 1030.00, 800.00, 'Daniel Klein Men\'s Watch Dk118864', 'instock', 0, 12, '1759241752.jpg', '17592417520.jpg', 13, 17, '2025-09-30 14:15:52', '2025-09-30 14:15:52'),
(308, 'Daniel Klein Men\'s Watch Dk120353', 'daniel-klein-mens-watch-dk120353', 'Daniel Klein Men\'s Watch Dk120353', 'Daniel Klein Men\'s Watch Dk120353', 1680.00, 1300.00, 'Daniel Klein Men\'s Watch Dk120353', 'instock', 0, 12, '1759241828.jpg', '17592418280.jpeg', 13, 17, '2025-09-30 14:17:08', '2025-09-30 14:17:08'),
(309, 'Daniel Klein Men\'s Watch Dk121604', 'daniel-klein-mens-watch-dk121604', 'Daniel Klein Men\'s Watch Dk121604', 'Daniel Klein Men\'s Watch Dk121604', 1780.00, 1300.00, 'Daniel Klein Men\'s Watch Dk121604', 'instock', 0, 12, '1759241893.jpg', '17592418930.jpg', 13, 17, '2025-09-30 14:18:14', '2025-09-30 14:18:14'),
(310, 'Daniel Klein Men\'s Watch Dk121453', 'daniel-klein-mens-watch-dk121453', 'Daniel Klein Men\'s Watch Dk121453', 'Daniel Klein Men\'s Watch Dk121453', 1700.00, 1300.00, 'Daniel Klein Men\'s Watch Dk121453', 'instock', 0, 12, '1759241977.jpg', '17592419770.jpg', 13, 17, '2025-09-30 14:19:38', '2025-09-30 14:19:38'),
(311, 'Daniel Klein Men\'s Watch Dk121352', 'daniel-klein-mens-watch-dk121352', 'Daniel Klein Men\'s Watch Dk121352', 'Daniel Klein Men\'s Watch Dk121352', 1560.00, 1200.00, 'Daniel Klein Men\'s Watch Dk121352', 'instock', 0, 12, '1759242035.jpg', '17592420350.jpg', 13, 17, '2025-09-30 14:20:35', '2025-09-30 14:20:35'),
(312, 'Daniel Klein Men\'s Watch Dk1128615', 'daniel-klein-mens-watch-dk1128615', 'Daniel Klein Men\'s Watch Dk1128615', 'Daniel Klein Men\'s Watch Dk1128615', 1900.00, 1500.00, 'Daniel Klein Men\'s Watch Dk1128615', 'instock', 0, 12, '1759242105.jpg', '17592421050.jpg', 13, 17, '2025-09-30 14:21:45', '2025-09-30 14:21:45'),
(313, 'Daniel Klein Men\'s Watch Dk121214', 'daniel-klein-mens-watch-dk121214', 'Daniel Klein Men\'s Watch Dk121214', 'Daniel Klein Men\'s Watch Dk121214', 1090.00, 850.00, 'Daniel Klein Men\'s Watch Dk121214', 'instock', 0, 12, '1759242180.jpg', '17592421800.jpg', 13, 17, '2025-09-30 14:23:00', '2025-09-30 14:23:00'),
(314, 'Daniel Klein Men\'s Watch Dk121565', 'daniel-klein-mens-watch-dk121565', 'Daniel Klein Men\'s Watch Dk121565', 'Daniel Klein Men\'s Watch Dk121565', 1550.00, 1250.00, 'Daniel Klein Men\'s Watch Dk121565', 'instock', 0, 12, '1759242256.jpg', '17592422560.jpg', 13, 17, '2025-09-30 14:24:16', '2025-09-30 14:24:16'),
(315, 'Daniel Klein Men\'s Watch Dk117783', 'daniel-klein-mens-watch-dk117783', 'Daniel Klein Men\'s Watch Dk117783', 'Daniel Klein Men\'s Watch Dk117783', 1550.00, 1250.00, 'Daniel Klein Men\'s Watch Dk117783', 'instock', 0, 12, '1759242325.jpg', '17592423250.jpg', 13, 17, '2025-09-30 14:25:25', '2025-09-30 14:25:25'),
(316, 'Maserati Ricordo Men\'s Watch R8871625004', 'maserati-ricordo-mens-watch-r8871625004', 'Maserati Ricordo Men\'s Watch R8871625004', 'Maserati Ricordo Men\'s Watch R8871625004', 4100.00, 3500.00, 'Maserati Ricordo Men\'s Watch R8871625004', 'instock', 1, 12, '1759242509.jpg', '17592425090.jpg', 13, 26, '2025-09-30 14:28:29', '2025-09-30 14:28:29'),
(317, 'Maserati Men\'s Watch R8853118004', 'maserati-mens-watch-r8853118004', 'Maserati Men\'s Watch R8853118004', 'Maserati Men\'s Watch R8853118004', 3300.00, 2990.00, 'Maserati Men\'s Watch R8853118004', 'instock', 0, 12, '1759242579.jpg', '17592425790.jpg', 13, 26, '2025-09-30 14:29:39', '2025-09-30 14:29:39'),
(318, 'Maserati Men\'s Watch R8851108002', 'maserati-mens-watch-r8851108002', 'Maserati Men\'s Watch R8851108002', 'Maserati Men\'s Watch R8851108002', 3980.00, 3350.00, 'Maserati Men\'s Watch R8851108002', 'instock', 0, 12, '1759242663.jpg', '17592426630.jpg', 13, 26, '2025-09-30 14:31:03', '2025-09-30 14:31:03'),
(319, 'Maserati Men\'s Watch R8871638002', 'maserati-mens-watch-r8871638002', 'Maserati Men\'s Watch R8871638002', 'Maserati Men\'s Watch R8871638002', 2980.00, 2650.00, 'Maserati Men\'s Watch R8871638002', 'instock', 0, 12, '1759242736.jpg', '17592427360.jpg', 13, 26, '2025-09-30 14:32:16', '2025-09-30 14:32:16'),
(320, 'Maserati Men\'s Watch R8851138003', 'maserati-mens-watch-r8851138003', 'Maserati Men\'s Watch R8851138003', 'Maserati Men\'s Watch R8851138003', 3890.00, 3250.00, 'Maserati Men\'s Watch R8851138003', 'instock', 0, 12, '1759242805.jpg', '17592428060.jpg', 13, 26, '2025-09-30 14:33:26', '2025-09-30 14:33:26'),
(321, 'Maserati Men\'s Watch R8853108010', 'maserati-mens-watch-r8853108010', 'Maserati Men\'s Watch R8853108010', 'Maserati Men\'s Watch R8853108010', 3870.00, 3250.00, 'Maserati Men\'s Watch R8853108010', 'instock', 0, 12, '1759242869.jpg', '17592428690.jpg', 13, 26, '2025-09-30 14:34:29', '2025-09-30 14:34:29'),
(322, 'Maserati Men\'s Watch R8871640001', 'maserati-mens-watch-r8871640001', 'Maserati Men\'s Watch R8871640001', 'Maserati Men\'s Watch R8871640001', 3400.00, 2990.00, 'Maserati Men\'s Watch R8871640001', 'instock', 0, 12, '1759242931.jpg', '17592429310.jpg', 13, 26, '2025-09-30 14:35:31', '2025-09-30 14:35:31'),
(323, 'Maserati Men\'s Watch R8873621016', 'maserati-mens-watch-r8873621016', 'Maserati Men\'s Watch R8873621016', 'Maserati Men\'s Watch R8873621016', 2980.00, 2450.00, 'Maserati Men\'s Watch R8873621016', 'instock', 0, 12, '1759243003.jpg', '17592430030.jpg', 13, 26, '2025-09-30 14:36:43', '2025-09-30 14:36:43'),
(324, 'Maserati Men\'s Watch R8873621002', 'maserati-mens-watch-r8873621002', 'Maserati Men\'s Watch R8873621002', 'Maserati Men\'s Watch R8873621002', 2800.00, 2300.00, 'Maserati Men\'s Watch R8873621002', 'instock', 0, 12, '1759243179.jpg', '17592431790.jpg', 13, 26, '2025-09-30 14:39:39', '2025-09-30 14:39:39'),
(325, 'Maserati Men\'s Watch R8851108032', 'maserati-mens-watch-r8851108032', 'Maserati Men\'s Watch R8851108032', 'Maserati Men\'s Watch R8851108032', 3900.00, 3290.00, 'Maserati Men\'s Watch R8851108032', 'instock', 0, 12, '1759243251.jpg', '17592432510.jpg', 13, 26, '2025-09-30 14:40:51', '2025-09-30 14:40:51'),
(326, 'Maserati Men\'s Watch R8851108011', 'maserati-mens-watch-r8851108011', 'Maserati Men\'s Watch R8851108011', 'Maserati Men\'s Watch R8851108011', 3560.00, 3290.00, 'Maserati Men\'s Watch R8851108011', 'instock', 0, 12, '1759243332.jpg', '17592433320.jpg', 13, 26, '2025-09-30 14:42:12', '2025-09-30 14:42:12'),
(327, 'Maserati Men\'s Watch R8851108035', 'maserati-mens-watch-r8851108035', 'Maserati Men\'s Watch R8851108035', 'Maserati Men\'s Watch R8851108035', 3650.00, 3250.00, 'Maserati Men\'s Watch R8851108035', 'instock', 0, 12, '1759243408.jpg', '17592434080.jpg', 13, 26, '2025-09-30 14:43:28', '2025-09-30 14:43:28'),
(328, 'Maserati Men\'s Watch R8873649001', 'maserati-mens-watch-r8873649001', 'Maserati Men\'s Watch R8873649001', 'Maserati Men\'s Watch R8873649001', 4550.00, 4150.00, 'Maserati Men\'s Watch R8873649001', 'instock', 0, 12, '1759243486.jpg', '17592434860.jpg', 13, 26, '2025-09-30 14:44:46', '2025-09-30 14:44:46'),
(329, 'Maserati Men\'s Watch R8873645004', 'maserati-mens-watch-r8873645004', 'Maserati Men\'s Watch R8873645004', 'Maserati Men\'s Watch R8873645004', 3120.00, 2950.00, 'Maserati Men\'s Watch R8873645004', 'instock', 0, 12, '1759243800.jpg', '17592438000.jpg', 13, 26, '2025-09-30 14:50:00', '2025-09-30 14:50:00'),
(330, 'Maserati Men\'s Watch R8853142006', 'maserati-mens-watch-r8853142006', 'Maserati Men\'s Watch R8853142006', 'Maserati Men\'s Watch R8853142006', 2990.00, 2750.00, 'Maserati Men\'s Watch R8853142006', 'instock', 0, 12, '1759243961.jpg', '17592439610.jpeg', 13, 26, '2025-09-30 14:52:41', '2025-09-30 14:52:41'),
(331, 'Maserati Men\'s Watch R8853100027', 'maserati-mens-watch-r8853100027', 'Maserati Men\'s Watch R8853100027', 'Maserati Men\'s Watch R8853100027', 2890.00, 2350.00, 'Maserati Men\'s Watch R8853100027', 'instock', 0, 12, '1759244033.jpg', '17592440330.jpg', 13, 26, '2025-09-30 14:53:53', '2025-09-30 14:53:53'),
(332, 'Maserati Men\'s Watch R8871646001', 'maserati-mens-watch-r8871646001', 'Maserati Men\'s Watch R8871646001', 'Maserati Men\'s Watch R8871646001', 3990.00, 3390.00, 'Maserati Men\'s Watch R8871646001', 'instock', 0, 12, '1759244414.jpg', '17592444140.jpg', 14, 26, '2025-09-30 15:00:14', '2025-09-30 15:00:14'),
(333, 'Maserati Men\'s Watch R8871621015', 'maserati-mens-watch-r8871621015', 'Maserati Men\'s Watch R8871621015', 'Maserati Men\'s Watch R8871621015', 3010.00, 2550.00, 'Maserati Men\'s Watch R8871621015', 'instock', 0, 12, '1759244491.jpg', '17592444910.jpg', 13, 26, '2025-09-30 15:01:31', '2025-09-30 15:01:31'),
(334, 'Maserati Men\'s Watch R8871642001', 'maserati-mens-watch-r8871642001', 'Maserati Men\'s Watch R8871642001', 'Maserati Men\'s Watch R8871642001', 3890.00, 3350.00, 'Maserati Men\'s Watch R8871642001', 'instock', 0, 12, '1759244566.jpg', '17592445660.jpg', 13, 26, '2025-09-30 15:02:47', '2025-09-30 15:02:47'),
(335, 'Maserati Men\'s Watch R8873642002', 'maserati-mens-watch-r8873642002', 'Maserati Men\'s Watch R8873642002', 'Maserati Men\'s Watch R8873642002', 4100.00, 3850.00, 'Maserati Men\'s Watch R8873642002', 'instock', 0, 13, '1759244662.jpg', '17592446620.jpg', 13, 26, '2025-09-30 15:04:22', '2025-09-30 15:04:22'),
(336, 'Maserati Men\'s Watch R8873646005', 'maserati-mens-watch-r8873646005', 'Maserati Men\'s Watch R8873646005', 'Maserati Men\'s Watch R8873646005', 4100.00, 3850.00, 'Maserati Men\'s Watch R8873646005', 'instock', 0, 12, '1759244818.jpg', '17592448180.jpg', 13, 26, '2025-09-30 15:06:59', '2025-09-30 15:06:59'),
(337, 'Maserati Men\'s Watch R8853140001', 'maserati-mens-watch-r8853140001', 'Maserati Men\'s Watch R8853140001', 'Maserati Men\'s Watch R8853140001', 2800.00, 2400.00, 'Maserati Men\'s Watch R8853140001', 'instock', 0, 12, '1759244859.jpg', '17592448590.jpg', 13, 26, '2025-09-30 15:07:39', '2025-09-30 15:07:39'),
(338, 'Maserati Men\'s Watch R8853100021', 'maserati-mens-watch-r8853100021', 'Maserati Men\'s Watch R8853100021', 'Maserati Men\'s Watch R8853100021', 3200.00, 2900.00, 'Maserati Men\'s Watch R8853100021', 'instock', 0, 12, '1759244933.jpg', '17592449340.jpg', 13, 26, '2025-09-30 15:08:54', '2025-09-30 15:08:54'),
(339, 'Maserati Men\'s Watch R8853100020', 'maserati-mens-watch-r8853100020', 'Maserati Men\'s Watch R8853100020', 'Maserati Men\'s Watch R8853100020', 3100.00, 2750.00, 'Maserati Men\'s Watch R8853100020', 'instock', 0, 12, '1759244994.jpg', '17592449940.jpg', 13, 26, '2025-09-30 15:09:54', '2025-09-30 15:09:54'),
(340, 'Maserati Men\'s Watch R8853100031', 'maserati-mens-watch-r8853100031', 'Maserati Men\'s Watch R8853100031', 'Maserati Men\'s Watch R8853100031', 4300.00, 4000.00, 'Maserati Men\'s Watch R8853100031', 'instock', 0, 12, '1759245064.jpg', '17592450640.jpg', 13, 26, '2025-09-30 15:11:04', '2025-09-30 15:11:04'),
(341, 'Festina Men\'s Watch F205422', 'festina-mens-watch-f205422', 'Festina Men\'s Watch F205422', 'Festina Men\'s Watch F205422', 1875.00, 1575.00, 'Festina Men\'s Watch F205422', 'instock', 0, 12, '1759245518.jpg', '17592455180.jpg', 13, 20, '2025-09-30 15:18:38', '2025-09-30 15:18:38'),
(342, 'Festina Men\'s Watch F205523', 'festina-mens-watch-f205523', 'Festina Men\'s Watch F205523', 'Festina Men\'s Watch F205523', 1475.00, 1175.00, 'Festina Men\'s Watch F205523', 'instock', 0, 13, '1759245586.jpg', '17592455860.png', 13, 20, '2025-09-30 15:19:46', '2025-09-30 15:19:46'),
(343, 'Festina Men\'s Watch F205604', 'festina-mens-watch-f205604', 'Festina Men\'s Watch F205604', 'Festina Men\'s Watch F205604', 3150.00, 2150.00, 'Festina Men\'s Watch F205604', 'instock', 0, 12, '1759245670.jpg', '17592456700.png', 13, 20, '2025-09-30 15:21:10', '2025-09-30 15:21:10'),
(344, 'Festina Men\'s Watch F206344', 'festina-mens-watch-f206344', 'Festina Men\'s Watch F206344', 'Festina Men\'s Watch F206344', 3100.00, 2950.00, 'Festina Men\'s Watch F206344', 'instock', 0, 12, '1759245735.jpg', '17592457350.jpg', 13, 20, '2025-09-30 15:22:15', '2025-09-30 15:22:15'),
(345, 'Festina Men\'s Watch F206343', 'festina-mens-watch-f206343', 'Festina Men\'s Watch F206343', 'Festina Men\'s Watch F206343', 3300.00, 2950.00, 'Festina Men\'s Watch F206343', 'instock', 0, 12, '1759245806.jpg', '17592458060.jpg', 13, 20, '2025-09-30 15:23:26', '2025-09-30 15:23:26'),
(346, 'Festina Men\'s Watch F205606', 'festina-mens-watch-f205606', 'Festina Men\'s Watch F205606', 'Festina Men\'s Watch F205606', 2540.00, 2150.00, 'Festina Men\'s Watch F205606', 'instock', 0, 12, '1759246054.jpg', '17592460540.jpg', 13, 20, '2025-09-30 15:27:34', '2025-09-30 15:27:34'),
(347, 'Festina Men\'s Watch F205761', 'festina-mens-watch-f205761', 'Festina Men\'s Watch F205761', 'Festina Men\'s Watch F205761', 3300.00, 2950.00, 'Festina Men\'s Watch F205761', 'instock', 0, 12, '1759246122.jpg', '17592461220.jpg', 13, 20, '2025-09-30 15:28:42', '2025-09-30 15:28:42'),
(348, 'Festina Men\'s Watch F205425', 'festina-mens-watch-f205425', 'Festina Men\'s Watch F205425', 'Festina Men\'s Watch F205425', 1900.00, 1575.00, 'Festina Men\'s Watch F205425', 'instock', 0, 12, '1759246184.jpg', '17592461840.jpg', 13, 20, '2025-09-30 15:29:44', '2025-09-30 15:29:44'),
(349, 'Festina Men\'s Watch F206352', 'festina-mens-watch-f206352', 'Festina Men\'s Watch F206352', 'Festina Men\'s Watch F206352', 2530.00, 2150.00, 'Festina Men\'s Watch F206352', 'instock', 0, 12, '1759246246.jpg', '17592462460.jpg', 13, 20, '2025-09-30 15:30:46', '2025-09-30 15:30:46'),
(350, 'Festina Men\'s Watch F206361', 'festina-mens-watch-f206361', 'Festina Men\'s Watch F206361', 'Festina Men\'s Watch F206361', 2340.00, 1975.00, 'Festina Men\'s Watch F206361', 'instock', 0, 12, '1759246340.jpg', '17592463400.jpg', 13, 20, '2025-09-30 15:32:20', '2025-09-30 15:32:20'),
(351, 'Festina Men\'s Watch F206376', 'festina-mens-watch-f206376', 'Festina Men\'s Watch F206376', 'Festina Men\'s Watch F206376', 3030.00, 2475.00, 'Festina Men\'s Watch F206376', 'instock', 0, 12, '1759246412.png', '17592464120.png', 13, 20, '2025-09-30 15:33:32', '2025-09-30 15:33:32'),
(352, 'Festina Men\'s Watch F205781', 'festina-mens-watch-f205781', 'Festina Men\'s Watch F205781', 'Festina Men\'s Watch F205781', 3300.00, 2950.00, 'Festina Men\'s Watch F205781', 'instock', 0, 12, '1759246497.jpg', '17592464970.png', 13, 20, '2025-09-30 15:34:57', '2025-09-30 15:34:57'),
(353, 'Festina Men\'s Watch F163764', 'festina-mens-watch-f163764', 'Festina Men\'s Watch F163764', 'Festina Men\'s Watch F163764', 1390.00, 1200.00, 'Festina Men\'s Watch F163764', 'instock', 0, 12, '1759246576.jpg', '17592465760.jpg', 13, 20, '2025-09-30 15:36:16', '2025-09-30 15:36:16'),
(354, 'Festina Men\'s Watch F16856', 'festina-mens-watch-f16856', 'Festina Men\'s Watch F16856', 'Festina Men\'s Watch F16856', 3100.00, 2800.00, 'Festina Men\'s Watch F16856', 'instock', 0, 12, '1759246645.jpg', '17592466570.jpg', 13, 20, '2025-09-30 15:37:25', '2025-09-30 15:37:37'),
(355, 'Festina F20562 Men\'s Watch', 'festina-f20562-mens-watch', 'Festina F20562 Men\'s Watch', 'Festina F20562 Men\'s Watch', 2890.00, 2450.00, 'Festina F20562 Men\'s Watch', 'instock', 0, 12, '1759246726.jpg', '17592467260.jpg', 13, 20, '2025-09-30 15:38:46', '2025-09-30 15:38:46'),
(356, 'Festina Men\'s Watch F205433', 'festina-mens-watch-f205433', 'Festina Men\'s Watch F205433', 'Festina Men\'s Watch F205433', 2890.00, 2450.00, 'Festina Men\'s Watch F205433', 'instock', 0, 12, '1759246798.jpg', '17592467980.jpg', 13, 20, '2025-09-30 15:39:58', '2025-09-30 15:39:58'),
(357, 'Festina Men\'s Watch F205603', 'festina-mens-watch-f205603', 'Festina Men\'s Watch F205603', 'Festina Men\'s Watch F205603', 2430.00, 2150.00, 'Festina Men\'s Watch F205603', 'instock', 0, 12, '1759246898.jpg', '17592468980.jpg', 13, 20, '2025-09-30 15:41:38', '2025-09-30 15:41:38'),
(358, 'Festina Men\'s Watch F204481', 'festina-mens-watch-f204481', 'Festina Men\'s Watch F204481', 'Festina Men\'s Watch F204481', 2870.00, 2450.00, 'Festina Men\'s Watch F204481', 'instock', 0, 12, '1759246978.jpg', '17592469780.jpg', 13, 20, '2025-09-30 15:42:58', '2025-09-30 15:42:58'),
(359, 'Festina Men\'s Watch F202716', 'festina-mens-watch-f202716', 'Festina Men\'s Watch F202716', 'Festina Men\'s Watch F202716', 2430.00, 2150.00, 'Festina Men\'s Watch F202716', 'instock', 0, 12, '1759247056.jpg', '17592470560.jpg', 13, 20, '2025-09-30 15:44:17', '2025-09-30 15:44:17'),
(360, 'Festina Men\'s Watch F205611', 'festina-mens-watch-f205611', 'Festina Men\'s Watch F205611', 'Festina Men\'s Watch F205611', 2430.00, 2150.00, 'Festina Men\'s Watch F205611', 'instock', 0, 12, '1759247136.jpg', '17592471360.jpg', 13, 20, '2025-09-30 15:45:36', '2025-09-30 15:45:36'),
(361, 'Festina Men\'s Watch F205162', 'festina-mens-watch-f205162', 'Festina Men\'s Watch F205162', 'Festina Men\'s Watch F205162', 2600.00, 2300.00, 'Festina Men\'s Watch F205162', 'instock', 0, 12, '1759247213.jpg', '17592472130.jpg', 13, 20, '2025-09-30 15:46:53', '2025-09-30 15:46:53'),
(362, 'Festina Men\'s Watch F205442', 'festina-mens-watch-f205442', 'Festina Men\'s Watch F205442', 'Festina Men\'s Watch F205442', 2900.00, 2400.00, 'Festina Men\'s Watch F205442', 'instock', 0, 12, '1759247291.jpg', '17592472910.jpg', 13, 20, '2025-09-30 15:48:11', '2025-09-30 15:48:11'),
(363, 'Festina Men\'s Watch F205151', 'festina-mens-watch-f205151', 'Festina Men\'s Watch F205151', 'Festina Men\'s Watch F205151', 2430.00, 2150.00, 'Festina Men\'s Watch F205151', 'instock', 0, 12, '1759247372.jpg', '17592473730.jpg', 13, 20, '2025-09-30 15:49:33', '2025-09-30 15:49:33'),
(364, 'Tommy Hilfiger Men\'s Watch 1791892', 'tommy-hilfiger-mens-watch-1791892', 'Tommy Hilfiger Men\'s Watch 1791892', 'Tommy Hilfiger Men\'s Watch 1791892', 3100.00, 2690.00, 'Tommy Hilfiger Men\'s Watch 1791892', 'instock', 0, 13, '1759247478.jpg', '17592474780.jpg', 13, 34, '2025-09-30 15:51:18', '2025-09-30 15:51:18'),
(365, 'Tommy Hilfiger Th1710512 Men\'s Watch', 'tommy-hilfiger-th1710512-mens-watch', 'Tommy Hilfiger Th1710512 Men\'s Watch', 'Tommy Hilfiger Th1710512 Men\'s Watch', 2400.00, 2099.00, 'Tommy Hilfiger Th1710512 Men\'s Watch', 'instock', 0, 12, '1759248758.jpg', '17592487580.jpg', 13, 34, '2025-09-30 16:12:38', '2025-09-30 16:12:38'),
(366, 'Tommy Hilfiger Lance Th1710521 Men\'s Watch', 'tommy-hilfiger-lance-th1710521-mens-watch', 'Tommy Hilfiger Lance Th1710521 Men\'s Watch', 'Tommy Hilfiger Lance Th1710521 Men\'s Watch', 2430.00, 1999.00, 'Tommy Hilfiger Lance Th1710521 Men\'s Watch', 'instock', 0, 12, '1759248831.jpg', '17592488310.jpg', 13, 34, '2025-09-30 16:13:51', '2025-09-30 16:13:51'),
(367, 'Tommy Hilfiger Th1710523 Men\'s Watch', 'tommy-hilfiger-th1710523-mens-watch', 'Tommy Hilfiger Th1710523 Men\'s Watch', 'Tommy Hilfiger Th1710523 Men\'s Watch', 2540.00, 2199.00, 'Tommy Hilfiger Th1710523 Men\'s Watch', 'instock', 0, 12, '1759248908.jpg', '17592489080.jpg', 13, 34, '2025-09-30 16:15:08', '2025-09-30 16:15:08'),
(368, 'Tommy Hilfiger Morrison Men\'s Watch Th1710527', 'tommy-hilfiger-morrison-mens-watch-th1710527', 'Tommy Hilfiger Morrison Men\'s Watch Th1710527', 'Tommy Hilfiger Morrison Men\'s Watch Th1710527', 2340.00, 1899.00, 'Tommy Hilfiger Morrison Men\'s Watch Th1710527', 'instock', 0, 13, '1759248996.jpg', '17592489960.jpg', 13, 34, '2025-09-30 16:16:36', '2025-09-30 16:16:36'),
(369, 'Tommy Hilfiger Men\'s Watch 1791476', 'tommy-hilfiger-mens-watch-1791476', 'Tommy Hilfiger Men\'s Watch 1791476', 'Tommy Hilfiger Men\'s Watch 1791476', 2700.00, 2300.00, 'Tommy Hilfiger Men\'s Watch 1791476', 'instock', 0, 12, '1759249082.jpg', '17592490820.jpg', 13, 34, '2025-09-30 16:18:02', '2025-09-30 16:18:02'),
(370, 'Tommy Hilfiger Men\'s Watch 1791610', 'tommy-hilfiger-mens-watch-1791610', 'Tommy Hilfiger Men\'s Watch 1791610', 'Tommy Hilfiger Men\'s Watch 1791610', 2300.00, 2100.00, 'Tommy Hilfiger Men\'s Watch 1791610', 'instock', 0, 12, '1759249181.jpg', '17592491810.jpg', 13, 34, '2025-09-30 16:19:41', '2025-09-30 16:19:41'),
(371, 'Tommy Hilfiger Men\'s Watch 1710526', 'tommy-hilfiger-mens-watch-1710526', 'Tommy Hilfiger Men\'s Watch 1710526', 'Tommy Hilfiger Men\'s Watch 1710526', 2990.00, 2390.00, 'Tommy Hilfiger Men\'s Watch 1710526', 'instock', 0, 12, '1759249264.jpg', '17592492640.jpg', 13, 34, '2025-09-30 16:21:04', '2025-09-30 16:21:04'),
(372, 'Tommy Hilfiger Men\'s Watch 1791721', 'tommy-hilfiger-mens-watch-1791721', 'Tommy Hilfiger Men\'s Watch 1791721', 'Tommy Hilfiger Men\'s Watch 1791721', 2500.00, 2300.00, 'Tommy Hilfiger Men\'s Watch 1791721', 'instock', 0, 12, '1759250349.jpg', '17592503500.jpg', 13, 34, '2025-09-30 16:39:10', '2025-09-30 16:39:10'),
(373, 'Tommy Hilfiger Men\'s Watch 1710434', 'tommy-hilfiger-mens-watch-1710434', 'Tommy Hilfiger Men\'s Watch 1710434', 'Tommy Hilfiger Men\'s Watch 1710434', 2300.00, 1990.00, 'Tommy Hilfiger Men\'s Watch 1710434', 'instock', 0, 12, '1759250412.jpg', '17592504120.jpg', 13, 34, '2025-09-30 16:40:12', '2025-09-30 16:40:12'),
(374, 'Tommy Hilfiger Men\'s Watch 1710531', 'tommy-hilfiger-mens-watch-1710531', 'Tommy Hilfiger Men\'s Watch 1710531', 'Tommy Hilfiger Men\'s Watch 1710531', 2100.00, 1850.00, 'Tommy Hilfiger Men\'s Watch 1710531', 'instock', 0, 12, '1759250481.jpg', '17592504810.jpg', 13, 34, '2025-09-30 16:41:21', '2025-09-30 16:41:21'),
(375, 'Tommy Hilfiger Men\'s Watch Th1710499', 'tommy-hilfiger-mens-watch-th1710499', 'Tommy Hilfiger Men\'s Watch Th1710499', 'Tommy Hilfiger Men\'s Watch Th1710499', 2900.00, 2599.00, 'Tommy Hilfiger Men\'s Watch Th1710499', 'instock', 0, 12, '1759250540.jpg', '17592505400.jpg', 13, 34, '2025-09-30 16:42:20', '2025-09-30 16:42:20'),
(376, 'Tommy Hilfiger Men\'s Watch 1792021', 'tommy-hilfiger-mens-watch-1792021', 'Tommy Hilfiger Men\'s Watch 1792021', 'Tommy Hilfiger Men\'s Watch 1792021', 2100.00, 1990.00, 'Tommy Hilfiger Men\'s Watch 1792021', 'instock', 0, 12, '1759250617.jpg', '17592506170.jpg', 13, 34, '2025-09-30 16:43:37', '2025-09-30 16:43:37'),
(377, 'Tommy Hilfiger Men\'s Watch 1710496', 'tommy-hilfiger-mens-watch-1710496', 'Tommy Hilfiger Men\'s Watch 1710496', 'Tommy Hilfiger Men\'s Watch 1710496', 2890.00, 2550.00, 'Tommy Hilfiger Men\'s Watch 1710496', 'instock', 0, 12, '1759250677.jpg', '17592506770.jpg', 13, 34, '2025-09-30 16:44:37', '2025-09-30 16:44:37'),
(378, 'Tommy Hilfiger Men\'s Watch Th1710494', 'tommy-hilfiger-mens-watch-th1710494', 'Tommy Hilfiger Men\'s Watch Th1710494', 'Tommy Hilfiger Men\'s Watch Th1710494', 3780.00, 3250.00, 'Tommy Hilfiger Men\'s Watch Th1710494', 'instock', 0, 12, '1759251450.jpeg', '17592514500.jpeg', 13, 34, '2025-09-30 16:57:31', '2025-09-30 16:57:31'),
(379, 'Tommy Hilfiger Th1710490 Men\'s Watch', 'tommy-hilfiger-th1710490-mens-watch', 'Tommy Hilfiger Th1710490 Men\'s Watch', 'Tommy Hilfiger Th1710490 Men\'s Watch', 2990.00, 2690.00, 'Tommy Hilfiger Th1710490 Men\'s Watch', 'instock', 0, 12, '1759251527.jpg', '17592515270.jpg', 13, 34, '2025-09-30 16:58:47', '2025-09-30 16:58:47'),
(380, 'Tommy Hilfiger Men\'s Watch Th1710491', 'tommy-hilfiger-mens-watch-th1710491', 'Tommy Hilfiger Men\'s Watch Th1710491', 'Tommy Hilfiger Men\'s Watch Th1710491', 3400.00, 3100.00, 'Tommy Hilfiger Men\'s Watch Th1710491', 'instock', 0, 12, '1759251603.jpg', '17592516030.jpg', 13, 34, '2025-09-30 17:00:04', '2025-09-30 17:00:04'),
(381, 'Tommy Hilfiger Men\'s Watch Th1710488', 'tommy-hilfiger-mens-watch-th1710488', 'Tommy Hilfiger Men\'s Watch Th1710488', 'Tommy Hilfiger Men\'s Watch Th1710488', 3780.00, 3390.00, 'Tommy Hilfiger Men\'s Watch Th1710488', 'instock', 0, 12, '1759251676.jpg', '17592516760.jpg', 13, 34, '2025-09-30 17:01:16', '2025-09-30 17:01:16'),
(382, 'Tommy Hilfiger Men\'s Watch 1710459', 'tommy-hilfiger-mens-watch-1710459', 'Tommy Hilfiger Men\'s Watch 1710459', 'Tommy Hilfiger Men\'s Watch 1710459', 1890.00, 1690.00, 'Tommy Hilfiger Men\'s Watch 1710459', 'instock', 0, 12, '1759251739.jpg', '17592517400.jpg', 13, 34, '2025-09-30 17:02:20', '2025-09-30 17:02:20'),
(383, 'Tommy Hilfiger Men\'s Watch 1710415', 'tommy-hilfiger-mens-watch-1710415', 'Tommy Hilfiger Men\'s Watch 1710415', 'Tommy Hilfiger Men\'s Watch 1710415', 2900.00, 2600.00, 'Tommy Hilfiger Men\'s Watch 1710415', 'instock', 0, 12, '1759251827.jpg', '17592518270.jpg', 13, 34, '2025-09-30 17:03:47', '2025-09-30 17:03:47'),
(384, 'Tommy Hilfiger Men\'s Watch 1710479', 'tommy-hilfiger-mens-watch-1710479', 'Tommy Hilfiger Men\'s Watch 1710479', 'Tommy Hilfiger Men\'s Watch 1710479', 2900.00, 2600.00, 'Tommy Hilfiger Men\'s Watch 1710479', 'instock', 0, 12, '1759251917.jpg', '17592519170.jpg', 13, 34, '2025-09-30 17:05:17', '2025-09-30 17:05:17'),
(385, 'Tommy Hilfiger Men\'s Watch 1791968', 'tommy-hilfiger-mens-watch-1791968', 'Tommy Hilfiger Men\'s Watch 1791968', 'Tommy Hilfiger Men\'s Watch 1791968', 2980.00, 2450.00, 'Tommy Hilfiger Men\'s Watch 1791968', 'instock', 0, 12, '1759251985.jpg', '17592519850.jpg', 13, 34, '2025-09-30 17:06:25', '2025-09-30 17:06:25'),
(386, 'Tommy Hilfiger Men\'s Watch 1791932', 'tommy-hilfiger-mens-watch-1791932', 'Tommy Hilfiger Men\'s Watch 1791932', 'Tommy Hilfiger Men\'s Watch 1791932', 2780.00, 2350.00, 'Tommy Hilfiger Men\'s Watch 1791932', 'instock', 0, 12, '1759252045.jpg', '17592520450.jpg', 13, 34, '2025-09-30 17:07:25', '2025-09-30 17:07:25'),
(387, 'Tommy Hilfiger Men\'s Watch 1710474', 'tommy-hilfiger-mens-watch-1710474', 'Tommy Hilfiger Men\'s Watch 1710474', 'Tommy Hilfiger Men\'s Watch 1710474', 2990.00, 2390.00, 'Tommy Hilfiger Men\'s Watch 1710474', 'instock', 0, 12, '1759252118.jpg', '17592521180.jpg', 13, 34, '2025-09-30 17:08:38', '2025-09-30 17:08:38'),
(388, 'Seiko Sur321p1 Women\'s Watch', 'seiko-sur321p1-womens-watch', 'Seiko Sur321p1 Women\'s Watch', 'Seiko Sur321p1 Women\'s Watch', 3300.00, 3090.00, 'Seiko Sur321p1 Women\'s Watch', 'instock', 0, 12, '1759310052.jpg', '17593100520.jpg', 14, 32, '2025-10-01 09:14:12', '2025-10-01 09:14:12'),
(389, 'Seiko Sur624p1 Women\'s Watch', 'seiko-sur624p1-womens-watch', 'Seiko Sur624p1 Women\'s Watch', 'Seiko Sur624p1 Women\'s Watch', 4100.00, 3950.00, 'Seiko Sur624p1 Women\'s Watch', 'instock', 0, 12, '1759310149.jpg', '17593101500.jpg', 14, 32, '2025-10-01 09:15:50', '2025-10-01 09:15:50'),
(390, 'Seiko Sur330p1 Women\'s Watch', 'seiko-sur330p1-womens-watch', 'Seiko Sur330p1 Women\'s Watch', 'Seiko Sur330p1 Women\'s Watch', 3650.00, 3350.00, 'Seiko Sur330p1 Women\'s Watch', 'instock', 0, 12, '1759310214.jpg', '17593102140.jpg', 14, 32, '2025-10-01 09:16:54', '2025-10-01 09:16:54'),
(391, 'Seiko Sur329p1 Women\'s Watch', 'seiko-sur329p1-womens-watch', 'Seiko Sur329p1 Women\'s Watch', 'Seiko Sur329p1 Women\'s Watch', 4300.00, 3950.00, 'Seiko Sur329p1 Women\'s Watch', 'instock', 0, 12, '1759310286.jpg', '17593102860.jpeg', 14, 32, '2025-10-01 09:18:06', '2025-10-01 09:18:06');
INSERT INTO `products` (`id`, `name`, `slug`, `short_description`, `description`, `regular_price`, `sale_price`, `SKU`, `stock_status`, `featured`, `quantity`, `image`, `images`, `category_id`, `brand_id`, `created_at`, `updated_at`) VALUES
(392, 'Seiko Srpb47j1 Women\'s Watch', 'seiko-srpb47j1-womens-watch', 'Seiko Srpb47j1 Women\'s Watch', 'Seiko Srpb47j1 Women\'s Watch', 6320.00, 5950.00, 'Seiko Srpb47j1 Women\'s Watch', 'instock', 0, 12, '1759310359.jpg', '17593103590.jpg', 14, 32, '2025-10-01 09:19:19', '2025-10-01 09:19:19'),
(393, 'Seiko Sur626p1 Women\'s Watch', 'seiko-sur626p1-womens-watch', 'Seiko Sur626p1 Women\'s Watch', 'Seiko Sur626p1 Women\'s Watch', 3980.00, 3590.00, 'Seiko Sur626p1 Women\'s Watch', 'instock', 0, 12, '1759310436.jpg', '17593104360.jpg', 14, 32, '2025-10-01 09:20:36', '2025-10-01 09:20:36'),
(394, 'Seiko Sur454p1 Women\'s Watch', 'seiko-sur454p1-womens-watch', 'Seiko Sur454p1 Women\'s Watch', 'Seiko Sur454p1 Women\'s Watch', 3650.00, 3290.00, 'Seiko Sur454p1 Women\'s Watch', 'instock', 0, 12, '1759310522.jpg', '17593105220.jpg', 14, 32, '2025-10-01 09:22:02', '2025-10-01 09:22:02'),
(395, 'Seiko Srpf50j1 Women\'s Watch', 'seiko-srpf50j1-womens-watch', 'Seiko Srpf50j1 Women\'s Watch', 'Seiko Srpf50j1 Women\'s Watch', 6989.00, 6390.00, 'Seiko Srpf50j1 Women\'s Watch', 'instock', 0, 12, '1759310578.jpg', '17593105780.jpg', 14, 32, '2025-10-01 09:22:58', '2025-10-01 09:22:58'),
(396, 'Balmain Women\'s Watch B42533325', 'balmain-womens-watch-b42533325', 'Balmain Women\'s Watch B42533325', 'Balmain Women\'s Watch B42533325', 8990.00, 8650.00, 'Balmain Women\'s Watch B42533325', 'instock', 0, 12, '1759310674.jpg', '17593106750.jpg', 14, 38, '2025-10-01 09:24:35', '2025-10-01 09:24:35'),
(397, 'Balmain Women\'s Watch B81373212', 'balmain-womens-watch-b81373212', 'Balmain Women\'s Watch B81373212', 'Balmain Women\'s Watch B81373212', 6890.00, 6950.00, 'Balmain Women\'s Watch B81373212', 'instock', 0, 12, '1759310738.jpg', '17593107380.jpg', 14, 38, '2025-10-01 09:25:38', '2025-10-01 09:25:38'),
(398, 'Balmain Woman Watch B81123915', 'balmain-woman-watch-b81123915', 'Balmain Woman Watch B81123915', 'Balmain Woman Watch B81123915', 8990.00, 8650.00, 'Balmain Woman Watch B81123915', 'instock', 0, 12, '1759310805.jpg', '17593108050.jpg', 14, 38, '2025-10-01 09:26:45', '2025-10-01 09:26:45'),
(399, 'Balmain Women\'s Watch B42523926', 'balmain-womens-watch-b42523926', 'Balmain Women\'s Watch B42523926', 'Balmain Women\'s Watch B42523926', 5880.00, 5450.00, 'Balmain Women\'s Watch B42523926', 'instock', 0, 12, '1759310864.jpg', '17593108640.jpg', 14, 38, '2025-10-01 09:27:44', '2025-10-01 09:27:44'),
(400, 'Balmain Women\'s Watch B44193266', 'balmain-womens-watch-b44193266', 'Balmain Women\'s Watch B44193266', 'Balmain Women\'s Watch B44193266', 8650.00, 8250.00, 'Balmain Women\'s Watch B44193266', 'instock', 0, 12, '1759310966.jpg', '17593109660.jpg', 14, 38, '2025-10-01 09:29:26', '2025-10-01 09:29:26'),
(401, 'Balmain Women\'s Watch B47583386', 'balmain-womens-watch-b47583386', 'Balmain Women\'s Watch B47583386', 'Balmain Women\'s Watch B47583386', 5100.00, 4800.00, 'Balmain Women\'s Watch B47583386', 'instock', 0, 12, '1759311045.jpg', '17593110450.jpg', 14, 38, '2025-10-01 09:30:45', '2025-10-01 09:30:45'),
(402, 'Balmain Women\'s Watch B13913212', 'balmain-womens-watch-b13913212', 'Balmain Women\'s Watch B13913212', 'Balmain Women\'s Watch B13913212', 5200.00, 4850.00, 'Balmain Women\'s Watch B13913212', 'instock', 0, 12, '1759311107.jpg', '17593111070.jpg', 14, 38, '2025-10-01 09:31:47', '2025-10-01 09:31:47'),
(403, 'Balmain Women\'s Watch B43883326', 'balmain-womens-watch-b43883326', 'Balmain Women\'s Watch B43883326', 'Balmain Women\'s Watch B43883326', 7300.00, 6950.00, 'Balmain Women\'s Watch B43883326', 'instock', 0, 12, '1759311170.jpg', '17593111700.jpg', 14, 38, '2025-10-01 09:32:50', '2025-10-01 09:32:50'),
(404, 'Balmain Woman Watch B43323925', 'balmain-woman-watch-b43323925', 'Balmain Woman Watch B43323925', 'Balmain Woman Watch B43323925', 7980.00, 7650.00, 'Balmain Woman Watch B43323925', 'instock', 0, 12, '1759311230.jpg', '17593112300.jpg', 14, 38, '2025-10-01 09:33:50', '2025-10-01 09:33:50'),
(405, 'Balmain Women\'s Watch B43113362', 'balmain-womens-watch-b43113362', 'Balmain Women\'s Watch B43113362', 'Balmain Women\'s Watch B43113362', 4980.00, 4450.00, 'Balmain Women\'s Watch B43113362', 'instock', 0, 12, '1759311299.jpg', '17593112990.jpg', 14, 38, '2025-10-01 09:34:59', '2025-10-01 09:34:59'),
(406, 'Balmain Women\'s Watch B41713286', 'balmain-womens-watch-b41713286', 'Balmain Women\'s Watch B41713286', 'Balmain Women\'s Watch B41713286', 6100.00, 5800.00, 'Balmain Women\'s Watch B41713286', 'instock', 0, 12, '1759311364.jpg', '17593113640.jpg', 14, 38, '2025-10-01 09:36:05', '2025-10-01 09:36:05'),
(407, 'Balmain Woman Watch B18511182', 'balmain-woman-watch-b18511182', 'Balmain Woman Watch B18511182', 'Balmain Woman Watch B18511182', 5980.00, 5590.00, 'Balmain Woman Watch B18511182', 'instock', 0, 12, '1759311430.jpg', '17593114300.jpg', 14, 38, '2025-10-01 09:37:10', '2025-10-01 09:37:10'),
(408, 'Balmain Tradition Woman Watch B39313314', 'balmain-tradition-woman-watch-b39313314', 'Balmain Tradition Woman Watch B39313314', 'Balmain Tradition Woman Watch B39313314', 4320.00, 3990.00, 'Balmain Tradition Woman Watch B39313314', 'instock', 0, 12, '1759311489.jpg', '17593114890.jpg', 14, 38, '2025-10-01 09:38:09', '2025-10-01 09:38:09'),
(409, 'Emporio Armani Ar2445 Women\'s Watch', 'emporio-armani-ar2445-womens-watch', 'Emporio Armani Ar2445 Women\'s Watch', 'Emporio Armani Ar2445 Women\'s Watch', 2430.00, 2200.00, 'Emporio Armani Ar2445 Women\'s Watch', 'instock', 0, 12, '1759311581.jpg', '17593115810.jpg', 14, 19, '2025-10-01 09:39:41', '2025-10-01 09:39:41'),
(410, 'Emporio Armani Ar11095 Women\'s Watch', 'emporio-armani-ar11095-womens-watch', 'Emporio Armani Ar11095 Women\'s Watch', 'Emporio Armani Ar11095 Women\'s Watch', 2899.00, 2400.00, 'Emporio Armani Ar11095 Women\'s Watch', 'instock', 0, 12, '1759311643.jpg', '17593116430.jpg', 14, 19, '2025-10-01 09:40:43', '2025-10-01 09:40:43'),
(411, 'Emporio Armani Ar11054 Women\'s Watch', 'emporio-armani-ar11054-womens-watch', 'Emporio Armani Ar11054 Women\'s Watch', 'Emporio Armani Ar11054 Women\'s Watch', 2900.00, 2600.00, 'Emporio Armani Ar11054 Women\'s Watch', 'instock', 0, 12, '1759311711.jpg', '17593117110.jpg', 14, 19, '2025-10-01 09:41:51', '2025-10-01 09:41:51'),
(412, 'Emporio Armani Ar11213 Women\'s Watch', 'emporio-armani-ar11213-womens-watch', 'Emporio Armani Ar11213 Women\'s Watch', 'Emporio Armani Ar11213 Women\'s Watch', 2900.00, 2600.00, 'Emporio Armani Ar11213 Women\'s Watch', 'instock', 0, 12, '1759311772.jpg', '17593117720.jpg', 14, 19, '2025-10-01 09:42:52', '2025-10-01 09:42:52'),
(413, 'Pulsar Ph8196x1 Women\'s Watch', 'pulsar-ph8196x1-womens-watch', 'Pulsar Ph8196x1 Women\'s Watch', 'Pulsar Ph8196x1 Women\'s Watch', 2300.00, 1990.00, 'Pulsar Ph8196x1 Women\'s Watch', 'instock', 0, 12, '1759311841.jpg', '17593118410.jpg', 14, 28, '2025-10-01 09:44:01', '2025-10-01 09:44:01'),
(414, 'Pulsar Py5011x1 Women\'s Watch', 'pulsar-py5011x1-womens-watch', 'Pulsar Py5011x1 Women\'s Watch', 'Pulsar Py5011x1 Women\'s Watch', 2390.00, 2090.00, 'Pulsar Py5011x1 Women\'s Watch', 'instock', 0, 12, '1759311925.jpg', '17593119250.jpg', 14, 28, '2025-10-01 09:45:25', '2025-10-01 09:45:25'),
(415, 'Lotus Women\'s Watch 18839/2', 'lotus-womens-watch-188392', 'Lotus Women\'s Watch 18839/2', 'Lotus Women\'s Watch 18839/2', 2100.00, 1895.00, 'Lotus Women\'s Watch 18839/2', 'instock', 0, 12, '1759312006.jpg', '17593120060.jpg', 14, 25, '2025-10-01 09:46:46', '2025-10-01 09:46:46'),
(416, 'Royal London Women\'s Watch 2126701', 'royal-london-womens-watch-2126701', 'Royal London Women\'s Watch 2126701', 'Royal London Women\'s Watch 2126701', 2540.00, 2300.00, 'Royal London Women\'s Watch 2126701', 'instock', 0, 12, '1759312182.jpg', '17593121820.jpg', 14, 29, '2025-10-01 09:49:42', '2025-10-01 09:49:42'),
(417, 'Royal London Women\'s Watch 2143104', 'royal-london-womens-watch-2143104', 'Royal London Women\'s Watch 2143104', 'Royal London Women\'s Watch 2143104', 3120.00, 2900.00, 'Royal London Women\'s Watch 2143104', 'instock', 0, 12, '1759312283.jpg', '17593122830.jpeg', 14, 29, '2025-10-01 09:51:23', '2025-10-01 09:51:23'),
(418, 'Royal London Women\'s Watch 2001801', 'royal-london-womens-watch-2001801', 'Royal London Women\'s Watch 2001801', 'Royal London Women\'s Watch 2001801', 2430.00, 2200.00, 'Royal London Women\'s Watch 2001801', 'instock', 0, 12, '1759312349.jpg', '17593123490.jpg', 14, 29, '2025-10-01 09:52:29', '2025-10-01 09:52:29'),
(419, 'Kenneth Cole Women\'s Watch Kc15057008', 'kenneth-cole-womens-watch-kc15057008', 'Kenneth Cole Women\'s Watch Kc15057008', 'Kenneth Cole Women\'s Watch Kc15057008', 1999.00, 1790.00, 'Kenneth Cole Women\'s Watch Kc15057008', 'instock', 0, 12, '1759312418.jpg', '17593124180.jpg', 14, 22, '2025-10-01 09:53:38', '2025-10-01 09:53:38'),
(420, 'Kenneth Cole Women\'s Watch Kc15056011', 'kenneth-cole-womens-watch-kc15056011', 'Kenneth Cole Women\'s Watch Kc15056011', 'Kenneth Cole Women\'s Watch Kc15056011', 1980.00, 1690.00, 'Kenneth Cole Women\'s Watch Kc15056011', 'instock', 0, 12, '1759312492.jpg', '17593124920.jpg', 14, 22, '2025-10-01 09:54:52', '2025-10-01 09:54:52'),
(421, 'Kenneth Cole Madison Women\'s Watch', 'kenneth-cole-madison-womens-watch', 'Kenneth Cole Madison Women\'s Watch', 'Kenneth Cole Madison Women\'s Watch', 1990.00, 1690.00, 'Kenneth Cole Madison Women\'s Watch', 'instock', 0, 12, '1759312673.jpg', '17593126730.jpg', 14, 22, '2025-10-01 09:57:53', '2025-10-01 09:57:53'),
(422, 'Kenneth Cole Oxford Mini Silver Women\'s Watch', 'kenneth-cole-oxford-mini-silver-womens-watch', 'Kenneth Cole Oxford Mini Silver Women\'s Watch', 'Kenneth Cole Oxford Mini Silver Women\'s Watch', 1659.00, 1390.00, 'Kenneth Cole Oxford Mini Silver Women\'s Watch', 'instock', 0, 12, '1759312760.jpg', '17593127600.jpg', 14, 22, '2025-10-01 09:59:20', '2025-10-01 09:59:20'),
(423, 'Kenneth Cole Oxford Mini Women\'s Watch', 'kenneth-cole-oxford-mini-womens-watch', 'Kenneth Cole Oxford Mini Women\'s Watch', 'Kenneth Cole Oxford Mini Women\'s Watch', 1999.00, 1790.00, 'Kenneth Cole Oxford Mini Women\'s Watch', 'instock', 0, 12, '1759312830.jpg', '17593128300.jpg', 14, 22, '2025-10-01 10:00:30', '2025-10-01 10:00:30'),
(424, 'Claude Bernard Women\'s Watch 20085 37jm Napd', 'claude-bernard-womens-watch-20085-37jm-napd', 'Claude Bernard Women\'s Watch 20085 37jm Napd', 'Claude Bernard Women\'s Watch 20085 37jm Napd', 3600.00, 3300.00, 'Claude Bernard Women\'s Watch 20085 37jm Napd', 'instock', 0, 12, '1759313130.jpg', '17593131300.jpg', 14, 16, '2025-10-01 10:05:30', '2025-10-01 10:05:30'),
(425, 'Montre Femme Claude Bernard 20501 3 Apn1', 'montre-femme-claude-bernard-20501-3-apn1', 'Montre Femme Claude Bernard 20501 3 Apn1', 'Montre Femme Claude Bernard 20501 3 Apn1', 2800.00, 2500.00, 'Montre Femme Claude Bernard 20501 3 Apn1', 'instock', 0, 12, '1759313270.jpg', '17593132700.jpg', 14, 16, '2025-10-01 10:07:50', '2025-10-01 10:07:50'),
(426, 'Claude Bernard Women\'s Watch 20509 37rm Nar', 'claude-bernard-womens-watch-20509-37rm-nar', 'Claude Bernard Women\'s Watch 20509 37rm Nar', 'Claude Bernard Women\'s Watch 20509 37rm Nar', 3900.00, 3300.00, 'Claude Bernard Women\'s Watch 20509 37rm Nar', 'instock', 0, 12, '1759313331.jpg', '17593133310.jpg', 14, 16, '2025-10-01 10:08:51', '2025-10-01 10:08:51'),
(427, 'Claude Bernard Women\'s Watch 10215 3 Apn2', 'claude-bernard-womens-watch-10215-3-apn2', 'Claude Bernard Women\'s Watch 10215 3 Apn2', 'Claude Bernard Women\'s Watch 10215 3 Apn2', 3540.00, 3250.00, 'Claude Bernard Women\'s Watch 10215 3 Apn2', 'instock', 0, 12, '1759313387.jpg', '17593133870.jpg', 14, 16, '2025-10-01 10:09:47', '2025-10-01 10:09:47'),
(428, 'Claude Bernard Women\'s Watch 10216 3 Apn2', 'claude-bernard-womens-watch-10216-3-apn2', 'Claude Bernard Women\'s Watch 10216 3 Apn2', 'Claude Bernard Women\'s Watch 10216 3 Apn2', 3980.00, 3650.00, 'Claude Bernard Women\'s Watch 10216 3 Apn2', 'instock', 0, 12, '1759313453.jpg', '17593134530.jpg', 14, 16, '2025-10-01 10:10:53', '2025-10-01 10:10:53'),
(429, 'Claude Bernard Women\'s Watch 10216 3 Npn2', 'claude-bernard-womens-watch-10216-3-npn2', 'Claude Bernard Women\'s Watch 10216 3 Npn2', 'Claude Bernard Women\'s Watch 10216 3 Npn2', 3999.00, 3650.00, 'Claude Bernard Women\'s Watch 10216 3 Npn2', 'instock', 0, 13, '1759313503.jpg', '17593135040.jpg', 14, 16, '2025-10-01 10:11:44', '2025-10-01 10:11:44'),
(430, 'Claude Bernard Women\'s Watch 10216 37j Apd2', 'claude-bernard-womens-watch-10216-37j-apd2', 'Claude Bernard Women\'s Watch 10216 37j Apd2', 'Claude Bernard Women\'s Watch 10216 37j Apd2', 4320.00, 4050.00, 'Claude Bernard Women\'s Watch 10216 37j Apd2', 'instock', 0, 12, '1759313566.jpg', '17593135660.jpg', 14, 16, '2025-10-01 10:12:46', '2025-10-01 10:12:46'),
(431, 'Claude Bernard Women\'s Watch 10230 3m Nan', 'claude-bernard-womens-watch-10230-3m-nan', 'Claude Bernard Women\'s Watch 10230 3m Nan', 'Claude Bernard Women\'s Watch 10230 3m Nan', 4890.00, 4500.00, 'Claude Bernard Women\'s Watch 10230 3m Nan', 'instock', 0, 12, '1759313631.jpg', '17593136310.jpg', 14, 16, '2025-10-01 10:13:51', '2025-10-01 10:13:51'),
(432, 'Henry London Women\'s & Men\'s Watch Hl41-js-0038', 'henry-london-womens-mens-watch-hl41-js-0038', 'Henry London Women\'s & Men\'s Watch Hl41-js-0038', 'Henry London Women\'s & Men\'s Watch Hl41-js-0038', 2100.00, 1950.00, 'Henry London Women\'s & Men\'s Watch Hl41-js-0038', 'instock', 0, 12, '1759313854.jpg', '17593138540.jpg', 14, 39, '2025-10-01 10:17:35', '2025-10-01 10:17:35'),
(433, 'Guess W1070l8 Women\'s Watch', 'guess-w1070l8-womens-watch', 'Guess W1070l8 Women\'s Watch', 'Guess W1070l8 Women\'s Watch', 2450.00, 2250.00, 'Guess W1070l8 Women\'s Watch', 'instock', 0, 12, '1759314661.jpg', '17593146610.jpg', 14, 21, '2025-10-01 10:31:01', '2025-10-01 10:31:01'),
(434, 'Guess W1030l1 Women\'s Watch', 'guess-w1030l1-womens-watch', 'Guess W1030l1 Women\'s Watch', 'Guess W1030l1 Women\'s Watch', 2310.00, 2100.00, 'Guess W1030l1 Women\'s Watch', 'instock', 0, 12, '1759314721.jpg', '17593147210.jpg', 14, 21, '2025-10-01 10:32:01', '2025-10-01 10:32:01'),
(435, 'Guess W1029l2 Women\'s Watch', 'guess-w1029l2-womens-watch', 'Guess W1029l2 Women\'s Watch', 'Guess W1029l2 Women\'s Watch', 2200.00, 2000.00, 'Guess W1029l2 Women\'s Watch', 'instock', 0, 12, '1759314774.jpg', '17593147740.jpg', 14, 21, '2025-10-01 10:32:54', '2025-10-01 10:32:54'),
(436, 'Guess Gw0033l2 Women\'s Watch', 'guess-gw0033l2-womens-watch', 'Guess Gw0033l2 Women\'s Watch', 'Guess Gw0033l2 Women\'s Watch', 2400.00, 2200.00, 'Guess Gw0033l2 Women\'s Watch', 'instock', 0, 12, '1759314843.jpg', '17593148430.jpg', 14, 21, '2025-10-01 10:34:03', '2025-10-01 10:34:03'),
(437, 'Guess Women\'s Watch W0562l4', 'guess-womens-watch-w0562l4', 'Guess Women\'s Watch W0562l4', 'Guess Women\'s Watch W0562l4', 2400.00, 2200.00, 'Guess Women\'s Watch W0562l4', 'instock', 0, 12, '1759314892.jpg', '17593148920.jpg', 14, 21, '2025-10-01 10:34:52', '2025-10-01 10:34:52'),
(438, 'Guess Gw0111l1 Women\'s Watch', 'guess-gw0111l1-womens-watch', 'Guess Gw0111l1 Women\'s Watch', 'Guess Gw0111l1 Women\'s Watch', 2699.00, 2300.00, 'Guess Gw0111l1 Women\'s Watch', 'instock', 0, 12, '1759314948.jpg', '17593149480.jpg', 14, 21, '2025-10-01 10:35:48', '2025-10-01 10:35:48'),
(439, 'Guessw0638l7 Women\'s Watch', 'guessw0638l7-womens-watch', 'Guessw0638l7 Women\'s Watch', 'Guessw0638l7 Women\'s Watch', 2650.00, 2350.00, 'Guessw0638l7 Women\'s Watch', 'instock', 0, 12, '1759315007.jpg', '17593150070.jpg', 14, 21, '2025-10-01 10:36:47', '2025-10-01 10:36:47'),
(440, 'Guess Women\'s Watch W0448l5', 'guess-womens-watch-w0448l5', 'Guess Women\'s Watch W0448l5', 'Guess Women\'s Watch W0448l5', 2200.00, 2000.00, 'Guess Women\'s Watch W0448l5', 'instock', 0, 12, '1759315066.jpg', '17593150660.jpg', 14, 21, '2025-10-01 10:37:46', '2025-10-01 10:37:46'),
(441, 'Guess Lenox W1155l6 Women\'s Watch', 'guess-lenox-w1155l6-womens-watch', 'Guess Lenox W1155l6 Women\'s Watch', 'Guess Lenox W1155l6 Women\'s Watch', 2130.00, 1890.00, 'Guess Lenox W1155l6 Women\'s Watch', 'instock', 0, 12, '1759315132.jpg', '17593151320.jpg', 14, 21, '2025-10-01 10:38:52', '2025-10-01 10:38:52'),
(442, 'Montre Femme Guess Envy W0845l3', 'montre-femme-guess-envy-w0845l3', 'Montre Femme Guess Envy W0845l3', 'Montre Femme Guess Envy W0845l3', 2390.00, 2190.00, 'Montre Femme Guess Envy W0845l3', 'instock', 0, 12, '1759315235.jpg', '17593152350.jpg', 14, 21, '2025-10-01 10:40:35', '2025-10-01 10:40:35'),
(443, 'Guess Black Women\'s Watch W0826l4', 'guess-black-womens-watch-w0826l4', 'Guess Black Women\'s Watch W0826l4', 'Guess Black Women\'s Watch W0826l4', 2600.00, 2300.00, 'Guess Black Women\'s Watch W0826l4', 'instock', 0, 12, '1759315324.jpg', '17593153240.jpg', 14, 21, '2025-10-01 10:42:04', '2025-10-01 10:42:04'),
(444, 'Guess Women\'s Watch W0445l2', 'guess-womens-watch-w0445l2', 'Guess Women\'s Watch W0445l2', 'Guess Women\'s Watch W0445l2', 2100.00, 1890.00, 'Guess Women\'s Watch W0445l2', 'instock', 0, 12, '1759315395.jpg', '17593153950.jpg', 14, 21, '2025-10-01 10:43:15', '2025-10-01 10:43:15'),
(445, 'Guess Women\'s Watch W0445l3', 'guess-womens-watch-w0445l3', 'Guess Women\'s Watch W0445l3', 'Guess Women\'s Watch W0445l3', 2310.00, 2100.00, 'Guess Women\'s Watch W0445l3', 'instock', 0, 12, '1759315460.jpg', '17593154600.jpg', 14, 21, '2025-10-01 10:44:20', '2025-10-01 10:44:20'),
(446, 'Guess W1142l1 Women\'s Watch', 'guess-w1142l1-womens-watch', 'Guess W1142l1 Women\'s Watch', 'Guess W1142l1 Women\'s Watch', 2100.00, 1890.00, 'Guess W1142l1 Women\'s Watch', 'instock', 0, 12, '1759315527.jpg', '17593155270.jpg', 14, 21, '2025-10-01 10:45:27', '2025-10-01 10:45:27'),
(447, 'Guess W1142l2 Women\'s Watch', 'guess-w1142l2-womens-watch', 'Guess W1142l2 Women\'s Watch', 'Guess W1142l2 Women\'s Watch', 2100.00, 1890.00, 'Guess W1142l2 Women\'s Watch', 'instock', 0, 12, '1759315625.jpg', '17593156250.jpg', 14, 21, '2025-10-01 10:47:05', '2025-10-01 10:47:05'),
(448, 'Daniel Wellington Classic Melrose Women\'s Watch', 'daniel-wellington-classic-melrose-womens-watch', 'Daniel Wellington Classic Melrose Women\'s Watch', 'Daniel Wellington Classic Melrose Women\'s Watch', 1890.00, 1499.00, 'Daniel Wellington Classic Melrose Women\'s Watch', 'instock', 0, 12, '1759315710.jpg', '17593157100.jpg', 14, 18, '2025-10-01 10:48:30', '2025-10-01 10:48:30'),
(449, 'Daniel Wellington Women\'s Watch Dw00100162', 'daniel-wellington-womens-watch-dw00100162', 'Daniel Wellington Women\'s Watch Dw00100162', 'Daniel Wellington Women\'s Watch Dw00100162', 1999.00, 1790.00, 'Daniel Wellington Women\'s Watch Dw00100162', 'instock', 0, 12, '1759315816.jpg', '17593158160.jpg', 14, 18, '2025-10-01 10:50:16', '2025-10-01 10:50:16'),
(450, 'Daniel Wellington Women\'s Watch Dw00100218', 'daniel-wellington-womens-watch-dw00100218', 'Daniel Wellington Women\'s Watch Dw00100218', 'Daniel Wellington Women\'s Watch Dw00100218', 1980.00, 1690.00, 'Daniel Wellington Women\'s Watch Dw00100218', 'instock', 0, 12, '1759315905.jpg', '17593159050.jpg', 14, 18, '2025-10-01 10:51:45', '2025-10-01 10:51:45'),
(451, 'Daniel Wellignton Iconic Link Black Women\'s Watch', 'daniel-wellignton-iconic-link-black-womens-watch', 'Daniel Wellignton Iconic Link Black Women\'s Watch', 'Daniel Wellignton Iconic Link Black Women\'s Watch', 1999.00, 1799.00, 'Daniel Wellignton Iconic Link Black Women\'s Watch', 'instock', 0, 12, '1759315999.jpg', '17593159990.jpg', 14, 18, '2025-10-01 10:53:20', '2025-10-01 10:53:20'),
(452, 'Daniel Wellington Iconic Link Pink Women\'s Watch', 'daniel-wellington-iconic-link-pink-womens-watch', 'Daniel Wellington Iconic Link Pink Women\'s Watch', 'Daniel Wellington Iconic Link Pink Women\'s Watch', 1999.00, 1800.00, 'Daniel Wellington Iconic Link Pink Women\'s Watch', 'instock', 0, 12, '1759316065.jpg', '17593160650.jpg', 14, 18, '2025-10-01 10:54:25', '2025-10-01 10:54:25'),
(453, 'Daniel Wellington Classic Bayswater Women\'s Watch', 'daniel-wellington-classic-bayswater-womens-watch', 'Daniel Wellington Classic Bayswater Women\'s Watch', 'Daniel Wellington Classic Bayswater Women\'s Watch', 1999.00, 1800.00, 'Daniel Wellington Classic Bayswater Women\'s Watch', 'instock', 0, 12, '1759316141.jpg', '17593161410.jpg', 14, 18, '2025-10-01 10:55:42', '2025-10-01 10:55:42'),
(454, 'Daniel Wellington Classic Petite Ashfield 32 Women\'s Watch', 'daniel-wellington-classic-petite-ashfield-32-womens-watch', 'Daniel Wellington Classic Petite Ashfield 32 Women\'s Watch', 'Daniel Wellington Classic Petite Ashfield 32 Women\'s Watch', 1799.00, 1500.00, 'Daniel Wellington Classic Petite Ashfield 32 Women\'s Watch', 'instock', 0, 12, '1759316217.jpg', '17593162170.jpg', 14, 18, '2025-10-01 10:56:57', '2025-10-01 10:56:57'),
(455, 'Daniel Wellington Classic Sterling Women\'s Watch', 'daniel-wellington-classic-sterling-womens-watch', 'Daniel Wellington Classic Sterling Women\'s Watch', 'Daniel Wellington Classic Sterling Women\'s Watch', 1699.00, 1500.00, 'Daniel Wellington Classic Sterling Women\'s Watch', 'instock', 0, 12, '1759316388.jpg', '17593163880.jpg', 14, 18, '2025-10-01 10:59:48', '2025-10-01 10:59:48'),
(456, 'Longines Women\'s Watch L47092887', 'longines-womens-watch-l47092887', 'Longines Women\'s Watch L47092887', 'Longines Women\'s Watch L47092887', 21300.00, 20950.00, 'Longines Women\'s Watch L47092887', 'instock', 0, 12, '1759316503.jpg', '17593165030.jpg', 14, 23, '2025-10-01 11:01:43', '2025-10-01 11:01:43'),
(457, 'Longines Women\'s Watch L55125717', 'longines-womens-watch-l55125717', 'Longines Women\'s Watch L55125717', 'Longines Women\'s Watch L55125717', 27100.00, 26950.00, 'Longines Women\'s Watch L55125717', 'instock', 0, 12, '1759316565.jpg', '17593165650.png', 14, 23, '2025-10-01 11:02:45', '2025-10-01 11:02:45'),
(458, 'Longines Women\'s Watch L47091577', 'longines-womens-watch-l47091577', 'Longines Women\'s Watch L47091577', 'Longines Women\'s Watch L47091577', 21200.00, 20950.00, 'Longines Women\'s Watch L47091577', 'instock', 0, 12, '1759316829.jpg', '17593168290.jpg', 14, 23, '2025-10-01 11:07:10', '2025-10-01 11:07:10'),
(459, 'Longines La Grande Classique Women\'s Watch With Diamonds L45124976', 'longines-la-grande-classique-womens-watch-with-diamonds-l45124976', 'Longines La Grande Classique Women\'s Watch With Diamonds L45124976', 'Longines La Grande Classique Women\'s Watch With Diamonds L45124976', 16999.00, 16490.00, 'Longines La Grande Classique Women\'s Watch With Diamonds L45124976', 'instock', 0, 12, '1759316923.jpg', '17593169230.jpg', 14, 23, '2025-10-01 11:08:43', '2025-10-01 11:08:43'),
(460, 'Longines La Grande Classique Women\'s Watch With Diamonds L45121677', 'longines-la-grande-classique-womens-watch-with-diamonds-l45121677', 'Longines La Grande Classique Women\'s Watch With Diamonds L45121677', 'Longines La Grande Classique Women\'s Watch With Diamonds L45121677', 21300.00, 20950.00, 'Longines La Grande Classique Women\'s Watch With Diamonds L45121677', 'instock', 0, 12, '1759316993.jpg', '17593169930.jpg', 14, 23, '2025-10-01 11:09:53', '2025-10-01 11:09:53'),
(461, 'Longines Women\'s Watch L23863727', 'longines-womens-watch-l23863727', 'Longines Women\'s Watch L23863727', 'Longines Women\'s Watch L23863727', 13890.00, 13650.00, 'Longines Women\'s Watch L23863727', 'instock', 0, 12, '1759317112.jpg', '17593171120.jpg', 14, 23, '2025-10-01 11:11:52', '2025-10-01 11:11:52'),
(462, 'Longines Women\'s Watch L22863877', 'longines-womens-watch-l22863877', 'Longines Women\'s Watch L22863877', 'Longines Women\'s Watch L22863877', 21300.00, 20950.00, 'Longines Women\'s Watch L22863877', 'instock', 0, 12, '1759317186.jpg', '17593171860.jpg', 14, 23, '2025-10-01 11:13:06', '2025-10-01 11:13:06'),
(463, 'Longines Women\'s Watch L45124926', 'longines-womens-watch-l45124926', 'Longines Women\'s Watch L45124926', 'Longines Women\'s Watch L45124926', 17230.00, 16950.00, 'Longines Women\'s Watch L45124926', 'instock', 0, 12, '1759317259.jpg', '17593172590.jpg', 14, 23, '2025-10-01 11:14:19', '2025-10-01 11:14:19'),
(464, 'Longines Women\'s Watch L81124716', 'longines-womens-watch-l81124716', 'Longines Women\'s Watch L81124716', 'Longines Women\'s Watch L81124716', 15600.00, 15000.00, 'Longines Women\'s Watch L81124716', 'instock', 0, 12, '1759317331.jpg', '17593173310.jpg', 14, 23, '2025-10-01 11:15:31', '2025-10-01 11:15:31'),
(465, 'Longines Women\'s Watch L45121577', 'longines-womens-watch-l45121577', 'Longines Women\'s Watch L45121577', 'Longines Women\'s Watch L45121577', 20799.00, 20450.00, 'Longines Women\'s Watch L45121577', 'instock', 0, 12, '1759317423.jpg', '17593174230.jpg', 14, 23, '2025-10-01 11:17:03', '2025-10-01 11:17:03'),
(466, 'Longines Women\'s Watch L47094976', 'longines-womens-watch-l47094976', 'Longines Women\'s Watch L47094976', 'Longines Women\'s Watch L47094976', 16900.00, 16600.00, 'Longines Women\'s Watch L47094976', 'instock', 0, 12, '1759317494.jpg', '17593174940.jpg', 14, 23, '2025-10-01 11:18:14', '2025-10-01 11:18:14'),
(467, 'Lorus Classic Women\'s Watch Rj203bx9', 'lorus-classic-womens-watch-rj203bx9', 'Lorus Classic Women\'s Watch Rj203bx9', 'Lorus Classic Women\'s Watch Rj203bx9', 1599.00, 1390.00, 'Lorus Classic Women\'s Watch Rj203bx9', 'instock', 0, 12, '1759317633.jpg', '17593176330.jpg', 14, 24, '2025-10-01 11:20:33', '2025-10-01 11:20:33'),
(468, 'Calvin Klein Women\'s Watch 25200271', 'calvin-klein-womens-watch-25200271', 'Calvin Klein Women\'s Watch 25200271', 'Calvin Klein Women\'s Watch 25200271', 2430.00, 2200.00, 'Calvin Klein Women\'s Watch 25200271', 'instock', 0, 12, '1759318136.jpg', '17593181360.jpg', 14, 14, '2025-10-01 11:28:56', '2025-10-01 11:28:56'),
(469, 'Calvin Klein Sensation Women\'s Watch 25200277', 'calvin-klein-sensation-womens-watch-25200277', 'Calvin Klein Sensation Women\'s Watch 25200277', 'Calvin Klein Sensation Women\'s Watch 25200277', 2690.00, 2300.00, 'Calvin Klein Sensation Women\'s Watch 25200277', 'instock', 0, 12, '1759318217.jpg', '17593182170.jpg', 14, 14, '2025-10-01 11:30:17', '2025-10-01 11:30:17'),
(470, 'Calvin Klein Women\'s Watch 25200134', 'calvin-klein-womens-watch-25200134', 'Calvin Klein Women\'s Watch 25200134', 'Calvin Klein Women\'s Watch 25200134', 2450.00, 2250.00, 'Calvin Klein Women\'s Watch 25200134', 'instock', 0, 12, '1759318293.jpg', '17593182930.jpg', 14, 14, '2025-10-01 11:31:33', '2025-10-01 11:31:33'),
(471, 'Calvin Klein Women\'s Watch 25200130', 'calvin-klein-womens-watch-25200130', 'Calvin Klein Women\'s Watch 25200130', 'Calvin Klein Women\'s Watch 25200130', 2450.00, 2150.00, 'Calvin Klein Women\'s Watch 25200130', 'instock', 0, 12, '1759318357.jpg', '17593183570.jpg', 14, 14, '2025-10-01 11:32:37', '2025-10-01 11:32:37'),
(472, 'Calvin Klein Women\'s Watch 25200105', 'calvin-klein-womens-watch-25200105', 'Calvin Klein Women\'s Watch 25200105', 'Calvin Klein Women\'s Watch 25200105', 2450.00, 2250.00, 'Calvin Klein Women\'s Watch 25200105', 'instock', 0, 12, '1759318427.jpg', '17593184270.jpg', 14, 14, '2025-10-01 11:33:48', '2025-10-01 11:33:48'),
(473, 'Calvin Klein Women\'s Watch 25200085', 'calvin-klein-womens-watch-25200085', 'Calvin Klein Women\'s Watch 25200085', 'Calvin Klein Women\'s Watch 25200105', 2450.00, 2150.00, 'Calvin Klein Women\'s Watch 25200085', 'instock', 0, 12, '1759318519.jpg', '17593185190.jpg', 14, 14, '2025-10-01 11:35:19', '2025-10-01 11:35:19'),
(474, 'Calvin Klein Women\'s Watch 25200004', 'calvin-klein-womens-watch-25200004', 'Calvin Klein Women\'s Watch 25200004', 'Calvin Klein Women\'s Watch 25200004', 1200.00, 1950.00, 'Calvin Klein Women\'s Watch 25200004', 'instock', 0, 12, '1759318593.jpg', '17593185930.jpg', 14, 14, '2025-10-01 11:36:33', '2025-10-01 11:36:33'),
(475, 'Calvin Klein Women\'s Watch K3g23126', 'calvin-klein-womens-watch-k3g23126', 'Calvin Klein Women\'s Watch K3g23126', 'Calvin Klein Women\'s Watch K3g23126', 2680.00, 2350.00, 'Calvin Klein Women\'s Watch K3g23126', 'instock', 0, 12, '1759318661.jpg', '17593186610.jpg', 14, 14, '2025-10-01 11:37:41', '2025-10-01 11:37:41'),
(476, 'Calvin Klein Women\'s Watch K8a23141', 'calvin-klein-womens-watch-k8a23141', 'Calvin Klein Women\'s Watch K8a23141', 'Calvin Klein Women\'s Watch K8a23141', 2789.00, 2650.00, 'Calvin Klein Women\'s Watch K8a23141', 'instock', 0, 12, '1759318723.jpg', '17593187230.jpg', 14, 14, '2025-10-01 11:38:43', '2025-10-01 11:38:43'),
(477, 'Calvin Klein Women\'s Watch K2g23126', 'calvin-klein-womens-watch-k2g23126', 'Calvin Klein Women\'s Watch K2g23126', 'Calvin Klein Women\'s Watch K2g23126', 2999.00, 2600.00, 'Calvin Klein Women\'s Watch K2g23126', 'instock', 0, 12, '1759318788.jpg', '17593187880.jpg', 14, 14, '2025-10-01 11:39:48', '2025-10-01 11:39:48'),
(478, 'Calvin Klein Minimal Unisex Watch K3M22421', 'calvin-klein-minimal-unisex-watch-k3m22421', 'Calvin Klein Minimal Unisex Watch K3M22421', 'Calvin Klein Minimal Unisex Watch K3M22421', 2999.00, 2700.00, 'Calvin Klein Minimal Unisex Watch K3M22421', 'instock', 0, 12, '1759318847.jpg', '17593188470.jpg', 14, 14, '2025-10-01 11:40:47', '2025-10-01 11:40:47'),
(479, 'Calvin Klein Stately Women\'s Watch K3g23626', 'calvin-klein-stately-womens-watch-k3g23626', 'Calvin Klein Stately Women\'s Watch K3g23626', 'Calvin Klein Stately Women\'s Watch K3g23626', 3400.00, 3100.00, 'Calvin Klein Stately Women\'s Watch K3g23626', 'instock', 0, 12, '1759318931.jpg', '17593189310.jpg', 14, 14, '2025-10-01 11:42:11', '2025-10-01 11:42:11'),
(480, 'Calvin Klein Dainty Women\'s Watch K7l23546', 'calvin-klein-dainty-womens-watch-k7l23546', 'Calvin Klein Dainty Women\'s Watch K7l23546', 'Calvin Klein Dainty Women\'s Watch K7l23546', 3790.00, 3350.00, 'Calvin Klein Dainty Women\'s Watch K7l23546', 'instock', 0, 12, '1759319014.jpg', '17593190140.jpg', 14, 14, '2025-10-01 11:43:34', '2025-10-01 11:43:34'),
(481, 'Montre Femme Daniel Klein Dk.1.13228.3', 'montre-femme-daniel-klein-dk1132283', 'Montre Femme Daniel Klein Dk.1.13228.3', 'Montre Femme Daniel Klein Dk.1.13228.3', 1600.00, 1300.00, 'Montre Femme Daniel Klein Dk.1.13228.3', 'instock', 0, 12, '1759319075.jpg', '17593190750.jpg', 14, 17, '2025-10-01 11:44:35', '2025-10-01 11:44:35'),
(482, 'Maserati Women\'s Watch R8853147503', 'maserati-womens-watch-r8853147503', 'Maserati Women\'s Watch R8853147503', 'Maserati Women\'s Watch R8853147503', 3980.00, 3500.00, 'Maserati Women\'s Watch R8853147503', 'instock', 0, 12, '1759319144.jpg', '17593191440.jpg', 14, 26, '2025-10-01 11:45:44', '2025-10-01 11:45:44'),
(483, 'Montre Femme Maserati R8853100509', 'montre-femme-maserati-r8853100509', 'Montre Femme Maserati R8853100509', 'Montre Femme Maserati R8853100509', 2450.00, 2150.00, 'Montre Femme Maserati R8853100509', 'instock', 0, 12, '1759323296.jpg', '17593232960.jpg', 14, 26, '2025-10-01 12:54:56', '2025-10-01 12:54:56'),
(484, 'Maserati Women\'s Watch R8853100505', 'maserati-womens-watch-r8853100505', 'Maserati Women\'s Watch R8853100505', 'Maserati Women\'s Watch R8853100505', 2999.00, 2790.00, 'Maserati Women\'s Watch R8853100505', 'instock', 0, 12, '1759323382.jpg', '17593233820.jpg', 14, 26, '2025-10-01 12:56:22', '2025-10-01 12:56:22'),
(485, 'Festina Women\'s Watch F206033', 'festina-womens-watch-f206033', 'Festina Women\'s Watch F206033', 'Festina Women\'s Watch F206033', 2119.00, 1975.00, 'Festina Women\'s Watch F206033', 'instock', 0, 12, '1759323494.jpg', '17593234940.jpg', 14, 20, '2025-10-01 12:58:14', '2025-10-01 12:58:14'),
(486, 'Festina Women\'s Watch F206043', 'festina-womens-watch-f206043', 'Festina Women\'s Watch F206043', 'Festina Women\'s Watch F206043', 2750.00, 2350.00, 'Festina Women\'s Watch F206043', 'instock', 0, 12, '1759323589.jpg', '17593235890.jpg', 14, 20, '2025-10-01 12:59:49', '2025-10-01 12:59:49'),
(487, 'Festina Women\'s Watch F16587', 'festina-womens-watch-f16587', 'Festina Women\'s Watch F16587', 'Festina Women\'s Watch F16587', 2450.00, 2150.00, 'Festina Women\'s Watch F16587', 'instock', 0, 12, '1759323642.jpg', '17593236420.jpg', 14, 20, '2025-10-01 13:00:42', '2025-10-01 13:00:42'),
(488, 'Festina Women\'s Watch F202571', 'festina-womens-watch-f202571', 'Festina Women\'s Watch F202571', 'Festina Women\'s Watch F202571', 2400.00, 2100.00, 'Festina Women\'s Watch F202571', 'instock', 0, 12, '1759323736.jpg', '17593237360.jpg', 14, 20, '2025-10-01 13:02:16', '2025-10-01 13:02:16'),
(489, 'Festina Women\'s Watch F205664', 'festina-womens-watch-f205664', 'Festina Women\'s Watch F205664', 'Festina Women\'s Watch F205664', 1300.00, 1100.00, 'Festina Women\'s Watch F205664', 'instock', 0, 12, '1759323832.jpg', '17593238320.jpg', 14, 20, '2025-10-01 13:03:52', '2025-10-01 13:03:52'),
(490, 'Festina Women\'s Watch F205701', 'festina-womens-watch-f205701', 'Festina Women\'s Watch F205701', 'Festina Women\'s Watch F205701', 1300.00, 1100.00, 'Festina Women\'s Watch F205701', 'instock', 0, 22, '1759323893.jpg', '17593238930.jpg', 14, 20, '2025-10-01 13:04:53', '2025-10-01 13:04:53'),
(491, 'Festina Women\'s Watch F168681', 'festina-womens-watch-f168681', 'Festina Women\'s Watch F168681', 'Festina Women\'s Watch F168681', 1890.00, 1650.00, 'Festina Women\'s Watch F168681', 'instock', 0, 12, '1759323963.jpg', '17593239630.jpg', 14, 20, '2025-10-01 13:06:03', '2025-10-01 13:06:03'),
(492, 'Festina Women\'s Watch F205051', 'festina-womens-watch-f205051', 'Festina Women\'s Watch F205051', 'Festina Women\'s Watch F205051', 2120.00, 1950.00, 'Festina Women\'s Watch F205051', 'instock', 0, 12, '1759324017.jpg', '17593240170.jpg', 14, 20, '2025-10-01 13:06:57', '2025-10-01 13:06:57'),
(493, 'Festina Women\'s Watch F204021', 'festina-womens-watch-f204021', 'Festina Women\'s Watch F204021', 'Festina Women\'s Watch F204021', 2890.00, 2300.00, 'Festina Women\'s Watch F204021', 'instock', 0, 12, '1759324100.jpg', '17593241000.jpg', 14, 20, '2025-10-01 13:08:20', '2025-10-01 13:08:20'),
(494, 'Montre Femme Festina F204013', 'montre-femme-festina-f204013', 'Montre Femme Festina F204013', 'Montre Femme Festina F204013', 2199.00, 1950.00, 'Montre Femme Festina F204013', 'instock', 0, 12, '1759324155.jpg', '17593241550.jpg', 14, 20, '2025-10-01 13:09:15', '2025-10-01 13:09:15'),
(495, 'Tissot Homme Prx Powermatic 80', 'tissot-homme-prx-powermatic-80', 'Tissot Homme Prx Powermatic 80', 'Tissot Homme Prx Powermatic 80', 10300.00, 9990.00, 'Tissot Homme Prx Powermatic 80', 'instock', 0, 12, '1759346526.png', '17593465270.png', 13, 35, '2025-10-01 19:22:07', '2025-10-01 19:22:07'),
(496, 'Tissot Women\'s & Men\'s Watch T1202102105100', 'tissot-womens-mens-watch-t1202102105100', 'Tissot Women\'s & Men\'s Watch T1202102105100', 'Tissot Women\'s & Men\'s Watch T1202102105100', 5500.00, 5050.00, 'Tissot Women\'s & Men\'s Watch T1202102105100', 'instock', 0, 12, '1759346645.jpg', '17593466450.jpg', 14, 35, '2025-10-01 19:24:05', '2025-10-01 19:24:05'),
(497, 'Tissot Men\'s Watch T0674172605100', 'tissot-mens-watch-t0674172605100', 'Tissot Men\'s Watch T0674172605100', 'Tissot Men\'s Watch T0674172605100', 4650.00, 4250.00, 'Tissot Men\'s Watch T0674172605100', 'instock', 0, 12, '1759346727.jpg', '17593467270.jpg', 13, 35, '2025-10-01 19:25:27', '2025-10-01 19:25:27'),
(498, 'Tissot Men\'s Watch T1256101708100', 'tissot-mens-watch-t1256101708100', 'Tissot Men\'s Watch T1256101708100', 'Tissot Men\'s Watch T1256101708100', 4100.00, 3950.00, 'Tissot Men\'s Watch T1256101708100', 'instock', 0, 12, '1759346824.jpg', '17593468240.png', 13, 35, '2025-10-01 19:27:05', '2025-10-01 19:27:05'),
(499, 'Tissot Men\'s Watch T0674171103101', 'tissot-mens-watch-t0674171103101', 'Tissot Men\'s Watch T0674171103101', 'Tissot Men\'s Watch T0674171103101', 5560.00, 5150.00, 'Tissot Men\'s Watch T0674171103101', 'instock', 0, 12, '1759346929.jpg', '17593469290.jpg', 13, 35, '2025-10-01 19:28:49', '2025-10-01 19:28:49'),
(500, 'Tissot Men\'s Watch T0636171103700', 'tissot-mens-watch-t0636171103700', 'Tissot Men\'s Watch T0636171103700', 'Tissot Men\'s Watch T0636171103700', 4999.00, 4750.00, 'Tissot Men\'s Watch T0636171103700', 'instock', 0, 12, '1759347076.jpg', '17593470760.jpg', 13, 35, '2025-10-01 19:31:16', '2025-10-01 19:31:16'),
(501, 'Tissot Men\'s Watch T1144171103700', 'tissot-mens-watch-t1144171103700', 'Tissot Men\'s Watch T1144171103700', 'Tissot Men\'s Watch T1144171103700', 5999.00, 5700.00, 'Tissot Men\'s Watch T1144171103700', 'instock', 0, 12, '1759347181.jpg', '17593471820.jpg', 13, 35, '2025-10-01 19:33:02', '2025-10-01 19:33:02'),
(502, 'Tissot Men\'s Watch T1144171105700', 'tissot-mens-watch-t1144171105700', 'Tissot Men\'s Watch T1144171105700', 'Tissot Men\'s Watch T1144171105700', 5999.00, 5700.00, 'Tissot Men\'s Watch T1144171105700', 'instock', 0, 12, '1759347293.jpg', '17593472930.jpg', 13, 35, '2025-10-01 19:34:53', '2025-10-01 19:34:53'),
(503, 'Tissot Men\'s Watch T1166172209100', 'tissot-mens-watch-t1166172209100', 'Tissot Men\'s Watch T1166172209100', 'Tissot Men\'s Watch T1166172209100', 5200.00, 4950.00, 'Tissot Men\'s Watch T1166172209100', 'instock', 0, 12, '1759347383.jpg', '17593473830.jpg', 13, 35, '2025-10-01 19:36:23', '2025-10-01 19:36:23'),
(504, 'Tissot Men\'s Watch T1166171104701', 'tissot-mens-watch-t1166171104701', 'Tissot Men\'s Watch T1166171104701', 'Tissot Men\'s Watch T1166171104701', 4989.00, 4450.00, 'Tissot Men\'s Watch T1166171104701', 'instock', 0, 12, '1759350094.jpg', '17593500940.jpg', 13, 35, '2025-10-01 20:21:34', '2025-10-01 20:21:34'),
(505, 'Tissot Men\'s Watch T1166171609100', 'tissot-mens-watch-t1166171609100', 'Tissot Men\'s Watch T1166171609100', 'Tissot Men\'s Watch T1166171609100', 4999.00, 4650.00, 'Tissot Men\'s Watch T1166171609100', 'instock', 0, 12, '1759350156.jpg', '17593501570.jpg', 13, 35, '2025-10-01 20:22:37', '2025-10-01 20:22:37'),
(506, 'Tissot Men\'s Watch T1094101107200', 'tissot-mens-watch-t1094101107200', 'Tissot Men\'s Watch T1094101107200', 'Tissot Men\'s Watch T1094101107200', 4000.00, 3900.00, 'Tissot Men\'s Watch T1094101107200', 'instock', 0, 12, '1759350230.jpg', '17593502300.jpg', 13, 35, '2025-10-01 20:23:50', '2025-10-01 20:23:50'),
(507, 'Tissot Men\'s Watch T1094103303100', 'tissot-mens-watch-t1094103303100', 'Tissot Men\'s Watch T1094103303100', 'Tissot Men\'s Watch T1094103303100', 4800.00, 4400.00, 'Tissot Men\'s Watch T1094103303100', 'instock', 0, 12, '1759350317.jpg', '17593503170.jpg', 13, 35, '2025-10-01 20:25:17', '2025-10-01 20:25:17'),
(508, 'Tissot Men\'s Watch T0636101103700', 'tissot-mens-watch-t0636101103700', 'Tissot Men\'s Watch T0636101103700', 'Tissot Men\'s Watch T0636101103700', 4890.00, 4250.00, 'Tissot Men\'s Watch T0636101103700', 'instock', 0, 12, '1759350397.jpg', '17593503970.jpg', 13, 35, '2025-10-01 20:26:37', '2025-10-01 20:26:37'),
(509, 'Tissot Men\'s Watch T1256171605101', 'tissot-mens-watch-t1256171605101', 'Tissot Men\'s Watch T1256171605101', 'Tissot Men\'s Watch T1256171605101', 5000.00, 4900.00, 'Tissot Men\'s Watch T1256171605101', 'instock', 0, 12, '1759350499.jpg', '17593504990.jpg', 13, 35, '2025-10-01 20:28:20', '2025-10-01 20:28:20'),
(510, 'Tissot Men\'s Watch T1256173705101', 'tissot-mens-watch-t1256173705101', 'Tissot Men\'s Watch T1256173705101', 'Tissot Men\'s Watch T1256173705101', 5800.00, 5500.00, 'Tissot Men\'s Watch T1256173705101', 'instock', 0, 12, '1759350560.png', '17593505600.jpg', 13, 35, '2025-10-01 20:29:20', '2025-10-01 20:29:20'),
(511, 'Tissot Men\'s Watch T0954171104700', 'tissot-mens-watch-t0954171104700', 'Tissot Men\'s Watch T0954171104700', 'Tissot Men\'s Watch T0954171104700', 4800.00, 4500.00, 'Tissot Men\'s Watch T0954171104700', 'instock', 0, 22, '1759350631.jpg', '17593506310.jpg', 13, 35, '2025-10-01 20:30:31', '2025-10-01 20:30:31'),
(512, 'Tissot Men\'s Watch T1316171104200', 'tissot-mens-watch-t1316171104200', 'Tissot Men\'s Watch T1316171104200', 'Tissot Men\'s Watch T1316171104200', 5980.00, 5450.00, 'Tissot Men\'s Watch T1316171104200', 'instock', 0, 12, '1759350698.jpg', '17593506980.jpg', 13, 35, '2025-10-01 20:31:38', '2025-10-01 20:31:38'),
(513, 'Tissot Men\'s Watch T1316173608200', 'tissot-mens-watch-t1316173608200', 'Tissot Men\'s Watch T1316173608200', 'Tissot Men\'s Watch T1316173608200', 5800.00, 5500.00, 'Tissot Men\'s Watch T1316173608200', 'instock', 0, 12, '1759350763.jpg', '17593507630.png', 13, 35, '2025-10-01 20:32:43', '2025-10-01 20:32:43'),
(514, 'Tissot Men\'s Watch T1114173744103', 'tissot-mens-watch-t1114173744103', 'Tissot Men\'s Watch T1114173744103', 'Tissot Men\'s Watch T1114173744103', 5890.00, 5490.00, 'Tissot Men\'s Watch T1114173744103', 'instock', 0, 12, '1759350834.jpg', '17593508340.jpg', 13, 35, '2025-10-01 20:33:54', '2025-10-01 20:33:54'),
(515, 'Tissot Men\'s Watch T0064071104300', 'tissot-mens-watch-t0064071104300', 'Tissot Men\'s Watch T0064071104300', 'Tissot Men\'s Watch T0064071104300', 8000.00, 7850.00, 'Tissot Men\'s Watch T0064071104300', 'instock', 0, 12, '1759350896.jpg', '17593508960.jpg', 13, 35, '2025-10-01 20:34:56', '2025-10-01 20:34:56'),
(516, 'Tissot Men\'s Watch T1154173705100', 'tissot-mens-watch-t1154173705100', 'Tissot Men\'s Watch T1154173705100', 'Tissot Men\'s Watch T1154173705100', 8200.00, 7950.00, 'Tissot Men\'s Watch T1154173705100', 'instock', 0, 12, '1759350996.jpg', '17593509960.jpg', 13, 35, '2025-10-01 20:36:36', '2025-10-01 20:36:36'),
(517, 'Tissot Men\'s Watch T1374101604100', 'tissot-mens-watch-t1374101604100', 'Tissot Men\'s Watch T1374101604100', 'Tissot Men\'s Watch T1374101604100', 4590.00, 4150.00, 'Tissot Men\'s Watch T1374101604100', 'instock', 0, 12, '1759351061.jpg', '17593510610.jpg', 13, 35, '2025-10-01 20:37:41', '2025-10-01 20:37:41'),
(518, 'Tissot Men\'s Watch T1374101109100', 'tissot-mens-watch-t1374101109100', 'Tissot Men\'s Watch T1374101109100', 'Tissot Men\'s Watch T1374101109100', 4850.00, 4450.00, 'Tissot Men\'s Watch T1374101109100', 'instock', 0, 12, '1759351124.jpg', '17593511250.jpg', 13, 35, '2025-10-01 20:38:45', '2025-10-01 20:38:45'),
(519, 'Tissot Men\'s Watch T1374101103100', 'tissot-mens-watch-t1374101103100', 'Tissot Men\'s Watch T1374101103100', 'Tissot Men\'s Watch T1374101103100', 5650.00, 5350.00, 'Tissot Men\'s Watch T1374101103100', 'instock', 0, 12, '1759351187.jpg', '17593511870.jpg', 13, 35, '2025-10-01 20:39:47', '2025-10-01 20:39:47'),
(520, 'Tissot Men\'s Watch T1374071604100', 'tissot-mens-watch-t1374071604100', 'Tissot Men\'s Watch T1374071604100', 'Tissot Men\'s Watch T1374071604100', 7999.00, 7750.00, 'Tissot Men\'s Watch T1374071604100', 'instock', 0, 12, '1759351253.jpg', '17593512530.png', 13, 35, '2025-10-01 20:40:54', '2025-10-01 20:40:54'),
(521, 'Tissot Men\'s Watch T1374071104100', 'tissot-mens-watch-t1374071104100', 'Tissot Men\'s Watch T1374071104100', 'Tissot Men\'s Watch T1374071104100', 8300.00, 7950.00, 'Tissot Men\'s Watch T1374071104100', 'instock', 0, 12, '1759351333.jpg', '17593513330.jpg', 13, 35, '2025-10-01 20:42:13', '2025-10-01 20:42:13'),
(522, 'Tissot Men\'s Watch T1014171105101', 'tissot-mens-watch-t1014171105101', 'Tissot Men\'s Watch T1014171105101', 'Tissot Men\'s Watch T1014171105101', 4999.00, 4750.00, 'Tissot Men\'s Watch T1014171105101', 'instock', 0, 12, '1759351439.jpg', '17593514390.jpg', 13, 35, '2025-10-01 20:43:59', '2025-10-01 20:43:59'),
(523, 'Tissot Men\'s Watch T1274101104100', 'tissot-mens-watch-t1274101104100', 'Tissot Men\'s Watch T1274101104100', 'Tissot Men\'s Watch T1274101104100', 4670.00, 4350.00, 'Tissot Men\'s Watch T1274101104100', 'instock', 0, 12, '1759351530.jpg', '17593515300.jpg', 13, 35, '2025-10-01 20:45:30', '2025-10-01 20:45:30'),
(524, 'Tissot Men\'s Watch T1274071109101', 'tissot-mens-watch-t1274071109101', 'Tissot Men\'s Watch T1274071109101', 'Tissot Men\'s Watch T1274071109101', 10030.00, 9850.00, 'Tissot Men\'s Watch T1274071109101', 'instock', 0, 12, '1759351599.jpg', '17593516000.jpg', 13, 35, '2025-10-01 20:46:40', '2025-10-01 20:46:40'),
(525, 'Tissot Men\'s Watch T1224171603300', 'tissot-mens-watch-t1224171603300', 'Tissot Men\'s Watch T1224171603300', 'Tissot Men\'s Watch T1224171603300', 4999.00, 4850.00, 'Tissot Men\'s Watch T1224171603300', 'instock', 0, 12, '1759351685.jpg', '17593516850.jpg', 13, 35, '2025-10-01 20:48:05', '2025-10-01 20:48:05'),
(526, 'Tissot Men\'s Watch T1224171101100', 'tissot-mens-watch-t1224171101100', 'Tissot Men\'s Watch T1224171101100', 'Tissot Men\'s Watch T1224171101100', 5999.00, 5650.00, 'Tissot Men\'s Watch T1224171101100', 'instock', 0, 12, '1759351748.jpg', '17593517480.jpg', 13, 35, '2025-10-01 20:49:08', '2025-10-01 20:49:08'),
(527, 'Tissot Men\'s Watch T0354101103100', 'tissot-mens-watch-t0354101103100', 'Tissot Men\'s Watch T0354101103100', 'Tissot Men\'s Watch T0354101103100', 5100.00, 4950.00, 'Tissot Men\'s Watch T0354101103100', 'instock', 0, 12, '1759351835.jpg', '17593518350.jpg', 13, 35, '2025-10-01 20:50:35', '2025-10-01 20:50:35'),
(528, 'Tissot Men\'s Watch T0354101603100', 'tissot-mens-watch-t0354101603100', 'Tissot Men\'s Watch T0354101603100', 'Tissot Men\'s Watch T0354101603100', 4980.00, 4650.00, 'Tissot Men\'s Watch T0354101603100', 'instock', 0, 12, '1759351901.jpg', '17593519010.jpg', 13, 35, '2025-10-01 20:51:41', '2025-10-01 20:51:41'),
(529, 'Tissot Men\'s Watch T1204171105101', 'tissot-mens-watch-t1204171105101', 'Tissot Men\'s Watch T1204171105101', 'Tissot Men\'s Watch T1204171105101', 6980.00, 6550.00, 'Tissot Men\'s Watch T1204171105101', 'instock', 0, 12, '1759351981.jpg', '17593519810.jpg', 13, 35, '2025-10-01 20:53:01', '2025-10-01 20:53:01'),
(530, 'Tissot Men\'s Watch T0636103604700', 'tissot-mens-watch-t0636103604700', 'Tissot Men\'s Watch T0636103604700', 'Tissot Men\'s Watch T0636103604700', 4500.00, 4200.00, 'Tissot Men\'s Watch T0636103604700', 'instock', 0, 12, '1759352056.jpg', '17593520560.jpg', 13, 35, '2025-10-01 20:54:16', '2025-10-01 20:54:16'),
(531, 'Tissot Men\'s Watch T0636101605200', 'tissot-mens-watch-t0636101605200', 'Tissot Men\'s Watch T0636101605200', 'Tissot Men\'s Watch T0636101605200', 4199.00, 3950.00, 'Tissot Men\'s Watch T0636101605200', 'instock', 0, 12, '1759352131.jpg', '17593521310.jpg', 13, 35, '2025-10-01 20:55:31', '2025-10-01 20:55:31'),
(532, 'Tissot Men\'s Watch T1224101105300', 'tissot-mens-watch-t1224101105300', 'Tissot Men\'s Watch T1224101105300', 'Tissot Men\'s Watch T1224101105300', 4400.00, 4200.00, 'Tissot Men\'s Watch T1224101105300', 'instock', 0, 12, '1759352239.jpg', '17593522390.jpg', 13, 35, '2025-10-01 20:57:19', '2025-10-01 20:57:19'),
(533, 'Tissot Men\'s Watch T0634091101800', 'tissot-mens-watch-t0634091101800', 'Tissot Men\'s Watch T0634091101800', 'Tissot Men\'s Watch T0634091101800', 4700.00, 4300.00, 'Tissot Men\'s Watch T0634091101800', 'instock', 0, 12, '1759394939.jpg', '17593949390.jpg', 13, 35, '2025-10-02 08:48:59', '2025-10-02 08:48:59'),
(534, 'Tissot Quickster Chronograph Men\'s Watch T0954171106700', 'tissot-quickster-chronograph-mens-watch-t0954171106700', 'Tissot Quickster Chronograph Men\'s Watch T0954171106700', 'Tissot Quickster Chronograph Men\'s Watch T0954171106700', 4500.00, 4190.00, 'Tissot Quickster Chronograph Men\'s Watch T0954171106700', 'instock', 0, 12, '1759395010.jpg', '17593950100.jpg', 13, 35, '2025-10-02 08:50:10', '2025-10-02 08:50:10'),
(535, 'Tissot Quickster Chronograph Men\'s Watch T0954173603702', 'tissot-quickster-chronograph-mens-watch-t0954173603702', 'Tissot Quickster Chronograph Men\'s Watch T0954173603702', 'Tissot Quickster Chronograph Men\'s Watch T0954173603702', 4999.00, 4490.00, 'Tissot Quickster Chronograph Men\'s Watch T0954173603702', 'instock', 0, 12, '1759395108.jpg', '17593951080.jpg', 13, 35, '2025-10-02 08:51:48', '2025-10-02 08:51:48'),
(536, 'Tissot Men\'s Watch T11661704700', 'tissot-mens-watch-t11661704700', 'Tissot Men\'s Watch T11661704700', 'Tissot Men\'s Watch T11661704700', 4100.00, 3890.00, 'Tissot Men\'s Watch T11661704700', 'instock', 0, 12, '1759395476.jpg', '17593954760.jpg', 13, 35, '2025-10-02 08:57:56', '2025-10-02 08:57:56'),
(537, 'Tissot Couturier Men\'s Watch T0354101105100', 'tissot-couturier-mens-watch-t0354101105100', 'Tissot Couturier Men\'s Watch T0354101105100', 'Tissot Couturier Men\'s Watch T0354101105100', 4100.00, 3890.00, 'Tissot Couturier Men\'s Watch T0354101105100', 'instock', 0, 12, '1759395569.jpg', '17593955690.jpg', 13, 35, '2025-10-02 08:59:29', '2025-10-02 08:59:29'),
(538, 'Tissot Men\'s Watch T0554171705700', 'tissot-mens-watch-t0554171705700', 'Tissot Men\'s Watch T0554171705700', 'Tissot Men\'s Watch T0554171705700', 5500.00, 5290.00, 'Tissot Men\'s Watch T0554171705700', 'instock', 0, 12, '1759395656.jpg', '17593956560.jpg', 13, 35, '2025-10-02 09:00:56', '2025-10-02 09:00:56'),
(539, 'Tissot Tradition Chronograph Men\'s Watch T0636171106700', 'tissot-tradition-chronograph-mens-watch-t0636171106700', 'Tissot Tradition Chronograph Men\'s Watch T0636171106700', 'Tissot Tradition Chronograph Men\'s Watch T0636171106700', 5100.00, 4790.00, 'Tissot Tradition Chronograph Men\'s Watch T0636171106700', 'instock', 0, 12, '1759395721.jpg', '17593957210.jpg', 13, 35, '2025-10-02 09:02:01', '2025-10-02 09:02:01'),
(540, 'Tissot Men\'s Watch T1014171104100', 'tissot-mens-watch-t1014171104100', 'Tissot Men\'s Watch T1014171104100', 'Tissot Men\'s Watch T1014171104100', 5100.00, 4750.00, 'Tissot Men\'s Watch T1014171104100', 'instock', 0, 12, '1759395793.jpg', '17593957930.jpg', 13, 35, '2025-10-02 09:03:13', '2025-10-02 09:03:13'),
(541, 'Tissot Pr100 Men\'s Watch T1014173305100', 'tissot-pr100-mens-watch-t1014173305100', 'Tissot Pr100 Men\'s Watch T1014173305100', 'Tissot Pr100 Men\'s Watch T1014173305100', 5890.00, 5650.00, 'Tissot Pr100 Men\'s Watch T1014173305100', 'instock', 0, 12, '1759395851.jpg', '17593958510.jpg', 13, 35, '2025-10-02 09:04:11', '2025-10-02 09:04:11'),
(542, 'Tissot V8 Men\'s Watch T1064171105100', 'tissot-v8-mens-watch-t1064171105100', 'Tissot V8 Men\'s Watch T1064171105100', 'Tissot V8 Men\'s Watch T1064171105100', 5500.00, 5190.00, 'Tissot V8 Men\'s Watch T1064171105100', 'instock', 0, 12, '1759395932.jpg', '17593959320.jpg', 13, 35, '2025-10-02 09:05:32', '2025-10-02 09:05:32');
INSERT INTO `products` (`id`, `name`, `slug`, `short_description`, `description`, `regular_price`, `sale_price`, `SKU`, `stock_status`, `featured`, `quantity`, `image`, `images`, `category_id`, `brand_id`, `created_at`, `updated_at`) VALUES
(543, 'Tissot V8 Men\'s Watch T1064173603100', 'tissot-v8-mens-watch-t1064173603100', 'Tissot V8 Men\'s Watch T1064173603100', 'Tissot V8 Men\'s Watch T1064173603100', 4899.00, 4590.00, 'Tissot V8 Men\'s Watch T1064173603100', 'instock', 0, 12, '1759396021.jpg', '17593960210.jpg', 13, 35, '2025-10-02 09:07:01', '2025-10-02 09:07:01'),
(544, 'Montre Homme Tissot Pr516 T1104171605100', 'montre-homme-tissot-pr516-t1104171605100', 'Montre Homme Tissot Pr516 T1104171605100', 'Montre Homme Tissot Pr516 T1104171605100', 5899.00, 5490.00, 'Montre Homme Tissot Pr516 T1104171605100', 'instock', 0, 12, '1759396098.jpg', '17593960980.jpg', 13, 35, '2025-10-02 09:08:18', '2025-10-02 09:08:18'),
(545, 'Tissot Carson Premium Men\'s Watch T1224101604300', 'tissot-carson-premium-mens-watch-t1224101604300', 'Tissot Carson Premium Men\'s Watch T1224101604300', 'Tissot Carson Premium Men\'s Watch T1224101604300', 3899.00, 3650.00, 'Tissot Carson Premium Men\'s Watch T1224101604300', 'instock', 0, 12, '1759396174.jpg', '17593961740.jpg', 13, 35, '2025-10-02 09:09:34', '2025-10-02 09:09:34'),
(546, 'Tissot Couturier Men\'s Watch T0356171103100', 'tissot-couturier-mens-watch-t0356171103100', 'Tissot Couturier Men\'s Watch T0356171103100', 'Tissot Couturier Men\'s Watch T0356171103100', 6540.00, 6150.00, 'Tissot Couturier Men\'s Watch T0356171103100', 'instock', 0, 12, '1759396258.jpg', '17593962580.jpg', 13, 35, '2025-10-02 09:10:58', '2025-10-02 09:10:58'),
(547, 'Tissot Couturier Men\'s Watch T0356171605100', 'tissot-couturier-mens-watch-t0356171605100', 'Tissot Couturier Men\'s Watch T0356171605100', 'Tissot Couturier Men\'s Watch T0356171605100', 6400.00, 5990.00, 'Tissot Couturier Men\'s Watch T0356171605100', 'instock', 0, 12, '1759396358.jpg', '17593963580.jpg', 13, 35, '2025-10-02 09:12:39', '2025-10-02 09:12:39'),
(548, 'Tissot Chrono Xl Classic Men\'s Watch T1166171103700', 'tissot-chrono-xl-classic-mens-watch-t1166171103700', 'Tissot Chrono Xl Classic Men\'s Watch T1166171103700', 'Tissot Chrono Xl Classic Men\'s Watch T1166171103700', 4100.00, 3960.00, 'Tissot Chrono Xl Classic Men\'s Watch T1166171103700', 'instock', 0, 12, '1759396417.jpg', '17593964170.jpg', 13, 35, '2025-10-02 09:13:37', '2025-10-02 09:13:37'),
(549, 'Tissot Chrono Xl Classic Men\'s Watch T1166171603700', 'tissot-chrono-xl-classic-mens-watch-t1166171603700', 'Tissot Chrono Xl Classic Men\'s Watch T1166171603700', 'Tissot Chrono Xl Classic Men\'s Watch T1166171603700', 3890.00, 3590.00, 'Tissot Chrono Xl Classic Men\'s Watch T1166171603700', 'instock', 0, 12, '1759396491.jpg', '17593964910.jpg', 13, 35, '2025-10-02 09:14:51', '2025-10-02 09:14:51'),
(550, 'Tissot Chrono Xl Classic Men\'s Watch T1166173605701', 'tissot-chrono-xl-classic-mens-watch-t1166173605701', 'Tissot Chrono Xl Classic Men\'s Watch T1166173605701', 'Tissot Chrono Xl Classic Men\'s Watch T1166173605701', 4899.00, 4450.00, 'Tissot Chrono Xl Classic Men\'s Watch T1166173605701', 'instock', 0, 12, '1759396556.jpg', '17593965560.jpg', 13, 35, '2025-10-02 09:15:56', '2025-10-02 09:15:56'),
(551, 'Seiko 5 Automatic 3 Needle Men\'s Watch', 'seiko-5-automatic-3-needle-mens-watch', 'Seiko 5 Automatic 3 Needle Men\'s Watch', 'Seiko 5 Automatic 3 Needle Men\'s Watch', 6299.00, 5990.00, 'Seiko 5 Automatic 3 Needle Men\'s Watch', 'instock', 0, 12, '1759396791.jpg', '17593967910.jpg', 13, 32, '2025-10-02 09:19:51', '2025-10-02 09:19:51'),
(552, 'Seiko Ssb347p1 Men\'s Watch', 'seiko-ssb347p1-mens-watch', 'Seiko Ssb347p1 Men\'s Watch', 'Seiko Ssb347p1 Men\'s Watch', 4299.00, 3990.00, 'Seiko Ssb347p1 Men\'s Watch', 'instock', 0, 12, '1759396935.jpg', '17593969350.jpg', 13, 32, '2025-10-02 09:22:15', '2025-10-02 09:22:15'),
(553, 'Seiko Ssb361p1 Men\'s Watch', 'seiko-ssb361p1-mens-watch', 'Seiko Ssb361p1 Men\'s Watch', 'Seiko Ssb361p1 Men\'s Watch', 3400.00, 3090.00, 'Seiko Ssb361p1 Men\'s Watch', 'instock', 0, 12, '1759397004.jpg', '17593970040.jpg', 13, 32, '2025-10-02 09:23:24', '2025-10-02 09:23:24'),
(554, 'Seiko Ssb417p1 Men\'s Watch', 'seiko-ssb417p1-mens-watch', 'Seiko Ssb417p1 Men\'s Watch', 'Seiko Ssb417p1 Men\'s Watch', 4300.00, 3990.00, 'Seiko Ssb417p1 Men\'s Watch', 'instock', 0, 12, '1759397082.jpg', '17593970820.jpg', 13, 32, '2025-10-02 09:24:42', '2025-10-02 09:24:42'),
(555, 'Seiko Srpd71k1 Men\'s Watch', 'seiko-srpd71k1-mens-watch', 'Seiko Srpd71k1 Men\'s Watch', 'Seiko Srpd71k1 Men\'s Watch', 3999.00, 3790.00, 'Seiko Srpd71k1 Men\'s Watch', 'instock', 0, 12, '1759397158.jpg', '17593971580.jpg', 13, 32, '2025-10-02 09:25:58', '2025-10-02 09:25:58'),
(556, 'Seiko Srpd51k1 Men\'s Watch', 'seiko-srpd51k1-mens-watch', 'Seiko Srpd51k1 Men\'s Watch', 'Seiko Srpd51k1 Men\'s Watch', 3499.00, 3090.00, 'Seiko Srpd51k1 Men\'s Watch', 'instock', 0, 12, '1759397231.jpg', '17593972310.jpg', 13, 32, '2025-10-02 09:27:11', '2025-10-02 09:27:11'),
(557, 'Seiko Srpe41j1 Men\'s Watch', 'seiko-srpe41j1-mens-watch', 'Seiko Srpe41j1 Men\'s Watch', 'Seiko Srpe41j1 Men\'s Watch', 5999.00, 5590.00, 'Seiko Srpe41j1 Men\'s Watch', 'instock', 0, 12, '1759397293.jpg', '17593972930.jpg', 13, 32, '2025-10-02 09:28:13', '2025-10-02 09:28:13'),
(558, 'Seiko Ssa405j1 Men\'s Watch', 'seiko-ssa405j1-mens-watch', 'Seiko Ssa405j1 Men\'s Watch', 'Seiko Ssa405j1 Men\'s Watch', 5990.00, 5590.00, 'Seiko Ssa405j1 Men\'s Watch', 'instock', 0, 12, '1759397367.jpg', '17593973670.jpg', 13, 32, '2025-10-02 09:29:27', '2025-10-02 09:29:27'),
(559, 'Seiko Srpe43j1 Men\'s Watch', 'seiko-srpe43j1-mens-watch', 'Seiko Srpe43j1 Men\'s Watch', 'Seiko Srpe43j1 Men\'s Watch', 5299.00, 4990.00, 'Seiko Srpe43j1 Men\'s Watch', 'instock', 0, 12, '1759397426.jpg', '17593974260.jpg', 13, 32, '2025-10-02 09:30:26', '2025-10-02 09:30:26'),
(560, 'Seiko Presage Srpd37j1 Men\'s Watch', 'seiko-presage-srpd37j1-mens-watch', 'Seiko Presage Srpd37j1 Men\'s Watch', 'Seiko Presage Srpd37j1 Men\'s Watch', 5299.00, 4990.00, 'Seiko Presage Srpd37j1 Men\'s Watch', 'instock', 0, 12, '1759397507.jpg', '17593975070.jpg', 13, 32, '2025-10-02 09:31:47', '2025-10-02 09:31:47'),
(561, 'Seiko Ssb299p1 Men\'s Watch', 'seiko-ssb299p1-mens-watch', 'Seiko Ssb299p1 Men\'s Watch', 'Seiko Ssb299p1 Men\'s Watch', 3399.00, 2999.00, 'Seiko Ssb299p1 Men\'s Watch', 'instock', 0, 12, '1759397572.jpg', '17593975720.jpg', 13, 32, '2025-10-02 09:32:52', '2025-10-02 09:32:52'),
(562, 'Tommy Hilfiger Iris Th1782588 Women\'s Watch', 'tommy-hilfiger-iris-th1782588-womens-watch', 'Tommy Hilfiger Iris Th1782588 Women\'s Watch', 'Tommy Hilfiger Iris Th1782588 Women\'s Watch', 2399.00, 1999.00, 'Tommy Hilfiger Iris Th1782588 Women\'s Watch', 'instock', 0, 12, '1759405217.jpg', '17594052180.jpg', 14, 34, '2025-10-02 11:40:18', '2025-10-02 11:40:18'),
(563, 'Tommy Hilfiger Women\'s Watch 1782349', 'tommy-hilfiger-womens-watch-1782349', 'Tommy Hilfiger Women\'s Watch 1782349', 'Tommy Hilfiger Women\'s Watch 1782349', 2499.00, 2090.00, 'Tommy Hilfiger Women\'s Watch 1782349', 'instock', 0, 12, '1759405374.jpg', '17594053740.jpg,17594053751.jpg', 14, 34, '2025-10-02 11:42:55', '2025-10-02 11:42:55'),
(564, 'Tommy Hilfiger Women\'s Watch 1782200', 'tommy-hilfiger-womens-watch-1782200', 'Tommy Hilfiger Women\'s Watch 1782200', 'Tommy Hilfiger Women\'s Watch 1782200', 2399.00, 2290.00, 'Tommy Hilfiger Women\'s Watch 1782200', 'instock', 0, 12, '1759405473.jpg', '17594054730.jpg', 14, 34, '2025-10-02 11:44:33', '2025-10-02 11:44:33'),
(565, 'Tommy Hilfiger Women\'s Watch 1781980', 'tommy-hilfiger-womens-watch-1781980', 'Tommy Hilfiger Women\'s Watch 1781980', 'Tommy Hilfiger Women\'s Watch 1781980', 2499.00, 2200.00, 'Tommy Hilfiger Women\'s Watch 1781980', 'instock', 0, 12, '1759405524.jpg', '17594055240.jpg', 14, 34, '2025-10-02 11:45:24', '2025-10-02 11:45:24'),
(566, 'Montre Femme Tommy Hilfiger 1782540', 'montre-femme-tommy-hilfiger-1782540', 'Montre Femme Tommy Hilfiger 1782540', 'Montre Femme Tommy Hilfiger 1782540', 2299.00, 2100.00, 'Montre Femme Tommy Hilfiger 1782540', 'instock', 0, 12, '1759405579.jpg', '17594055790.jpg', 14, 34, '2025-10-02 11:46:19', '2025-10-02 11:46:19'),
(567, 'Tommy Hilfiger Women\'s Watch 1782340', 'tommy-hilfiger-womens-watch-1782340', 'Tommy Hilfiger Women\'s Watch 1782340', 'Tommy Hilfiger Women\'s Watch 1782340', 2399.00, 2190.00, 'Tommy Hilfiger Women\'s Watch 1782340', 'instock', 0, 12, '1759405692.jpg', '17594056920.jpg', 14, 34, '2025-10-02 11:48:12', '2025-10-02 11:48:12'),
(568, 'Tommy Hilfiger Women\'s Watch Hilfiger 1781658', 'tommy-hilfiger-womens-watch-hilfiger-1781658', 'Tommy Hilfiger Women\'s Watch Hilfiger 1781658', 'Tommy Hilfiger Women\'s Watch Hilfiger 1781658', 2399.00, 1990.00, 'Tommy Hilfiger Women\'s Watch Hilfiger 1781658', 'instock', 0, 12, '1759405787.jpg', '17594057870.jpg', 14, 34, '2025-10-02 11:49:47', '2025-10-02 11:49:47'),
(569, 'Tommy Hilfiger Women\'s Watch 1782474', 'tommy-hilfiger-womens-watch-1782474', 'Tommy Hilfiger Women\'s Watch 1782474', 'Tommy Hilfiger Women\'s Watch 1782474', 2730.00, 2350.00, 'Tommy Hilfiger Women\'s Watch 1782474', 'instock', 0, 12, '1759405883.jpg', '17594058830.jpg', 14, 34, '2025-10-02 11:51:23', '2025-10-02 11:51:23'),
(570, 'Tommy Hilfiger Women\'s Watch 1781743', 'tommy-hilfiger-womens-watch-1781743', 'Tommy Hilfiger Women\'s Watch 1781743', 'Tommy Hilfiger Women\'s Watch 1781743', 3100.00, 2550.00, 'Tommy Hilfiger Women\'s Watch 1781743', 'instock', 0, 12, '1759405946.jpg', '17594059460.jpg', 14, 34, '2025-10-02 11:52:26', '2025-10-02 11:52:26'),
(571, 'Tommy Hilfiger Women\'s Watch 1782210', 'tommy-hilfiger-womens-watch-1782210', 'Tommy Hilfiger Women\'s Watch 1782210', 'Tommy Hilfiger Women\'s Watch 1782210', 1999.00, 1800.00, 'Tommy Hilfiger Women\'s Watch 1782210', 'instock', 0, 12, '1759406032.jpg', '17594060320.jpg', 14, 34, '2025-10-02 11:53:52', '2025-10-02 11:53:52'),
(572, 'Tommy Hilfiger Women\'s Watch 1781741', 'tommy-hilfiger-womens-watch-1781741', 'Tommy Hilfiger Women\'s Watch 1781741', 'Tommy Hilfiger Women\'s Watch 1781741', 2800.00, 2500.00, 'Tommy Hilfiger Women\'s Watch 1781741', 'instock', 0, 12, '1759406085.jpg', '17594060850.jpg', 14, 34, '2025-10-02 11:54:45', '2025-10-02 11:54:45'),
(573, 'Tommy Hilfiger Women\'s Watch 1782390', 'tommy-hilfiger-womens-watch-1782390', 'Tommy Hilfiger Women\'s Watch 1782390', 'Tommy Hilfiger Women\'s Watch 1782390', 2750.00, 2350.00, 'Tommy Hilfiger Women\'s Watch 1782390', 'instock', 0, 12, '1759406179.jpg', '17594061790.jpg', 14, 34, '2025-10-02 11:56:19', '2025-10-02 11:56:19'),
(574, 'Casio La690wgb-1df Women\'s Watch', 'casio-la690wgb-1df-womens-watch', 'Casio La690wgb-1df Women\'s Watch', 'Casio La690wgb-1df Women\'s Watch', 1890.00, 899.00, 'wwr', 'instock', 0, 11, '1759406236.jpg', '17594062360.jpg', 14, 15, '2025-10-02 11:57:16', '2025-10-02 11:57:16'),
(575, 'Tommy Hilfiger Women\'s Watch 1782217', 'tommy-hilfiger-womens-watch-1782217', 'Tommy Hilfiger Women\'s Watch 1782217', 'Tommy Hilfiger Women\'s Watch 1782217', 2100.00, 1950.00, 'Tommy Hilfiger Women\'s Watch 1782217', 'instock', 0, 12, '1759406261.jpg', '17594062610.jpg', 14, 34, '2025-10-02 11:57:41', '2025-10-02 11:57:41'),
(576, 'Casio Ltp-1128g-9ardf Women\'s Watch', 'casio-ltp-1128g-9ardf-womens-watch', 'Casio Ltp-1128g-9ardf Women\'s Watch', 'Casio Ltp-1128g-9ardf Women\'s Watch', 1890.00, 899.00, 'q2', 'instock', 0, 13, '1759406324.jpg', '17594063240.jpg', 14, 15, '2025-10-02 11:58:44', '2025-10-02 11:58:44'),
(577, 'Casio Ltp-1129g-7ardf Women\'s Watch', 'casio-ltp-1129g-7ardf-womens-watch', 'Casio Ltp-1129g-7ardf Women\'s Watch', 'Casio Ltp-1129g-7ardf Women\'s Watch', 1980.00, 899.00, 'q3', 'instock', 0, 12, '1759406438.jpg', '17594064380.jpg', 14, 15, '2025-10-02 12:00:38', '2025-10-02 12:00:38'),
(578, 'Tommy Hilfiger Women\'s Watch 1782438', 'tommy-hilfiger-womens-watch-1782438', 'Tommy Hilfiger Women\'s Watch 1782438', 'Tommy Hilfiger Women\'s Watch 1782438', 1899.00, 1550.00, 'Tommy Hilfiger Women\'s Watch 1782438', 'instock', 0, 12, '1759406450.jpg', '17594064500.jpg', 14, 34, '2025-10-02 12:00:50', '2025-10-02 12:00:50'),
(579, 'Tommy Hilfiger Women\'s Watch 1782399', 'tommy-hilfiger-womens-watch-1782399', 'Tommy Hilfiger Women\'s Watch 1782399', 'Tommy Hilfiger Women\'s Watch 1782399', 1999.00, 1800.00, 'Tommy Hilfiger Women\'s Watch 1782399', 'instock', 0, 12, '1759406570.jpg', '17594065700.jpg', 14, 34, '2025-10-02 12:02:50', '2025-10-02 12:02:50'),
(580, 'Tommy Hilfiger Women\'s Watch 1782433', 'tommy-hilfiger-womens-watch-1782433', 'Tommy Hilfiger Women\'s Watch 1782433', 'Tommy Hilfiger Women\'s Watch 1782433', 1899.00, 1700.00, 'Tommy Hilfiger Women\'s Watch 1782433', 'instock', 0, 12, '1759406667.jpg', '17594066670.jpg', 14, 34, '2025-10-02 12:04:27', '2025-10-02 12:04:27'),
(581, 'Tommy Hilfiger Women\'s Watch 1782391', 'tommy-hilfiger-womens-watch-1782391', 'Tommy Hilfiger Women\'s Watch 1782391', 'Tommy Hilfiger Women\'s Watch 1782391', 2550.00, 2350.00, 'Tommy Hilfiger Women\'s Watch 1782391', 'instock', 0, 12, '1759406722.jpg', '17594067230.jpg', 14, 34, '2025-10-02 12:05:23', '2025-10-02 12:05:23'),
(582, 'Casio Ltp-1183g-7adf Women\'s Watch', 'casio-ltp-1183g-7adf-womens-watch', 'Casio Ltp-1183g-7adf Women\'s Watch', 'Casio Ltp-1183g-7adf Women\'s Watch', 1850.00, 849.00, 'q5', 'instock', 0, 12, '1759406741.jpg', '17594067410.jpg', 14, 15, '2025-10-02 12:05:41', '2025-10-02 12:05:41'),
(583, 'Tommy Hilfiger Women\'s Watch 1782338', 'tommy-hilfiger-womens-watch-1782338', 'Tommy Hilfiger Women\'s Watch 1782338', 'Tommy Hilfiger Women\'s Watch 1782338', 1899.00, 1750.00, 'Tommy Hilfiger Women\'s Watch 1782338', 'instock', 0, 12, '1759406783.jpg', '17594067830.jpg', 14, 34, '2025-10-02 12:06:23', '2025-10-02 12:06:23'),
(584, 'Tommy Hilfiger Women\'s Watch 1782237', 'tommy-hilfiger-womens-watch-1782237', 'Tommy Hilfiger Women\'s Watch 1782237', 'Tommy Hilfiger Women\'s Watch 1782237', 2430.00, 2200.00, 'Tommy Hilfiger Women\'s Watch 1782237', 'instock', 0, 12, '1759406837.jpg', '17594068370.jpg', 14, 34, '2025-10-02 12:07:17', '2025-10-02 12:07:17'),
(585, 'Tommy Hilfiger Women\'s Watch 1782213', 'tommy-hilfiger-womens-watch-1782213', 'Tommy Hilfiger Women\'s Watch 1782213', 'Tommy Hilfiger Women\'s Watch 1782213', 1899.00, 1700.00, 'Tommy Hilfiger Women\'s Watch 1782213', 'instock', 0, 12, '1759406957.jpg', '17594069570.jpg', 14, 34, '2025-10-02 12:09:17', '2025-10-02 12:09:17'),
(586, 'Tommy Hilfiger Women\'s Watch 1782429', 'tommy-hilfiger-womens-watch-1782429', 'Tommy Hilfiger Women\'s Watch 1782429', 'Tommy Hilfiger Women\'s Watch 1782429', 1999.00, 1550.00, 'Tommy Hilfiger Women\'s Watch 1782429', 'instock', 0, 12, '1759407020.jpg', '17594070200.jpg', 14, 34, '2025-10-02 12:10:20', '2025-10-02 12:10:20'),
(587, 'Casio Ltp-1302dd-4a1vdf Women\'s Watch', 'casio-ltp-1302dd-4a1vdf-womens-watch', 'Casio Ltp-1302dd-4a1vdf Women\'s Watch', 'Casio Ltp-1302dd-4a1vdf Women\'s Watch', 1988.00, 899.00, 'q7', 'instock', 0, 11, '1759407106.jpg', '17594071060.jpg', 14, 15, '2025-10-02 12:11:46', '2025-10-02 12:11:46'),
(588, 'Tommy Hilfiger Women\'s Watch 1782430', 'tommy-hilfiger-womens-watch-1782430', 'Tommy Hilfiger Women\'s Watch 1782430', 'Tommy Hilfiger Women\'s Watch 1782430', 1900.00, 1700.00, 'Tommy Hilfiger Women\'s Watch 1782430', 'instock', 0, 12, '1759407212.jpg', '17594072120.jpg', 14, 34, '2025-10-02 12:13:32', '2025-10-02 12:13:32'),
(589, 'Tommy Hilfiger Women\'s Watch 1782410', 'tommy-hilfiger-womens-watch-1782410', 'Tommy Hilfiger Women\'s Watch 1782410', 'Tommy Hilfiger Women\'s Watch 1782410', 1499.00, 1300.00, 'Tommy Hilfiger Women\'s Watch 1782410', 'instock', 0, 12, '1759407264.jpg', '17594072640.jpg', 14, 34, '2025-10-02 12:14:24', '2025-10-02 12:14:24'),
(590, 'Tommy Hilfiger Women\'s Watch 1782163', 'tommy-hilfiger-womens-watch-1782163', 'Tommy Hilfiger Women\'s Watch 1782163', 'Tommy Hilfiger Women\'s Watch 1782163', 1899.00, 1700.00, 'Tommy Hilfiger Women\'s Watch 1782163', 'instock', 0, 12, '1759407328.jpg', '17594073280.jpg', 14, 34, '2025-10-02 12:15:28', '2025-10-02 12:15:28'),
(591, 'Tommy Hilfiger Women\'s Watch 1782220', 'tommy-hilfiger-womens-watch-1782220', 'Tommy Hilfiger Women\'s Watch 1782220', 'Tommy Hilfiger Women\'s Watch 1782220', 2399.00, 2100.00, 'Tommy Hilfiger Women\'s Watch 1782220', 'instock', 0, 12, '1759407389.jpg', '17594073890.jpg', 14, 34, '2025-10-02 12:16:29', '2025-10-02 12:16:29'),
(592, 'Casio Ltp-1302dd-4a2vdf Women\'s Watch', 'casio-ltp-1302dd-4a2vdf-womens-watch', 'Casio Ltp-1302dd-4a2vdf Women\'s Watch', 'Casio Ltp-1302dd-4a2vdf Women\'s Watch', 1899.00, 899.00, 'q8', 'instock', 0, 15, '1759407424.jpg', '17594074240.jpg', 14, 15, '2025-10-02 12:17:04', '2025-10-02 12:17:04'),
(593, 'Tommy Hilfiger Women\'s Watch 1782459', 'tommy-hilfiger-womens-watch-1782459', 'Tommy Hilfiger Women\'s Watch 1782459', 'Tommy Hilfiger Women\'s Watch 1782459', 2600.00, 2300.00, 'Tommy Hilfiger Women\'s Watch 1782459', 'instock', 0, 12, '1759407454.jpg', '17594074540.jpg', 14, 34, '2025-10-02 12:17:34', '2025-10-02 12:17:34'),
(594, 'Tommy Hilfiger Women\'s Watch 1781659', 'tommy-hilfiger-womens-watch-1781659', 'Tommy Hilfiger Women\'s Watch 1781659', 'Tommy Hilfiger Women\'s Watch 1781659', 1999.00, 1850.00, 'Tommy Hilfiger Women\'s Watch 1781659', 'instock', 0, 12, '1759407585.jpg', '17594075850.jpeg', 14, 34, '2025-10-02 12:19:45', '2025-10-02 12:19:45'),
(595, 'Tommy Hilfiger Women\'s Watch 1782418', 'tommy-hilfiger-womens-watch-1782418', 'Tommy Hilfiger Women\'s Watch 1782418', 'Tommy Hilfiger Women\'s Watch 1782418', 2750.00, 2350.00, 'Tommy Hilfiger Women\'s Watch 1782418', 'instock', 0, 12, '1759407631.jpg', '17594076310.jpg', 14, 34, '2025-10-02 12:20:31', '2025-10-02 12:20:31'),
(596, 'Tommy Hilfiger Women\'s Watch 1782485', 'tommy-hilfiger-womens-watch-1782485', 'Tommy Hilfiger Women\'s Watch 1782485', 'Tommy Hilfiger Women\'s Watch 1782485', 2730.00, 2350.00, 'Tommy Hilfiger Women\'s Watch 1782485', 'instock', 0, 12, '1759407683.jpg', '17594076830.jpg', 14, 34, '2025-10-02 12:21:24', '2025-10-02 12:21:24'),
(597, 'Casio Ltp-2024vmg-3cdr Women\'s Watch', 'casio-ltp-2024vmg-3cdr-womens-watch', 'Casio Ltp-2024vmg-3cdr Women\'s Watch', 'Casio Ltp-2024vmg-3cdr Women\'s Watch', 2798.00, 1499.00, 'a1', 'instock', 0, 12, '1759407709.jpg', '17594077090.jpg', 14, 15, '2025-10-02 12:21:49', '2025-10-02 12:21:49'),
(598, 'Tommy Hilfiger Women\'s Watch 1782405', 'tommy-hilfiger-womens-watch-1782405', 'Tommy Hilfiger Women\'s Watch 1782405', 'Tommy Hilfiger Women\'s Watch 1782405', 2559.00, 2250.00, 'Tommy Hilfiger Women\'s Watch 1782405', 'instock', 0, 12, '1759407747.jpg', '17594077470.jpg', 14, 34, '2025-10-02 12:22:27', '2025-10-02 12:22:27'),
(599, 'Tommy Hilfiger Women\'s Watch 1782389', 'tommy-hilfiger-womens-watch-1782389', 'Tommy Hilfiger Women\'s Watch 1782389', 'Tommy Hilfiger Women\'s Watch 1782389', 2300.00, 1950.00, 'Tommy Hilfiger Women\'s Watch 1782389', 'instock', 0, 12, '1759407802.jpg', '17594078020.jpg', 14, 34, '2025-10-02 12:23:22', '2025-10-02 12:23:22'),
(600, 'Tissot Women\'s & Men\'s Watch T102102105100', 'tissot-womens-mens-watch-t102102105100', 'Tissot Women\'s & Men\'s Watch T1202102105100', 'Tissot Women\'s & Men\'s Watch T1202102105100', 5500.00, 5050.00, 'Tissot Women\'s & Men\'s Watch T122102105100', 'instock', 0, 12, '1759407953.jpg', '17594079530.jpg', 14, 35, '2025-10-02 12:25:53', '2025-10-02 12:29:52'),
(601, 'Tissot Women\'s Watch T0722101111800', 'tissot-womens-watch-t0722101111800', 'Tissot Women\'s Watch T0722101111800', 'Tissot Women\'s Watch T0722101111800', 4899.00, 4450.00, 'Tissot Women\'s Watch T0722101111800', 'instock', 0, 12, '1759408025.jpg', '17594080250.jpg', 14, 35, '2025-10-02 12:27:05', '2025-10-02 12:30:03'),
(602, 'Tissot Women\'s Watch T0352101101100', 'tissot-womens-watch-t0352101101100', 'Tissot Women\'s Watch T0352101101100', 'Tissot Women\'s Watch T0352101101100', 4800.00, 4400.00, 'Tissot Women\'s Watch T0352101101100', 'instock', 0, 12, '1759408091.jpg', '17594080910.jpg', 14, 35, '2025-10-02 12:28:11', '2025-10-02 12:30:19'),
(603, 'Tissot Women\'s Watch T1320101106100', 'tissot-womens-watch-t1320101106100', 'Tissot Women\'s Watch T1320101106100', 'Tissot Women\'s Watch T1320101106100', 4889.00, 4650.00, 'Tissot Women\'s Watch T1320101106100', 'instock', 0, 12, '1759408161.jpg', '17594081610.jpg', 14, 35, '2025-10-02 12:29:21', '2025-10-02 12:29:21'),
(604, 'Tissot Women\'s Watch T1222231103300', 'tissot-womens-watch-t1222231103300', 'Tissot Women\'s Watch T1222231103300', 'Tissot Women\'s Watch T1222231103300', 4899.00, 4650.00, 'Tissot Women\'s Watch T1222231103300', 'instock', 0, 12, '1759408279.jpg', '17594082790.jpg', 14, 35, '2025-10-02 12:31:19', '2025-10-02 12:31:19'),
(605, 'Tissot Women\'s Watch T1372101108100', 'tissot-womens-watch-t1372101108100', 'Tissot Women\'s Watch T1372101108100', 'Tissot Women\'s Watch T1372101108100', 4999.00, 4450.00, 'Tissot Women\'s Watch T1372101108100', 'instock', 0, 12, '1759408343.jpg', '17594083430.jpg', 14, 35, '2025-10-02 12:32:23', '2025-10-02 12:32:23'),
(606, 'Tissot Women\'s Watch T1222101603300', 'tissot-womens-watch-t1222101603300', 'Tissot Women\'s Watch T1222101603300', 'Tissot Women\'s Watch T1222101603300', 4199.00, 3950.00, 'Tissot Women\'s Watch T1222101603300', 'instock', 0, 12, '1759408393.jpg', '17594083930.jpg', 14, 35, '2025-10-02 12:33:13', '2025-10-02 12:33:13'),
(607, 'Tissot Women\'s Watch T1222072203600', 'tissot-womens-watch-t1222072203600', 'Tissot Women\'s Watch T1222072203600', 'Tissot Women\'s Watch T1222072203600', 10789.00, 10600.00, 'Tissot Women\'s Watch T1222072203600', 'instock', 0, 12, '1759408449.jpg', '17594084490.jpg', 14, 35, '2025-10-02 12:34:09', '2025-10-02 12:34:09'),
(608, 'Tissot Women\'s Watch T0632093603800', 'tissot-womens-watch-t0632093603800', 'Tissot Women\'s Watch T0632093603800', 'Tissot Women\'s Watch T0632093603800', 4800.00, 4400.00, 'Tissot Women\'s Watch T0632093603800', 'instock', 0, 12, '1759408506.jpg', '17594085060.jpg', 14, 35, '2025-10-02 12:35:06', '2025-10-02 12:35:06'),
(609, 'Tissot Women\'s Watch T1019102206100', 'tissot-womens-watch-t1019102206100', 'Tissot Women\'s Watch T1019102206100', 'Tissot Women\'s Watch T1019102206100', 4999.00, 4750.00, 'Tissot Women\'s Watch T1019102206100', 'instock', 0, 12, '1759408563.jpg', '17594085630.jpg', 14, 35, '2025-10-02 12:36:03', '2025-10-02 12:36:03'),
(610, 'Tissot Women\'s Watch T1019172211600', 'tissot-womens-watch-t1019172211600', 'Tissot Women\'s Watch T1019172211600', 'Tissot Women\'s Watch T1019172211600', 7600.00, 7200.00, 'Tissot Women\'s Watch T1019172211600', 'instock', 0, 12, '1759408632.jpg', '17594086330.jpg', 14, 35, '2025-10-02 12:37:13', '2025-10-02 12:37:13'),
(611, 'Tissot Women\'s Watch T1292102201300', 'tissot-womens-watch-t1292102201300', 'Tissot Women\'s Watch T1292102201300', 'Tissot Women\'s Watch T1292102201300', 3988.00, 3650.00, 'Tissot Women\'s Watch T1292102201300', 'instock', 0, 12, '1759408692.jpg', '17594086920.jpg', 14, 35, '2025-10-02 12:38:12', '2025-10-02 13:03:35'),
(612, 'Tissot Women\'s Watch T0852102201300', 'tissot-womens-watch-t0852102201300', 'Tissot Women\'s Watch T0852102201300', 'Tissot Women\'s Watch T0852102201300', 4899.00, 4450.00, 'Tissot Women\'s Watch T0852102201300', 'instock', 0, 12, '1759408754.jpg', '17594087550.jpg', 14, 35, '2025-10-02 12:39:15', '2025-10-02 12:39:15'),
(613, 'Tissot Women\'s Watch T1262073601300', 'tissot-womens-watch-t1262073601300', 'Tissot Women\'s Watch T1262073601300', 'Tissot Women\'s Watch T1262073601300', 8900.00, 8500.00, 'Tissot Women\'s Watch T1262073601300', 'instock', 0, 12, '1759408816.png', '17594088160.jpg', 14, 35, '2025-10-02 12:40:16', '2025-10-02 12:40:16'),
(614, 'Tissot Women\'s Watch T0632102203701', 'tissot-womens-watch-t0632102203701', 'Tissot Women\'s Watch T0632102203701', 'Tissot Women\'s Watch T0632102203701', 4880.00, 4450.00, 'Tissot Women\'s Watch T0632102203701', 'instock', 0, 12, '1759408876.jpg', '17594088760.jpg', 14, 35, '2025-10-02 12:41:16', '2025-10-02 12:41:16'),
(615, 'Tissot Women\'s Watch T1260102201301', 'tissot-womens-watch-t1260102201301', 'Tissot Women\'s Watch T1260102201301', 'Tissot Women\'s Watch T1260102201301', 5890.00, 5450.00, 'Tissot Women\'s Watch T1260102201301', 'instock', 0, 12, '1759408963.jpg', '17594089630.jpg', 14, 35, '2025-10-02 12:42:43', '2025-10-02 12:42:43'),
(616, 'Tissot Carson Premium Women\'s Watch T1222102203301', 'tissot-carson-premium-womens-watch-t1222102203301', 'Tissot Carson Premium Women\'s Watch T1222102203301', 'Tissot Carson Premium Women\'s Watch T1222102203301', 5300.00, 4950.00, 'Tissot Carson Premium Women\'s Watch T1222102203301', 'instock', 0, 12, '1759409025.jpg', '17594090250.jpg', 14, 35, '2025-10-02 12:43:45', '2025-10-02 12:43:45'),
(617, 'Tissot T-wave Women\'s Watch T1122102211301', 'tissot-t-wave-womens-watch-t1122102211301', 'Tissot T-wave Women\'s Watch T1122102211301', 'Tissot T-wave Women\'s Watch T1122102211301', 5200.00, 4990.00, 'Tissot T-wave Women\'s Watch T1122102211301', 'instock', 0, 12, '1759410104.jpg', '17594101040.jpg', 14, 35, '2025-10-02 13:01:44', '2025-10-02 13:01:44'),
(618, 'Tissot Diamond Sport Chic Women\'s Watch T1019102211600', 'tissot-diamond-sport-chic-womens-watch-t1019102211600', 'Tissot Diamond Sport Chic Women\'s Watch T1019102211600', 'Tissot Diamond Sport Chic Women\'s Watch T1019102211600', 6660.00, 6150.00, 'Tissot Diamond Sport Chic Women\'s Watch T1019102211600', 'instock', 0, 12, '1759410193.jpg', '17594101930.jpg', 14, 35, '2025-10-02 13:03:13', '2025-10-02 13:03:13'),
(619, 'Tissot Le Locle Automatic Women\'s Watch T41218316', 'tissot-le-locle-automatic-womens-watch-t41218316', 'Tissot Le Locle Automatic Women\'s Watch T41218316', 'Tissot Le Locle Automatic Women\'s Watch T41218316', 11099.00, 10900.00, 'Tissot Le Locle Automatic Women\'s Watch T41218316', 'instock', 0, 12, '1759410308.jpg', '17594103080.jpg', 14, 35, '2025-10-02 13:05:08', '2025-10-02 13:05:08'),
(620, 'Tissot Carson Women\'s Watch T0852101101100', 'tissot-carson-womens-watch-t0852101101100', 'Tissot Carson Women\'s Watch T0852101101100', 'Tissot Carson Women\'s Watch T0852101101100', 3999.00, 3790.00, 'Tissot Carson Women\'s Watch T0852101101100', 'instock', 0, 12, '1759410378.jpg', '17594103780.jpg', 14, 35, '2025-10-02 13:06:18', '2025-10-02 13:06:18'),
(621, 'Tissot Couturier Women\'s Watch T0352101105101', 'tissot-couturier-womens-watch-t0352101105101', 'Tissot Couturier Women\'s Watch T0352101105101', 'Tissot Couturier Women\'s Watch T0352101105101', 3899.00, 3660.00, 'Tissot Couturier Women\'s Watch T0352101105101', 'instock', 0, 12, '1759410442.jpg', '17594104420.jpg', 14, 35, '2025-10-02 13:07:22', '2025-10-02 13:07:22'),
(622, 'Tissot Flamingo Women\'s Watch T0942102211101', 'tissot-flamingo-womens-watch-t0942102211101', 'Tissot Flamingo Women\'s Watch T0942102211101', 'Tissot Flamingo Women\'s Watch T0942102211101', 4899.00, 4490.00, 'Tissot Flamingo Women\'s Watch T0942102211101', 'instock', 0, 12, '1759410513.jpg', '17594105130.jpg', 14, 35, '2025-10-02 13:08:33', '2025-10-02 13:08:33'),
(623, 'Tissot Pr 100 Women\'s Watch T1012102203100', 'tissot-pr-100-womens-watch-t1012102203100', 'Tissot Pr 100 Women\'s Watch T1012102203100', 'Tissot Pr 100 Women\'s Watch T1012102203100', 3999.00, 3690.00, 'Tissot Pr 100 Women\'s Watch T1012102203100', 'instock', 0, 12, '1759410582.jpg', '17594105820.jpg', 14, 35, '2025-10-02 13:09:43', '2025-10-02 13:09:43'),
(624, 'Tissot T-wave Diamond Women\'s Watch T1122103311100', 'tissot-t-wave-diamond-womens-watch-t1122103311100', 'Tissot T-wave Diamond Women\'s Watch T1122103311100', 'Tissot T-wave Diamond Women\'s Watch T1122103311100', 8299.00, 7950.00, 'Tissot T-wave Diamond Women\'s Watch T1122103311100', 'instock', 0, 12, '1759410658.jpg', '17594106580.jpg', 14, 35, '2025-10-02 13:10:58', '2025-10-02 13:10:58'),
(625, 'Michael Kors Garner MK6431 Women\'s Watch', 'michael-kors-garner-mk6431-womens-watch', 'Michael Kors Garner MK6431 Women\'s Watch', 'Michael Kors Garner MK6431 Women\'s Watch', 1999.00, 1800.00, 'Michael Kors Garner MK6431 Women\'s Watch', 'instock', 0, 12, '1759410796.jpg', '17594107960.jpg', 14, 27, '2025-10-02 13:13:16', '2025-10-02 13:13:16'),
(626, 'Michael Kors Runway Slim Women\'s Watch', 'michael-kors-runway-slim-womens-watch', 'Michael Kors Runway Slim Women\'s Watch', 'Michael Kors Runway Slim Women\'s Watch', 2199.00, 1890.00, 'Michael Kors Runway Slim Women\'s Watch', 'instock', 0, 12, '1759410864.jpg', '17594108640.jpg', 14, 27, '2025-10-02 13:14:24', '2025-10-02 13:14:24'),
(627, 'Michael Kors Mini Darci Women\'s Watch', 'michael-kors-mini-darci-womens-watch', 'Michael Kors Mini Darci Women\'s Watch', 'Michael Kors Mini Darci Women\'s Watch', 2399.00, 2190.00, 'Michael Kors Mini Darci Women\'s Watch', 'instock', 0, 12, '1759410921.jpg', '17594109210.jpg', 14, 27, '2025-10-02 13:15:21', '2025-10-02 13:15:21'),
(628, 'Michael Kors Mk3369 Women\'s Watch', 'michael-kors-mk3369-womens-watch', 'Michael Kors Mk3369 Women\'s Watch', 'Michael Kors Mk3369 Women\'s Watch', 1699.00, 1499.00, 'Michael Kors Mk3369 Women\'s Watch', 'instock', 0, 12, '1759411004.jpg', '17594110040.jpg', 14, 27, '2025-10-02 13:16:44', '2025-10-02 13:16:44'),
(629, 'Michael Kors Mk3442 Women\'s Watch', 'michael-kors-mk3442-womens-watch', 'Michael Kors Mk3442 Women\'s Watch', 'Michael Kors Mk3442 Women\'s Watch', 1999.00, 1790.00, 'Michael Kors Mk3442 Women\'s Watch', 'instock', 0, 12, '1759411074.jpg', '17594110740.jpg', 14, 27, '2025-10-02 13:17:54', '2025-10-02 13:17:54'),
(630, 'Michael Kors Kerry Mk3480 Women\'s Watch', 'michael-kors-kerry-mk3480-womens-watch', 'Michael Kors Kerry Mk3480 Women\'s Watch', 'Michael Kors Kerry Mk3480 Women\'s Watch', 2299.00, 1990.00, 'Michael Kors Kerry Mk3480 Women\'s Watch', 'instock', 0, 12, '1759411137.jpg', '17594111370.jpg', 14, 27, '2025-10-02 13:18:57', '2025-10-02 13:18:57'),
(631, 'Michael Kors Mk5798 Women\'s Watch', 'michael-kors-mk5798-womens-watch', 'Michael Kors Mk5798 Women\'s Watch', 'Michael Kors Mk5798 Women\'s Watch', 2999.00, 2790.00, 'Michael Kors Mk5798 Women\'s Watch', 'instock', 0, 12, '1759411218.jpg', '17594112180.jpg', 14, 27, '2025-10-02 13:20:18', '2025-10-02 13:20:18'),
(632, 'Michael Kors Mk5688 Women\'s Watch', 'michael-kors-mk5688-womens-watch', 'Michael Kors Mk5688 Women\'s Watch', 'Michael Kors Mk5688 Women\'s Watch', 2299.00, 2090.00, 'Michael Kors Mk5688 Women\'s Watch', 'instock', 0, 12, '1759411341.jpg', '17594113420.jpg', 14, 27, '2025-10-02 13:22:22', '2025-10-02 13:22:22'),
(633, 'Michael Kors Mk5616 Women\'s Watch', 'michael-kors-mk5616-womens-watch', 'Michael Kors Mk5616 Women\'s Watch', 'Michael Kors Mk5616 Women\'s Watch', 2399.00, 2090.00, 'Michael Kors Mk5616 Women\'s Watch', 'instock', 0, 12, '1759412104.jpg', '17594121040.jpg', 14, 27, '2025-10-02 13:35:04', '2025-10-02 13:35:04'),
(634, 'Michael Kors Mk5612 Women\'s Watch', 'michael-kors-mk5612-womens-watch', 'Michael Kors Mk5612 Women\'s Watch', 'Michael Kors Mk5612 Women\'s Watch', 2199.00, 1990.00, 'Michael Kors Mk5612 Women\'s Watch', 'instock', 0, 12, '1759412168.jpg', '17594121680.jpg', 14, 27, '2025-10-02 13:36:08', '2025-10-02 13:36:08'),
(635, 'Michael Kors Mk5057 Women\'s Watch', 'michael-kors-mk5057-womens-watch', 'Michael Kors Mk5057 Women\'s Watch', 'Michael Kors Mk5057 Women\'s Watch', 2789.00, 2450.00, 'Michael Kors Mk5057 Women\'s Watch', 'instock', 0, 11, '1759412263.jpg', '17594122630.jpg', 14, 27, '2025-10-02 13:37:43', '2025-10-02 13:37:43'),
(636, 'Michael Kors Mk5020 Women\'s Watch', 'michael-kors-mk5020-womens-watch', 'Michael Kors Mk5020 Women\'s Watch', 'Michael Kors Mk5020 Women\'s Watch', 2199.00, 1990.00, 'Michael Kors Mk5020 Women\'s Watch', 'instock', 0, 12, '1759412339.jpg', '17594123390.jpg', 14, 27, '2025-10-02 13:38:59', '2025-10-02 13:38:59'),
(637, 'Michael Kors Mk3755 Women\'s Watch', 'michael-kors-mk3755-womens-watch', 'Michael Kors Mk3755 Women\'s Watch', 'Michael Kors Mk3755 Women\'s Watch', 2999.00, 2800.00, 'Michael Kors Mk3755 Women\'s Watch', 'instock', 0, 12, '1759412404.jpg', '17594124040.jpg', 14, 27, '2025-10-02 13:40:04', '2025-10-02 13:40:04'),
(638, 'Michael Kors Mk5569 Women\'s Watch', 'michael-kors-mk5569-womens-watch', 'Michael Kors Mk5569 Women\'s Watch', 'Michael Kors Mk5569 Women\'s Watch', 2999.00, 2690.00, 'Michael Kors Mk5569 Women\'s Watch', 'instock', 0, 12, '1759412466.jpg', '17594124660.jpg', 14, 27, '2025-10-02 13:41:06', '2025-10-02 13:41:06'),
(639, 'Michael Kors Mk5555 Women\'s Watch', 'michael-kors-mk5555-womens-watch', 'Michael Kors Mk5555 Women\'s Watch', 'Michael Kors Mk5555 Women\'s Watch', 2870.00, 2500.00, 'Michael Kors Mk5555 Women\'s Watch', 'instock', 0, 12, '1759416423.jpg', '17594164230.jpg', 14, 27, '2025-10-02 14:47:03', '2025-10-02 14:47:03'),
(640, 'Michael Kors Mini Darci Mk3366 Women\'s Watch', 'michael-kors-mini-darci-mk3366-womens-watch', 'Michael Kors Mini Darci Mk3366 Women\'s Watch', 'Michael Kors Mini Darci Mk3366 Women\'s Watch', 2890.00, 2450.00, 'Michael Kors Mini Darci Mk3366 Women\'s Watch', 'instock', 0, 12, '1759416510.jpg', '17594165100.jpg', 14, 27, '2025-10-02 14:48:30', '2025-10-02 14:48:30'),
(641, 'Michael Kors Mk5676 Women\'s Watch', 'michael-kors-mk5676-womens-watch', 'Michael Kors Mk5676 Women\'s Watch', 'Michael Kors Mk5676 Women\'s Watch', 2799.00, 2490.00, 'Michael Kors Mk5676 Women\'s Watch', 'instock', 0, 12, '1759416725.jpg', '17594167250.jpg', 14, 27, '2025-10-02 14:52:05', '2025-10-02 14:52:05'),
(642, 'Michael Kors Mk6077 Women\'s Watch', 'michael-kors-mk6077-womens-watch', 'Michael Kors Mk6077 Women\'s Watch', 'Michael Kors Mk6077 Women\'s Watch', 2990.00, 2390.00, 'Michael Kors Mk6077 Women\'s Watch', 'instock', 0, 12, '1759416865.jpg', '17594168650.jpg', 14, 27, '2025-10-02 14:54:26', '2025-10-02 14:54:26'),
(643, 'Michael Kors Mk6378 Women\'s Watch', 'michael-kors-mk6378-womens-watch', 'Michael Kors Mk6378 Women\'s Watch', 'Michael Kors Mk6378 Women\'s Watch', 1999.00, 1790.00, 'Michael Kors Mk6378 Women\'s Watch', 'instock', 0, 12, '1759416947.jpg', '17594169470.jpg', 14, 27, '2025-10-02 14:55:47', '2025-10-02 14:55:47'),
(644, 'Michael Kors Sawyer Navy Mk6224 Women\'s Watch', 'michael-kors-sawyer-navy-mk6224-womens-watch', 'Michael Kors Sawyer Navy Mk6224 Women\'s Watch', 'Michael Kors Sawyer Navy Mk6224 Women\'s Watch', 2690.00, 2390.00, 'Michael Kors Sawyer Navy Mk6224 Women\'s Watch', 'instock', 0, 21, '1759417016.jpg', '17594170160.jpg', 14, 27, '2025-10-02 14:56:56', '2025-10-02 14:56:56'),
(645, 'Michael Kors Mk6107 Women\'s Watch', 'michael-kors-mk6107-womens-watch', 'Michael Kors Mk6107 Women\'s Watch', 'Michael Kors Mk6107 Women\'s Watch', 2199.00, 1890.00, 'Michael Kors Mk6107 Women\'s Watch', 'instock', 0, 12, '1759417151.jpg', '17594171510.jpg', 14, 27, '2025-10-02 14:59:11', '2025-10-02 14:59:11'),
(646, 'Michael Kors Mk3405 Women\'s Watch', 'michael-kors-mk3405-womens-watch', 'Michael Kors Mk3405 Women\'s Watch', 'Michael Kors Mk3405 Women\'s Watch', 2899.00, 2490.00, 'Michael Kors Mk3405 Women\'s Watch', 'instock', 0, 12, '1759417266.jpg', '17594172670.jpg', 14, 27, '2025-10-02 15:01:07', '2025-10-02 15:01:07'),
(647, 'Michael Kors Mk3215 Women\'s Watch', 'michael-kors-mk3215-womens-watch', 'Michael Kors Mk3215 Women\'s Watch', 'Michael Kors Mk3215 Women\'s Watch', 2850.00, 2550.00, 'Michael Kors Mk3215 Women\'s Watch', 'instock', 0, 12, '1759417329.jpg', '17594173290.jpg', 14, 27, '2025-10-02 15:02:09', '2025-10-02 15:02:09'),
(648, 'Michael Kors Mk3406 Women\'s Watch', 'michael-kors-mk3406-womens-watch', 'Michael Kors Mk3406 Women\'s Watch', 'Michael Kors Mk3406 Women\'s Watch', 2890.00, 2600.00, 'Michael Kors Mk3406 Women\'s Watch', 'instock', 0, 12, '1759417394.jpg', '17594173940.jpg', 14, 27, '2025-10-02 15:03:14', '2025-10-02 15:03:14'),
(649, 'Michael Kors Mk4514 Women\'s Watch', 'michael-kors-mk4514-womens-watch', 'Michael Kors Mk4514 Women\'s Watch', 'Michael Kors Mk4514 Women\'s Watch', 2890.00, 2600.00, 'Michael Kors Mk4514 Women\'s Watch', 'instock', 0, 12, '1759417461.jpg', '17594174610.jpg', 14, 27, '2025-10-02 15:04:22', '2025-10-02 15:04:22'),
(650, 'Michael Kors Mk4513 Women\'s Watch', 'michael-kors-mk4513-womens-watch', 'Michael Kors Mk4513 Women\'s Watch', 'Michael Kors Mk4513 Women\'s Watch', 2890.00, 2600.00, 'Michael Kors Mk4513 Women\'s Watch', 'instock', 0, 12, '1759417530.jpg', '17594175300.jpg', 14, 27, '2025-10-02 15:05:30', '2025-10-02 15:05:30'),
(651, 'Michael Kors Women\'s Watch Mk6694', 'michael-kors-womens-watch-mk6694', 'Michael Kors Women\'s Watch Mk6694', 'Michael Kors Women\'s Watch Mk6694', 2900.00, 2700.00, 'Michael Kors Women\'s Watch Mk6694', 'instock', 0, 12, '1759419196.jpg', '17594191960.jpg', 14, 27, '2025-10-02 15:33:16', '2025-10-02 15:33:16'),
(652, 'Michael Kors Women\'s Watch Mk6686', 'michael-kors-womens-watch-mk6686', 'Michael Kors Women\'s Watch Mk6686', 'Michael Kors Women\'s Watch Mk6686', 2999.00, 2800.00, 'Michael Kors Women\'s Watch Mk6686', 'instock', 0, 12, '1759419308.jpeg', '17594193090.jpeg', 14, 27, '2025-10-02 15:35:09', '2025-10-02 15:35:09'),
(653, 'Michael Kors Mk5615 Women\'s Watch', 'michael-kors-mk5615-womens-watch', 'Michael Kors Mk5615 Women\'s Watch', 'Michael Kors Mk5615 Women\'s Watch', 2800.00, 2400.00, 'Michael Kors Mk5615 Women\'s Watch', 'instock', 0, 12, '1759419396.jpg', '17594193960.jpg', 14, 27, '2025-10-02 15:36:36', '2025-10-02 15:36:36'),
(654, 'Michael Kors Mk3178 Women\'s Watch', 'michael-kors-mk3178-womens-watch', 'Michael Kors Mk3178 Women\'s Watch', 'Michael Kors Mk3178 Women\'s Watch', 2490.00, 2250.00, 'Michael Kors Mk3178 Women\'s Watch', 'instock', 0, 12, '1759419534.jpg', '17594195340.jpg', 14, 27, '2025-10-02 15:38:54', '2025-10-02 15:38:54'),
(655, 'Michael Kors Mk3229 Women\'s Watch', 'michael-kors-mk3229-womens-watch', 'Michael Kors Mk3229 Women\'s Watch', 'Michael Kors Mk3229 Women\'s Watch', 2850.00, 2450.00, 'Michael Kors Mk3229 Women\'s Watch', 'instock', 0, 12, '1759419608.jpg', '17594196080.jpg', 14, 27, '2025-10-02 15:40:08', '2025-10-02 15:40:08'),
(656, 'Michael Kors Mk3254 Women\'s Watch', 'michael-kors-mk3254-womens-watch', 'Michael Kors Mk3254 Women\'s Watch', 'Michael Kors Mk3254 Women\'s Watch', 2850.00, 2450.00, 'Michael Kors Mk3254 Women\'s Watch', 'instock', 0, 12, '1759419685.jpg', '17594196860.jpg', 14, 27, '2025-10-02 15:41:26', '2025-10-02 15:41:26'),
(657, 'Michael Kors Mk6141 Women\'s Watch', 'michael-kors-mk6141-womens-watch', 'Michael Kors Mk6141 Women\'s Watch', 'Michael Kors Mk6141 Women\'s Watch', 2980.00, 2500.00, 'Michael Kors Mk6141 Women\'s Watch', 'instock', 0, 12, '1759419758.jpg', '17594197580.jpg', 14, 27, '2025-10-02 15:42:38', '2025-10-02 15:42:38'),
(658, 'Michael Kors Mk6282 Women\'s Watch', 'michael-kors-mk6282-womens-watch', 'Michael Kors Mk6282 Women\'s Watch', 'Michael Kors Mk6282 Women\'s Watch', 2900.00, 2700.00, 'Michael Kors Mk6282 Women\'s Watch', 'instock', 0, 12, '1759419825.jpg', '17594198250.jpg', 14, 27, '2025-10-02 15:43:45', '2025-10-02 15:43:45'),
(659, 'Michael Kors Mk6225 Women\'s Watch', 'michael-kors-mk6225-womens-watch', 'Michael Kors Mk6225 Women\'s Watch', 'Michael Kors Mk6225 Women\'s Watch', 2900.00, 2700.00, 'Michael Kors Mk6225 Women\'s Watch', 'instock', 1, 12, '1759419899.jpg', '17594198990.jpg', 14, 26, '2025-10-02 15:44:59', '2025-10-02 15:48:10'),
(660, 'Michael Kors Mk5955 Women\'s Watch', 'michael-kors-mk5955-womens-watch', 'Michael Kors Mk5955 Women\'s Watch', 'Michael Kors Mk5955 Women\'s Watch', 2999.00, 2690.00, 'Michael Kors Mk5955 Women\'s Watch', 'instock', 0, 12, '1759419954.jpg', '17594199540.jpg', 14, 27, '2025-10-02 15:45:54', '2025-10-02 15:45:54'),
(661, 'Michael Kors Mk3365 Women\'s Watch', 'michael-kors-mk3365-womens-watch', 'Michael Kors Mk3365 Women\'s Watch', 'Michael Kors Mk3365 Women\'s Watch', 2850.00, 2450.00, 'Michael Kors Mk3365 Women\'s Watch', 'instock', 0, 12, '1759420012.jpeg', '17594200120.jpg', 14, 27, '2025-10-02 15:46:52', '2025-10-02 15:46:52'),
(662, 'Casio B640wbg1bdf Women\'s Watch', 'casio-b640wbg1bdf-womens-watch', 'Casio B640wbg1bdf Women\'s Watch', 'Casio B640wbg1bdf Women\'s Watch', 1100.00, 995.00, 'Casio B640wbg1bdf Women\'s Watch', 'instock', 0, 12, '1759420362.jpg', '17594203620.jpg', 14, 27, '2025-10-02 15:52:43', '2025-10-02 15:52:43'),
(663, 'Casio Women\'s Watch Ltpv004d1budf', 'casio-womens-watch-ltpv004d1budf', 'Casio Women\'s Watch Ltpv004d1budf', 'Casio Women\'s Watch Ltpv004d1budf', 750.00, 650.00, 'Casio Women\'s Watch Ltpv004d1budf', 'instock', 0, 12, '1759420413.jpg', '17594204130.jpg', 14, 27, '2025-10-02 15:53:33', '2025-10-02 15:53:33'),
(664, 'Casio La680wga-1df Women\'s Watch', 'casio-la680wga-1df-womens-watch', 'Casio La680wga-1df Women\'s Watch', 'Casio La680wga-1df Women\'s Watch', 1290.00, 1190.00, 'Casio La680wga-1df Women\'s Watch', 'instock', 0, 12, '1759420469.jpg', '17594204690.jpg', 14, 27, '2025-10-02 15:54:29', '2025-10-02 15:54:29'),
(665, 'Casio Ltp-v007g-9eudf Women\'s Watch', 'casio-ltp-v007g-9eudf-womens-watch', 'Casio Ltp-v007g-9eudf Women\'s Watch', 'Casio Ltp-v007g-9eudf Women\'s Watch', 1199.00, 999.00, 'Casio Ltp-v007g-9eudf Women\'s Watch', 'instock', 0, 12, '1759420529.jpg', '17594205290.jpg', 14, 27, '2025-10-02 15:55:29', '2025-10-02 15:55:29'),
(666, 'Casio Ltp-v300d-7a2udf Women\'s Watch', 'casio-ltp-v300d-7a2udf-womens-watch', 'Casio Ltp-v300d-7a2udf Women\'s Watch', 'Casio Ltp-v300d-7a2udf Women\'s Watch', 1390.00, 1290.00, 'Casio Ltp-v300d-7a2udf Women\'s Watch', 'instock', 0, 12, '1759420590.jpg', '17594205900.jpg', 14, 27, '2025-10-02 15:56:30', '2025-10-02 15:56:30'),
(667, 'Casio Ltp-v004gl-7audf Women\'s Watch', 'casio-ltp-v004gl-7audf-womens-watch', 'Casio Ltp-v004gl-7audf Women\'s Watch', 'Casio Ltp-v004gl-7audf Women\'s Watch', 1889.00, 899.00, 'as1', 'instock', 0, 11, '1759424713.jpg', '17594247130.jpg', 14, 15, '2025-10-02 17:05:13', '2025-10-02 17:05:13'),
(668, 'Casio Ltp-v004l-1audf Women\'s Watch', 'casio-ltp-v004l-1audf-womens-watch', 'Casio Ltp-v004l-1audf Women\'s Watch', 'Casio Ltp-v004l-1audf Women\'s Watch', 1789.00, 749.00, 'as2', 'instock', 0, 12, '1759424792.jpg', '17594247930.jpg', 14, 15, '2025-10-02 17:06:33', '2025-10-02 17:06:33'),
(669, 'Casio Ltp-v007d-1eudf Women\'s Watch', 'casio-ltp-v007d-1eudf-womens-watch', 'Casio Ltp-v007d-1eudf Women\'s Watch', 'Casio Ltp-v007d-1eudf Women\'s Watch', 1789.00, 749.00, 'as3', 'instock', 0, 12, '1759424869.jpg', '17594248690.jpg', 14, 15, '2025-10-02 17:07:49', '2025-10-02 17:07:49'),
(670, 'Casio Ltp-v007l-9budf Women\'s Watch', 'casio-ltp-v007l-9budf-womens-watch', 'Casio Ltp-v007l-9budf Women\'s Watch', 'Casio Ltp-v007l-9budf Women\'s Watch', 1687.00, 649.00, 'as33', 'instock', 0, 14, '1759424954.jpg', '17594249540.jpg', 14, 15, '2025-10-02 17:09:14', '2025-10-02 17:09:14'),
(671, 'Casio Ltp-v009d-4eudf Women\'s Watch', 'casio-ltp-v009d-4eudf-womens-watch', 'Casio Ltp-v009d-4eudf Women\'s Watch', 'Casio Ltp-v009d-4eudf Women\'s Watch', 1898.00, 849.00, 'ad234', 'instock', 0, 12, '1759425039.jpg', '17594250390.jpg', 14, 15, '2025-10-02 17:10:39', '2025-10-02 17:10:39'),
(672, 'Casio Ltp-v009d-7eudf Women\'s Watch', 'casio-ltp-v009d-7eudf-womens-watch', 'Casio Ltp-v009d-7eudf Women\'s Watch', 'Casio Ltp-v009d-7eudf Women\'s Watch', 1898.00, 899.00, 'aw456', 'instock', 0, 12, '1759425110.jpg', '17594251100.jpg', 14, 15, '2025-10-02 17:11:50', '2025-10-02 17:11:50'),
(673, 'Casio Ltp-vt02bl-2audf Women\'s Watch', 'casio-ltp-vt02bl-2audf-womens-watch', 'Casio Ltp-vt02bl-2audf Women\'s Watch', 'Casio Ltp-vt02bl-2audf Women\'s Watch', 1785.00, 975.00, 'qa23', 'instock', 0, 12, '1759425186.jpg', '17594251860.jpg', 14, 15, '2025-10-02 17:13:06', '2025-10-02 17:13:06'),
(674, 'Casio Ltp-vt02g-3audf Women\'s Watch', 'casio-ltp-vt02g-3audf-womens-watch', 'Casio Ltp-vt02g-3audf Women\'s Watch', 'Casio Ltp-vt02g-3audf Women\'s Watch', 1958.00, 949.00, 'ws34', 'instock', 0, 12, '1759425253.jpg', '17594252530.jpg', 14, 15, '2025-10-02 17:14:13', '2025-10-02 17:14:13'),
(675, 'Casio Women\'s Watch W-218hc-4a2vdf', 'casio-womens-watch-w-218hc-4a2vdf', 'Casio Women\'s Watch W-218hc-4a2vdf', 'Casio Women\'s Watch W-218hc-4a2vdf', 1789.00, 749.00, 'we34', 'instock', 0, 12, '1759425325.jpg', '17594253250.jpg', 14, 15, '2025-10-02 17:15:25', '2025-10-02 17:15:25'),
(676, 'Casio Ltp-v007g-9budf Women\'s Watch', 'casio-ltp-v007g-9budf-womens-watch', 'Casio Ltp-v007g-9budf Women\'s Watch', 'Casio Ltp-v007g-9budf Women\'s Watch', 1988.00, 899.00, 'qa22', 'instock', 0, 13, '1759425394.jpg', '17594253940.jpg', 14, 15, '2025-10-02 17:16:34', '2025-10-02 17:16:34'),
(677, 'Casio Ltp-v0045g-9avdf Women\'s Watch', 'casio-ltp-v0045g-9avdf-womens-watch', 'Casio Ltp-v0045g-9avdf Women\'s Watch', 'Casio Ltp-v0045g-9avdf Women\'s Watch', 1899.00, 850.00, 'df34', 'instock', 0, 13, '1759425464.jpg', '17594254640.jpg', 14, 15, '2025-10-02 17:17:44', '2025-10-02 17:17:44'),
(678, 'Casio Women\'s Watch Ltp1165a-7c2df', 'casio-womens-watch-ltp1165a-7c2df', 'Casio Women\'s Watch Ltp1165a-7c2df', 'Casio Women\'s Watch Ltp1165a-7c2df', 1988.00, 845.00, 'qasw3', 'instock', 0, 12, '1759425536.jpg', '17594255360.jpg', 14, 15, '2025-10-02 17:18:56', '2025-10-02 17:18:56'),
(679, 'Casio Mtp-b120mg-3avdf Women\'s Watch', 'casio-mtp-b120mg-3avdf-womens-watch', 'Casio Mtp-b120mg-3avdf Women\'s Watch', 'Casio Mtp-b120mg-3avdf Women\'s Watch', 2599.00, 1445.00, 'f4r5', 'instock', 0, 11, '1759425615.jpg', '17594256150.jpg', 14, 15, '2025-10-02 17:20:15', '2025-10-02 17:20:15'),
(680, 'Casio Women\'s Watch Mtp-v004g-7b2vdf', 'casio-womens-watch-mtp-v004g-7b2vdf', 'Casio Women\'s Watch Mtp-v004g-7b2vdf', 'Casio Women\'s Watch Mtp-v004g-7b2vdf', 1899.00, 750.00, 'sd3', 'instock', 0, 12, '1759425681.jpg', '17594256810.jpg', 14, 15, '2025-10-02 17:21:21', '2025-10-02 17:21:21'),
(681, 'Casio La680wegb1adf Women\'s Watch', 'casio-la680wegb1adf-womens-watch', 'Casio La680wegb1adf Women\'s Watch', 'Casio La680wegb1adf Women\'s Watch', 1899.00, 999.00, 'wse3', 'instock', 0, 11, '1759425746.jpg', '17594257460.jpg', 14, 15, '2025-10-02 17:22:26', '2025-10-02 17:22:26'),
(682, 'Casio Women\'s Watch A168wgm9df', 'casio-womens-watch-a168wgm9df', 'Casio Women\'s Watch A168wgm9df', 'Casio Women\'s Watch A168wgm9df', 2547.00, 1200.00, '1qa', 'instock', 0, 11, '1759425813.jpg', '17594258130.jpg', 14, 15, '2025-10-02 17:23:33', '2025-10-02 17:23:33'),
(683, 'Casio Women\'s Watch A168wg9wdf', 'casio-womens-watch-a168wg9wdf', 'Casio Women\'s Watch A168wg9wdf', 'Casio Women\'s Watch A168wg9wdf', 1899.00, 750.00, 'sde3', 'instock', 0, 11, '1759425898.jpg', '17594258980.jpg', 14, 15, '2025-10-02 17:24:59', '2025-10-02 17:24:59'),
(684, 'Casio B640wmr5adf Women\'s Watch', 'casio-b640wmr5adf-womens-watch', 'Casio B640wmr5adf Women\'s Watch', 'Casio B640wmr5adf Women\'s Watch', 1589.00, 950.00, 'ed4', 'instock', 0, 11, '1759425973.jpg', '17594259730.jpg', 14, 15, '2025-10-02 17:26:13', '2025-10-02 17:26:13'),
(685, 'Casio Women\'s Watch Ltpvt01d4budf', 'casio-womens-watch-ltpvt01d4budf', 'Casio Women\'s Watch Ltpvt01d4budf', 'Casio Women\'s Watch Ltpvt01d4budf', 1896.00, 800.00, 'asx2', 'instock', 0, 11, '1759426043.jpg', '17594260430.jpg', 14, 15, '2025-10-02 17:27:23', '2025-10-02 17:27:23'),
(686, 'Casio Ltpv300l7a2udf Women\'s Watch', 'casio-ltpv300l7a2udf-womens-watch', 'Casio Ltpv300l7a2udf Women\'s Watch', 'Casio Ltpv300l7a2udf Women\'s Watch', 2589.00, 1100.00, 'dx34', 'instock', 0, 11, '1759426116.jpg', '17594261160.jpg', 14, 15, '2025-10-02 17:28:36', '2025-10-02 17:28:36'),
(687, 'Casio Ltpv300d2audf Women\'s Watch', 'casio-ltpv300d2audf-womens-watch', 'Casio Ltpv300d2audf Women\'s Watch', 'Casio Ltpv300d2audf Women\'s Watch', 1998.00, 1150.00, '1qs', 'instock', 0, 11, '1759426188.jpg', '17594261880.jpg', 14, 15, '2025-10-02 17:29:48', '2025-10-02 17:29:48'),
(688, 'Casio Women\'s Watch Ltpv004l1audf', 'casio-womens-watch-ltpv004l1audf', 'Casio Women\'s Watch Ltpv004l1audf', 'Casio Women\'s Watch Ltpv004l1audf', 1756.00, 650.00, 'sx42', 'instock', 0, 12, '1759426259.jpg', '17594262590.jpg', 14, 15, '2025-10-02 17:30:59', '2025-10-02 17:30:59'),
(689, 'Casio Women\'s Watch Ltpv004gl9audf', 'casio-womens-watch-ltpv004gl9audf', 'Casio Women\'s Watch Ltpv004gl9audf', 'Casio Women\'s Watch Ltpv004gl9audf', 1659.00, 690.00, 'dce4', 'instock', 0, 12, '1759426323.jpg', '17594263230.jpg', 14, 15, '2025-10-02 17:32:03', '2025-10-02 17:32:03'),
(690, 'Casio Women\'s Watch Ltpv002gl7b3udf', 'casio-womens-watch-ltpv002gl7b3udf', 'Casio Women\'s Watch Ltpv002gl7b3udf', 'Casio Women\'s Watch Ltpv002gl7b3udf', 1450.00, 600.00, 'xde4', 'instock', 0, 12, '1759426383.jpg', '17594263830.jpg', 14, 15, '2025-10-02 17:33:03', '2025-10-02 17:33:03'),
(691, 'Casio Women\'s Watch Ltpv001sg9budf', 'casio-womens-watch-ltpv001sg9budf', 'Casio Women\'s Watch Ltpv001sg9budf', 'Casio Women\'s Watch Ltpv001sg9budf', 1650.00, 600.00, 'cv4', 'instock', 0, 12, '1759426448.jpg', '17594264480.jpg', 14, 15, '2025-10-02 17:34:08', '2025-10-02 17:34:08'),
(692, 'Casio Ltp1183g7adf Women\'s Watch', 'casio-ltp1183g7adf-womens-watch', 'Casio Ltp1183g7adf Women\'s Watch', 'Casio Ltp1183g7adf Women\'s Watch', 1754.00, 700.00, 'cde3', 'instock', 0, 11, '1759426506.jpg', '17594265060.jpg', 14, 15, '2025-10-02 17:35:06', '2025-10-02 17:35:06'),
(693, 'Casio Ltpv300g0audf Women\'s Watch', 'casio-ltpv300g0audf-womens-watch', 'Casio Ltpv300g0audf Women\'s Watch', 'Casio Ltpv300g0audf Women\'s Watch', 1969.00, 1250.00, 'sx33', 'instock', 0, 11, '1759426563.jpg', NULL, 14, 15, '2025-10-02 17:36:03', '2025-10-02 17:36:03'),
(694, 'Casio Ltpv300g7audf Women\'s Watch', 'casio-ltpv300g7audf-womens-watch', 'Casio Ltpv300g7audf Women\'s Watch', 'Casio Ltpv300g7audf Women\'s Watch', 1899.00, 1250.00, 'qsa2', 'instock', 0, 12, '1759426641.jpg', '17594266410.jpg', 14, 15, '2025-10-02 17:37:21', '2025-10-02 17:37:21');
INSERT INTO `products` (`id`, `name`, `slug`, `short_description`, `description`, `regular_price`, `sale_price`, `SKU`, `stock_status`, `featured`, `quantity`, `image`, `images`, `category_id`, `brand_id`, `created_at`, `updated_at`) VALUES
(695, 'Casio Women\'s Watch Lptv300g1audf', 'casio-womens-watch-lptv300g1audf', 'Casio Women\'s Watch Lptv300g1audf', 'Casio Women\'s Watch Lptv300g1audf', 2109.00, 1250.00, 'sed2', 'instock', 1, 11, '1759426722.jpg', '17594267220.jpg', 14, 15, '2025-10-02 17:38:42', '2025-10-02 17:38:42'),
(696, 'Casio Ltpe155mgb1bef Women\'s Watch', 'casio-ltpe155mgb1bef-womens-watch', 'Casio Ltpe155mgb1bef Women\'s Watch', 'Casio Ltpe155mgb1bef Women\'s Watch', 2698.00, 1590.00, 'sdee', 'instock', 1, 12, '1759426808.jpg', '17594268080.jpg', 14, 15, '2025-10-02 17:40:08', '2025-10-02 17:40:08'),
(697, 'Casio Ltpe155mr9bef Women\'s Watch', 'casio-ltpe155mr9bef-womens-watch', 'Casio Ltpe155mr9bef Women\'s Watch', 'Casio Ltpe155mr9bef Women\'s Watch', 2620.00, 1700.00, 'qzse3', 'instock', 0, 11, '1759426891.jpg', '17594268910.jpg', 14, 15, '2025-10-02 17:41:31', '2025-10-02 17:41:31'),
(698, 'Casio La670wem7ef Women\'s Watch', 'casio-la670wem7ef-womens-watch', 'Casio La670wem7ef Women\'s Watch', 'Casio La670wem7ef Women\'s Watch', 1445.00, 800.00, 'qasdc', 'instock', 0, 12, '1759426961.jpg', '17594269610.jpg', 14, 15, '2025-10-02 17:42:41', '2025-10-02 17:42:41'),
(699, 'Casio La680wg1 Women\'s Watch', 'casio-la680wg1-womens-watch', 'Casio La680wg1 Women\'s Watch', 'Casio La680wg1 Women\'s Watch', 1455.00, 800.00, 'sxe4', 'instock', 0, 12, '1759427017.jpg', '17594270170.jpg', 14, 15, '2025-10-02 17:43:37', '2025-10-02 17:43:37'),
(700, 'Casio La690we Women\'s Watch', 'casio-la690we-womens-watch', 'Casio La690we Women\'s Watch', 'Casio La690we Women\'s Watch', 1548.00, 900.00, 'qazx3', 'instock', 0, 12, '1759427094.jpg', '17594270940.jpg', 14, 15, '2025-10-02 17:44:54', '2025-10-02 17:44:54'),
(701, 'Casio La670wgb1bdf Women\'s Watch', 'casio-la670wgb1bdf-womens-watch', 'Casio La670wgb1bdf Women\'s Watch', 'Casio La670wgb1bdf Women\'s Watch', 1899.00, 950.00, 'qaw', 'instock', 0, 11, '1759427183.jpg', '17594271830.jpg', 14, 15, '2025-10-02 17:46:24', '2025-10-02 17:46:24'),
(702, 'Casio La680wga9c Women\'s Watch', 'casio-la680wga9c-womens-watch', 'Casio La680wga9c Women\'s Watch', 'Casio La680wga9c Women\'s Watch', 1598.00, 950.00, 'sxd4', 'instock', 0, 11, '1759427354.jpg', '17594273540.jpg', 14, 15, '2025-10-02 17:49:14', '2025-10-02 17:49:14'),
(703, 'Casio La680wga4cdf Women\'s Watch', 'casio-la680wga4cdf-womens-watch', 'Casio La680wga4cdf Women\'s Watch', 'Casio La680wga4cdf Women\'s Watch', 1659.00, 950.00, '15p', 'instock', 0, 11, '1759427428.jpg', '17594274280.jpg', 14, 15, '2025-10-02 17:50:28', '2025-10-02 17:50:28'),
(704, 'Casio B640wg7df Women\'s Watch', 'casio-b640wg7df-womens-watch', 'Casio B640wg7df Women\'s Watch', 'Casio B640wg7df Women\'s Watch', 1966.00, 995.00, 'dcf3', 'instock', 0, 12, '1759427483.jpg', NULL, 14, 15, '2025-10-02 17:51:23', '2025-10-02 17:51:23'),
(705, 'Casio B640wcg5df Women\'s Watch', 'casio-b640wcg5df-womens-watch', 'Casio B640wcg5df Women\'s Watch', 'Casio B640wcg5df Women\'s Watch', 1969.00, 995.00, 'cd3', 'instock', 0, 11, '1759427542.jpg', '17594275420.jpg', 14, 15, '2025-10-02 17:52:22', '2025-10-02 17:52:22'),
(706, 'Casio B640wgg9df Women\'s Watch', 'casio-b640wgg9df-womens-watch', 'Casio B640wgg9df Women\'s Watch', 'Casio B640wgg9df Women\'s Watch', 1965.00, 995.00, 'qas2', 'instock', 0, 11, '1759427611.jpg', '17594276110.jpg', 14, 15, '2025-10-02 17:53:31', '2025-10-02 17:53:31');

-- --------------------------------------------------------

--
-- Structure de la table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('2BXqwR4rv6GCRfoCqLddrCIGtWgJutA4Ycr3YXJe', NULL, '66.249.73.73', 'Mozilla/5.0 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTUxBUEZWUFRFdnBZMlFiVklVM2VRWXhsZUVPdVVBNG5TTW1aNkM5RiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vdGltZWxnYS5jb20vY29udGFjdC11cyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1760526100),
('CWKteJFWqEjYnFUhCQdSpvqktOX0XQlD9CPNMNoE', NULL, '2a02:4780:27:c0de::3cc', 'Go-http-client/2.0', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiUDc0VFVvZVRvRHUwdjBDSjJ5aE5qZUpkcWs4TGJOM0xoc3oyU3hURCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1760527088),
('DqVDhHVQeCMVzOeESTyhEVGieFPZ8jgoLCI7MFls', NULL, '5.39.1.245', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYlA3aFBvSXoxbEtKQ0VmV3RPbUp6bmpCazdEM3hQS0tqSm1TclFueiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vdGltZWxnYS5jb20vc2hvcD9jYXRlZ29yaWVzPTEzJnBhZ2U9MTMiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1760533014),
('enE8KIpxYWu17sThUSGf3PYsuxZUzpx3MeJhxKpe', NULL, '105.159.157.21', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVHg3d3I1WE1xaFlxMktva1FmNk5ENk5md01xbkRQelF1d1c5bDhOWCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHBzOi8vdGltZWxnYS5jb20iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1760527892),
('gWVHT4t9uxEwBoHRSWz1tMeWR1Y163bTd5auZAtu', NULL, '66.249.73.73', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/99.0.4844.84 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaFdFNWVJNzVyZTY4bmJFU0RkNDhSYnd6R1Eya2ljcmVlRFZJSmwwayI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzg6Imh0dHBzOi8vdGltZWxnYS5jb20vc2hvcD9jYXRlZ29yaWVzPTE0Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1760526100),
('ha7QVc019uXTFLcvw1LjMFWsN36Ifvi0Osk9cWy6', NULL, '105.159.157.21', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMW5jT2k1dWRDRnp5YUpDWnM1Tlo3SHRhOVE5ekZZZkhwYzNqTVZiaiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHBzOi8vdGltZWxnYS5jb20iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1760527467),
('HmMwtBMrNHKQx4mwylAOpJmjtHJK5d0KXwonjtBr', NULL, '66.249.73.64', 'Mozilla/5.0 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWXJubm1hTUMzUGxmMVlpdkpVM3JPTTI3WTZpM2xhbTdHbk56N04zdyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzg6Imh0dHBzOi8vdGltZWxnYS5jb20vc2hvcD9jYXRlZ29yaWVzPTE0Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1760526100),
('KpVNx1y9pQ8Opaf7PWe5E1nB27x8XN296FJ9B7jt', NULL, '94.23.188.203', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicjRYVG1YT1dTS0VjNUhSc3VOQUg3cHcwRVV2NElZb2FaTmlsS3hjSSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHBzOi8vdGltZWxnYS5jb20vc2hvcD9wYWdlPTEyIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1760529762),
('l1SvohDfciiwYS9utVy5AVnYbqHQbpvFv5w8LF60', NULL, '5.39.1.225', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSDRLcXRidkh4TDlieUFJUE5pVDN2aHNwUUVDZ01Fem1sR2RkaEI5MSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHBzOi8vdGltZWxnYS5jb20vc2hvcD9wYWdlPTExIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1760521990),
('pbIlFDqniG60gj4l4qStPThPhc50Kvpttnkeaay7', 2, '105.159.157.21', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiaWc3U2pSVkd3N25MRFI1dXhwVU1DSnpoZnNQQUtobFlDamhESmtkTyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NzA6Imh0dHBzOi8vdGltZWxnYS5jb20vc2hvcD9icmFuZHM9JmNhdGVnb3JpZXM9MTEmb3JkZXI9LTEmcGFnZT0xJnNpemU9MTIiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyO3M6NDoiYXV0aCI7YToxOntzOjIxOiJwYXNzd29yZF9jb25maXJtZWRfYXQiO2k6MTc2MDUyNzczMTt9fQ==', 1760528418),
('PTBage1uLGqgJAhg1HZcGaRfbVoXP5iEg3vsiPeA', NULL, '43.132.167.136', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_6) AppleWebKit/537.36(KHTML, like Gecko) Chrome/67.0.3396.99 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibmJhaWp4VVY4dnk4U3NJWjh3UWNtZ0RmcE8yWEVOV2JZenhNRUF6TCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTk6Imh0dHBzOi8vdGltZWxnYS5jb20iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1760535007),
('R7dViJunK8f2jdrUL6embeQu8tlOSuQZN6q5yZaY', NULL, '66.249.73.65', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/99.0.4844.84 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidkRsMmpkWlYwdUNaRHNLSmhvbEVXaGlZOVpNVG1kc3FJRnJhMUVKNyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vdGltZWxnYS5jb20vY29udGFjdC11cyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1760526101),
('TA7UURmvq3NrsGGQ9wKLD6L7dHwnJqay7UN66ZSH', NULL, '5.39.1.234', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZWtSSXRYMzZRNjZqZHYydEhhcWhoYTJOUHlHaW5NeDdwQnF4UzI5YSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHBzOi8vdGltZWxnYS5jb20vc2hvcD9wYWdlPTUxIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1760519626),
('Vg2cjxAM4MFnCDY4rbavj3arBG02Csx7sADipOqt', NULL, '92.222.108.119', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia3FhUzJMcWVKTG4zUDZzY29wY01aU1Z1YUNsaXloVllvYU1Jd3VtTCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHBzOi8vdGltZWxnYS5jb20vc2hvcD9wYWdlPTEzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1760536504),
('WRicpcAWsHj0OPz2kFHHOFXmxIt0uKEefUspQYUO', NULL, '92.222.108.105', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTkxWaUMzVVhmaVZRRmZHenVYb1RJODM2Tmg0QkdNRWthU3puNWhINyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vdGltZWxnYS5jb20vc2hvcD9jYXRlZ29yaWVzPTEzJnBhZ2U9MTIiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1760524192),
('wY6yhcpCfMMfBgE2xlp54UM2QMu1RleBNnD6uVNm', NULL, '92.222.108.111', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib0R0N0c5WVM2TWpBemZ3dnJpZE1OaTB2Z1J3SFk2NFptYk9NU1B0YyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHBzOi8vdGltZWxnYS5jb20vc2hvcD9wYWdlPTUyIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1760526821);

-- --------------------------------------------------------

--
-- Structure de la table `slides`
--

CREATE TABLE `slides` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tagline` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `subtitle` varchar(255) NOT NULL,
  `link` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `slides`
--

INSERT INTO `slides` (`id`, `tagline`, `title`, `subtitle`, `link`, `image`, `status`, `created_at`, `updated_at`) VALUES
(7, 'Guess', 'Homme Guess W0379g3', 'New for You', 'Guess', '1757419592.png', 1, '2025-09-09 12:05:00', '2025-09-09 12:06:32'),
(8, 'Guess', 'Guess Surge W1168g3', 'Free shepping', 'Guess', '1757419780.png', 1, '2025-09-09 12:09:40', '2025-09-09 12:09:40'),
(9, 'casio', 'Femme Casio', 'New for You', 'casio', '1757420172.png', 1, '2025-09-09 12:16:12', '2025-09-09 12:16:12'),
(10, 'casio', 'Casio Ltp-v007g-9eudf', 'New for You', 'casio', '1757420471.png', 1, '2025-09-09 12:21:11', '2025-09-09 12:21:11');

-- --------------------------------------------------------

--
-- Structure de la table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `mode` enum('cod','card') NOT NULL,
  `status` enum('pending','approved','declined','refunded') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `mobile` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `utype` varchar(255) NOT NULL DEFAULT 'USR' COMMENT 'ADM for admin and USR for user or customer',
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `mobile`, `email_verified_at`, `utype`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(2, 'mustapha', 'mustaphatalha560@gmail.com', '2323232323', NULL, 'ADM', '$2y$12$eOUtt/9Zh9bRnzo9I0FCF.2R1qPomjMYlsDhDtzY6qnjvnd/VXx5i', NULL, '2025-08-04 15:47:14', '2025-08-04 15:47:14'),
(9, 'Talha', 'talha560@gmail.com', '0702850465', NULL, 'USR', '$2y$12$kD9M1NGPcjSqeO1EUD6gz.cheUTVHE0TIz92hcl2FGU8dXSpP47pi', NULL, '2025-09-24 11:38:35', '2025-09-24 11:38:35');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `addresses_user_id_foreign` (`user_id`);

--
-- Index pour la table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `brands_slug_unique` (`slug`);

--
-- Index pour la table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Index pour la table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Index pour la table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`);

--
-- Index pour la table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Index pour la table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Index pour la table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `month_names`
--
ALTER TABLE `month_names`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_product_id_foreign` (`product_id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`);

--
-- Index pour la table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Index pour la table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_slug_unique` (`slug`),
  ADD KEY `products_category_id_foreign` (`category_id`),
  ADD KEY `products_brand_id_foreign` (`brand_id`);

--
-- Index pour la table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Index pour la table `slides`
--
ALTER TABLE `slides`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transactions_user_id_foreign` (`user_id`),
  ADD KEY `transactions_order_id_foreign` (`order_id`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_mobile_unique` (`mobile`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `addresses`
--
ALTER TABLE `addresses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT pour la table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT pour la table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT pour la table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT pour la table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT pour la table `month_names`
--
ALTER TABLE `month_names`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT pour la table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT pour la table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT pour la table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=707;

--
-- AUTO_INCREMENT pour la table `slides`
--
ALTER TABLE `slides`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT pour la table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `addresses`
--
ALTER TABLE `addresses`
  ADD CONSTRAINT `addresses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

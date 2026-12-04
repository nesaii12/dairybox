-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 03, 2026 at 04:46 AM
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
-- Database: `dairybox`
--

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `details` text NOT NULL,
  `ip_address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `details`, `ip_address`, `created_at`, `updated_at`) VALUES
(1, 1, 'CATEGORY_CREATED', 'Created category: Yogurt', '127.0.0.1', '2026-10-25 00:09:16', '2026-10-25 00:09:16'),
(2, 1, 'PRODUCT_CREATED', 'Created product: Britas (Flavor: Vanilla, Size: Medium, Milk: Cow, Initial Stock: 81)', '127.0.0.1', '2026-10-25 00:10:16', '2026-10-25 00:10:16'),
(5, 9, 'ORDER_PLACED', 'Order DB-20261025-0001 placed with 2 items (Total: ₱84.00, Method: XENDIT)', '127.0.0.1', '2026-10-25 00:26:05', '2026-10-25 00:26:05'),
(6, 9, 'PAYMENT_RECEIVED_XENDIT', 'Order DB-20261025-0001 paid via EWALLET (₱84.00)', '127.0.0.1', '2026-10-25 00:26:44', '2026-10-25 00:26:44');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('dairybox-cache-0ade7c2cf97f75d009975f4d720d1fa6c19f4897', 'i:1;', 1792916822),
('dairybox-cache-0ade7c2cf97f75d009975f4d720d1fa6c19f4897:timer', 'i:1792916822;', 1792916822),
('dairybox-cache-5c785c036466adea360111aa28563bfd556b5fba', 'i:1;', 1792915789),
('dairybox-cache-5c785c036466adea360111aa28563bfd556b5fba:timer', 'i:1792915789;', 1792915789),
('dairybox-cache-email_otp_10', 'a:3:{s:4:\"code\";s:6:\"198863\";s:10:\"expires_at\";i:1792913863;s:9:\"resend_at\";i:1792913323;}', 1792913863),
('dairybox-cache-email_otp_3', 'a:3:{s:4:\"code\";s:6:\"129348\";s:10:\"expires_at\";i:1792916329;s:9:\"resend_at\";i:1792915789;}', 1792916329),
('dairybox-cache-expiry_notification_check_lock', 'b:1;', 1792917227),
('dairybox-cache-test_otp', 's:6:\"123456\";', 1792912660);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`id`, `customer_id`, `created_at`, `updated_at`) VALUES
(1, 3, '2026-10-24 23:54:56', '2026-10-24 23:54:56'),
(2, 9, '2026-10-25 00:10:52', '2026-10-25 00:10:52');

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `cart_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `category_name`, `created_at`, `updated_at`) VALUES
(1, 'Yogurt', '2026-10-25 00:09:16', '2026-10-25 00:09:16');

-- --------------------------------------------------------

--
-- Table structure for table `deliveries`
--

CREATE TABLE `deliveries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `rider_id` bigint(20) UNSIGNED NOT NULL,
  `delivery_status` enum('Out for Delivery','Delivered','Failed Delivery','Cancelled') NOT NULL DEFAULT 'Out for Delivery',
  `arrived_at` timestamp NULL DEFAULT NULL,
  `cancelled_after_arrival` tinyint(1) NOT NULL DEFAULT 0,
  `cancellation_reason` varchar(255) DEFAULT NULL,
  `admin_verified_at` timestamp NULL DEFAULT NULL,
  `delivered_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `forecasts`
--

CREATE TABLE `forecasts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `forecast_month` varchar(255) NOT NULL,
  `predicted_sales` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `inventories`
--

CREATE TABLE `inventories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `stock_in` int(11) NOT NULL DEFAULT 0,
  `stock_out` int(11) NOT NULL DEFAULT 0,
  `remaining_stock` int(11) NOT NULL DEFAULT 0,
  `manufacturing_date` date DEFAULT NULL,
  `expiration_date` date DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `inventories`
--

INSERT INTO `inventories` (`id`, `product_id`, `stock_in`, `stock_out`, `remaining_stock`, `manufacturing_date`, `expiration_date`, `remarks`, `created_at`, `updated_at`) VALUES
(1, 1, 81, 2, 79, '2026-10-25', '2027-10-24', 'Initial stock upload', '2026-10-25 00:10:16', '2026-10-25 00:26:05'),
(4, 1, 0, 2, 0, '2026-10-25', '2027-10-24', 'Order checkout #DB-20261025-0001', '2026-10-25 00:26:05', '2026-10-25 00:26:05');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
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
-- Table structure for table `job_batches`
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
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_06_12_000001_create_categories_table', 1),
(5, '2026_06_12_000002_create_products_table', 1),
(6, '2026_06_12_000003_create_inventories_table', 1),
(7, '2026_06_12_000004_create_carts_table', 1),
(8, '2026_06_12_000005_create_cart_items_table', 1),
(9, '2026_06_12_000006_create_orders_table', 1),
(10, '2026_06_12_000007_create_order_items_table', 1),
(11, '2026_06_12_000008_create_deliveries_table', 1),
(12, '2026_06_12_000009_create_sales_table', 1),
(13, '2026_06_12_000010_create_ratings_table', 1),
(14, '2026_06_12_000011_create_notifications_table', 1),
(15, '2026_06_12_000012_create_forecasts_table', 1),
(16, '2026_06_12_000013_create_audit_logs_table', 1),
(17, '2026_06_12_000014_add_manufacturing_date_to_products_and_inventories', 2),
(18, '2026_10_24_000001_add_manufacturing_date_to_products_and_inventories_table', 3),
(19, '2026_10_24_000002_add_delivery_monitoring_and_cancellation_fields', 4),
(20, '2026_10_24_000003_add_link_to_notifications_table', 5),
(21, '2026_10_24_000004_add_flavor_to_products_table', 6),
(22, '2026_10_25_000001_add_google_id_to_users_table', 7),
(23, '2026_10_25_000002_add_verification_otp_to_users_table', 7),
(24, '2026_10_25_000003_add_payment_fields_to_orders_table', 7);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `link` varchar(255) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `title`, `message`, `link`, `is_read`, `created_at`, `updated_at`) VALUES
(1, 9, 'Order Received', 'Your order DB-20261025-0001 has been received. Please complete online payment via Xendit.', 'http://127.0.0.1:8000/customer/orders/6', 0, '2026-10-25 00:26:08', '2026-10-25 00:26:08'),
(2, 1, 'New Order Received', 'New order DB-20261025-0001 placed by nico oposa (₱84.00 via XENDIT).', 'http://127.0.0.1:8000/admin/orders/6', 0, '2026-10-25 00:26:10', '2026-10-25 00:26:10'),
(3, 9, 'Payment Confirmed', 'Your payment of ₱84.00 for order DB-20261025-0001 was successfully confirmed via EWALLET.', 'http://127.0.0.1:8000/customer/orders/6', 0, '2026-10-25 00:26:39', '2026-10-25 00:26:39'),
(4, 1, 'Order Payment Received', 'Order DB-20261025-0001 was paid online via EWALLET (₱84.00).', 'http://127.0.0.1:8000/admin/orders/6', 1, '2026-10-25 00:26:42', '2026-10-25 00:27:03');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_number` varchar(255) NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `rider_id` bigint(20) UNSIGNED DEFAULT NULL,
  `order_type` enum('Delivery','Pickup') NOT NULL,
  `payment_method` varchar(255) NOT NULL DEFAULT 'cod',
  `payment_status` varchar(255) NOT NULL DEFAULT 'pending',
  `payment_channel` varchar(255) DEFAULT NULL,
  `xendit_invoice_id` varchar(255) DEFAULT NULL,
  `xendit_invoice_url` text DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `delivery_address` varchar(255) DEFAULT NULL,
  `schedule_date` date NOT NULL,
  `schedule_time` time DEFAULT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `delivery_fee` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(10,2) NOT NULL,
  `order_status` enum('Pending','Confirmed','Preparing','Ready for Pickup','Out for Delivery','Delivered','Cancelled') NOT NULL DEFAULT 'Pending',
  `cancelled_after_arrival` tinyint(1) NOT NULL DEFAULT 0,
  `cancellation_reason` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_number`, `customer_id`, `rider_id`, `order_type`, `payment_method`, `payment_status`, `payment_channel`, `xendit_invoice_id`, `xendit_invoice_url`, `paid_at`, `delivery_address`, `schedule_date`, `schedule_time`, `subtotal`, `delivery_fee`, `total_amount`, `order_status`, `cancelled_after_arrival`, `cancellation_reason`, `created_at`, `updated_at`) VALUES
(6, 'DB-20261025-0001', 9, NULL, 'Delivery', 'xendit', 'paid', 'EWALLET', '6addbd1d467a88f974ff035f', 'https://checkout-staging.xendit.co/web/6addbd1d467a88f974ff035f', '2026-10-25 00:26:37', 'STO Nino ST', '2026-10-25', '08:00:00', 34.00, 50.00, 84.00, 'Confirmed', 0, NULL, '2026-10-25 00:26:03', '2026-10-25 00:26:37');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `price`, `subtotal`, `created_at`, `updated_at`) VALUES
(3, 6, 1, 2, 17.00, 34.00, '2026-10-25 00:26:05', '2026-10-25 00:26:05');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_reset_tokens`
--

INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES
('nicoposa8@gmail.com', '$2y$12$0qTovDXXtHj8I7lJ00ApfesSpgnq/Tzs/Ii7ptGEcdCp2O4UwKoEm', '2026-10-24 23:09:45');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `milk_type` enum('Carabao','Cow') NOT NULL,
  `flavor` varchar(255) DEFAULT NULL,
  `size` enum('Small','Medium','Large') NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `manufacturing_date` date DEFAULT NULL,
  `expiration_date` date DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `product_name`, `description`, `milk_type`, `flavor`, `size`, `price`, `image`, `stock`, `manufacturing_date`, `expiration_date`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'Britas', 'vgcgcgcg', 'Cow', 'Vanilla', 'Medium', 17.00, 'products/presets/vanilla_milk.jpg', 79, '2026-10-25', '2027-10-24', 'active', '2026-10-25 00:10:16', '2026-10-25 00:26:05');

-- --------------------------------------------------------

--
-- Table structure for table `ratings`
--

CREATE TABLE `ratings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `rating` tinyint(3) UNSIGNED NOT NULL,
  `review` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sales`
--

CREATE TABLE `sales` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `sales_date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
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
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('bcMyPUncoFfwybO77uEjW3Y4ZaZI9aNiztV7lG5p', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-PH) WindowsPowerShell/5.1.26100.3912', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiekpTbEV1T2pwazlYWXlOcGx6QUt3cW9VMGlVZjVtTThTd0FxaHdQdiI7czo1OiJlcnJvciI7czo0OToiUGxlYXNlIGxvZyBpbiBvciByZWdpc3RlciB0byB2ZXJpZnkgeW91ciBhY2NvdW50LiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjE6e2k6MDtzOjU6ImVycm9yIjt9fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjMyOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvdmVyaWZ5LW90cCI7czo1OiJyb3V0ZSI7czoxMDoib3RwLnZlcmlmeSI7fX0=', 1792912888),
('gYEoD6EFaC8nBjxYW2XiB4kIdr5unCTbzeGc5qB0', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36 Edg/156.0.0.0', 'YTo4OntzOjY6Il90b2tlbiI7czo0MDoid0NVenRyQVdZbkpEQkxaVmNqSWY1STl6QVcyeklLNkNOb2lDZWs1SCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozNjoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL3NldHRpbmdzIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9vcmRlcnMvNj9oaWdobGlnaHQ9b3JkZXItNiI7czo1OiJyb3V0ZSI7czoxNzoiYWRtaW4ub3JkZXJzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO3M6MTg6InBlcl9wYWdlX2N1c3RvbWVycyI7aToxMDtzOjE1OiJwZXJfcGFnZV9yaWRlcnMiO2k6MTA7czoxNzoicGVyX3BhZ2VfcHJvZHVjdHMiO2k6MTA7fQ==', 1792916825),
('IgGaFN0buXIgxMFNSfF1rRFF6U0OHy5cHoqN3N3H', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-PH) WindowsPowerShell/5.1.26100.3912', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoibTA0SkxSNWx3VHo0em9WMzZEeXp5d05GNTRFQkRkdFhZN3ZzUU9WMSI7czoxODoiZ29vZ2xlX29hdXRoX3N0YXRlIjtzOjQwOiJ2YWJNQllmcUREWU52a1N1ZmNKQlVTMHF5OUdhcEE2RmtuZUJrUDZ4IjtzOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czozMzoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2F1dGgvZ29vZ2xlIjtzOjU6InJvdXRlIjtzOjExOiJhdXRoLmdvb2dsZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1792909763),
('IM7KTvfH8kB1G0K84yBhoEsBNkga3FQxd9jGojwE', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-PH) WindowsPowerShell/5.1.26100.3912', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYWVzVXFVRVdNd2tNNVN0M3hxMUdOQjZwRm95ZmFrR3VGRGFjZ0d6biI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9mb3Jnb3QtcGFzc3dvcmQiO3M6NToicm91dGUiO3M6MTY6InBhc3N3b3JkLnJlcXVlc3QiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1792910169),
('MsoJmTS395EHPyrVJsKW5xXrRNCNtDM83wGeCtK4', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-PH) WindowsPowerShell/5.1.26100.3912', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVFJYSllJUmVMTFlpR040dG0xRW12ZEFvcWxsNDRrTE4zWFRNS2RhVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZXNldC1wYXNzd29yZC9zYW1wbGUtdG9rZW4/ZW1haWw9YWRtaW4lNDBkYWlyeWJveC5jb20iO3M6NToicm91dGUiO3M6MTQ6InBhc3N3b3JkLnJlc2V0Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1792910179),
('NOvMsBWvMXLZFQtvNmlDSIl4hSAzfUVQx3rkl0H1', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-PH) WindowsPowerShell/5.1.26100.3912', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiS1FHd250a2JoZmYwNUNFWWRSSkFkSlczenkzY2lCdTZYZnVmMGVWTiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozNzoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL3JpZGVyL2Rhc2hib2FyZCI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjM3OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvcmlkZXIvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtzOjE1OiJyaWRlci5kYXNoYm9hcmQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1792914151),
('qx6R57VSfPtMBUGl72TRGi7vDbJZ7vuo0kQvzm2O', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-PH) WindowsPowerShell/5.1.26100.3912', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN3hFWWwwVVNIejFHamw3ZG8wSzZSQkZRTUpheGlFc3cxc1F0ZFE3YiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1792908352),
('R7Tsg1TvgWoFUuMsxsaS7b6XhV9ZdfMTrd82FFqN', 9, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'YTo2OntzOjY6Il90b2tlbiI7czo0MDoia0NCbUxCQWVmTmFxZHY1ZE1zQlZ3bUVFUGdiSExHZG1JQnRVdzlpdyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9jdXN0b21lci9vcmRlcnMvNiI7czo1OiJyb3V0ZSI7czoyMDoiY3VzdG9tZXIub3JkZXJzLnNob3ciO31zOjE5OiJwZW5kaW5nX290cF91c2VyX2lkIjtpOjM7czoxNzoicGVuZGluZ19vdHBfZW1haWwiO3M6MTc6Im1hcmlhQGV4YW1wbGUuY29tIjtzOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aTo5O30=', 1792916804),
('wo2tiXrS34g1RNUJdVEJRe1sDPowpnMJUFIBXebC', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-PH) WindowsPowerShell/5.1.26100.3912', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZjVkWFB6b0ZNUFVZRGhESjI1SmY0YnJCR3RHTEdHNUZwOUFJNEgyeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1792908346);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `google_id` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `verification_otp` varchar(10) DEFAULT NULL,
  `verification_otp_expires_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `role` enum('admin','customer','rider') NOT NULL DEFAULT 'customer',
  `status` enum('active','restricted') NOT NULL DEFAULT 'active',
  `restricted_until` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `google_id`, `email_verified_at`, `verification_otp`, `verification_otp_expires_at`, `password`, `phone`, `avatar`, `role`, `status`, `restricted_until`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin DairyBox', 'admin@dairybox.com', NULL, NULL, NULL, NULL, '$2y$12$6lXWATU0af2YNzJbo.39luWJveGrzwQ8W.Nq4igkIxZBKwzPQLwpe', '09171234567', NULL, 'admin', 'active', NULL, NULL, '2026-06-12 01:45:13', '2026-06-12 01:45:13'),
(2, 'Juan Rider', 'rider@dairybox.com', NULL, NULL, NULL, NULL, '$2y$12$NdldRaNyqDPB6fIbx7gU2uTpCfkfVkaXxh99l9nDVtX/ncD7y7WbG', '09181234567', NULL, 'rider', 'active', NULL, NULL, '2026-06-12 01:45:14', '2026-06-12 01:45:14'),
(3, 'Maria Santos', 'maria@example.com', NULL, NULL, '129348', '2026-10-25 00:18:49', '$2y$12$3zSbtKZrl6Buj3XVKTFEFe4GI8gbsVK77eTSvAo.Ig7yy0duZCenq', '09178349029', NULL, 'customer', 'active', NULL, NULL, '2026-06-12 01:45:14', '2026-10-25 00:08:49'),
(4, 'Jose Cruz', 'jose@example.com', NULL, NULL, NULL, NULL, '$2y$12$wuqC/CcdU3.fpdaCmlCOe.rHu/PQ3SfZnBXUFkMfTHV5N89a0xruK', '09174804437', NULL, 'customer', 'active', NULL, NULL, '2026-06-12 01:45:14', '2026-06-12 01:45:14'),
(5, 'Ana Garcia', 'ana@example.com', NULL, NULL, NULL, NULL, '$2y$12$YOtBHlV0TAeRAmcaWAdQJeKkeyWOk7JG51fORywKM0XQCSj5c9c8a', '09177637746', NULL, 'customer', 'active', NULL, NULL, '2026-06-12 01:45:15', '2026-06-12 01:45:15'),
(6, 'Pedro Reyes', 'pedro@example.com', NULL, NULL, NULL, NULL, '$2y$12$y7U20ivsTlXChjTI1afAB.rOHwwYL3wJPtp.pbJqeuvzLcfmBWGZK', '09174033147', NULL, 'customer', 'active', NULL, NULL, '2026-06-12 01:45:15', '2026-06-12 01:45:15'),
(7, 'Rosa Mendoza', 'rosa@example.com', NULL, NULL, NULL, NULL, '$2y$12$yOBKyongywr6105YKd2iQOJw9lI/Yqbko0T6cEvrTpMxSkSu5NYHS', '09172490030', NULL, 'customer', 'active', NULL, NULL, '2026-06-12 01:45:15', '2026-06-12 01:45:15'),
(9, 'nico oposa', 'nicoposa8@gmail.com', '114632596598687183690', '2026-10-24 23:21:13', NULL, NULL, '$2y$12$RtChzJD329wt03J2yNiBzOfheCSWrXBJUmK0ex/EEwNIoJLmKCITa', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocLhcRgeAcl_n3uYnI-_-b8HIXm30qmaRqXAK5XDkcuP-vimZQi2=s96-c', 'customer', 'active', NULL, 'r09Zq9KcmsWoEj0mAJMxLrc9URn8FxWos5kbxcxyGj6LlgTlIt8Ntgwtgs5m', '2026-10-24 22:30:31', '2026-10-25 00:10:47'),
(10, 'Nico AM', 'webdevnic8@gmail.com', NULL, '2026-10-24 23:24:27', NULL, NULL, '$2y$12$79UblQlmpcsitpL8WhW8bu4t7VdjWfJibnI6ZeDs0Navf8eT/vbnq', '09501326651', NULL, 'customer', 'active', NULL, NULL, '2026-10-24 23:23:33', '2026-10-24 23:24:27'),
(11, 'Nicomar Oposa', 'nicomaroposa08@gmail.com', NULL, '2026-10-24 23:31:21', NULL, NULL, '$2y$12$1FNmu1Oz1zix3V09afs70ebTmdC64VmmayUxQ3rLR35nMO7EzwWJG', '09501326651', NULL, 'customer', 'active', NULL, NULL, '2026-10-24 23:30:53', '2026-10-24 23:31:21');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `audit_logs_user_id_foreign` (`user_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carts_customer_id_foreign` (`customer_id`);

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cart_items_cart_id_foreign` (`cart_id`),
  ADD KEY `cart_items_product_id_foreign` (`product_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_category_name_unique` (`category_name`);

--
-- Indexes for table `deliveries`
--
ALTER TABLE `deliveries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `deliveries_order_id_foreign` (`order_id`),
  ADD KEY `deliveries_rider_id_delivery_status_index` (`rider_id`,`delivery_status`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `forecasts`
--
ALTER TABLE `forecasts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `forecasts_product_id_forecast_month_index` (`product_id`,`forecast_month`);

--
-- Indexes for table `inventories`
--
ALTER TABLE `inventories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `inventories_product_id_remaining_stock_index` (`product_id`,`remaining_stock`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_user_id_is_read_index` (`user_id`,`is_read`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orders_order_number_unique` (`order_number`),
  ADD KEY `orders_rider_id_foreign` (`rider_id`),
  ADD KEY `orders_customer_id_order_status_index` (`customer_id`,`order_status`),
  ADD KEY `orders_order_number_index` (`order_number`),
  ADD KEY `orders_xendit_invoice_id_index` (`xendit_invoice_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`),
  ADD KEY `order_items_product_id_foreign` (`product_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_category_id_status_index` (`category_id`,`status`);

--
-- Indexes for table `ratings`
--
ALTER TABLE `ratings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ratings_customer_id_foreign` (`customer_id`),
  ADD KEY `ratings_product_id_rating_index` (`product_id`,`rating`);

--
-- Indexes for table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sales_order_id_foreign` (`order_id`),
  ADD KEY `sales_sales_date_index` (`sales_date`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_google_id_unique` (`google_id`),
  ADD KEY `users_email_role_index` (`email`,`role`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `deliveries`
--
ALTER TABLE `deliveries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `forecasts`
--
ALTER TABLE `forecasts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `inventories`
--
ALTER TABLE `inventories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ratings`
--
ALTER TABLE `ratings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sales`
--
ALTER TABLE `sales`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `audit_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_cart_id_foreign` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `deliveries`
--
ALTER TABLE `deliveries`
  ADD CONSTRAINT `deliveries_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `deliveries_rider_id_foreign` FOREIGN KEY (`rider_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `forecasts`
--
ALTER TABLE `forecasts`
  ADD CONSTRAINT `forecasts_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `inventories`
--
ALTER TABLE `inventories`
  ADD CONSTRAINT `inventories_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_rider_id_foreign` FOREIGN KEY (`rider_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `ratings`
--
ALTER TABLE `ratings`
  ADD CONSTRAINT `ratings_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ratings_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sales`
--
ALTER TABLE `sales`
  ADD CONSTRAINT `sales_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

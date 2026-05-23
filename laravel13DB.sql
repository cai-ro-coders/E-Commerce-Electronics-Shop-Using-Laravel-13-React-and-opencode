-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:8889
-- Generation Time: May 23, 2026 at 09:57 AM
-- Server version: 5.7.39
-- PHP Version: 8.2.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `laravel13DB`
--

-- --------------------------------------------------------

--
-- Table structure for table `addresses`
--

CREATE TABLE `addresses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `zip_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address_line_1` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `address_line_2` text COLLATE utf8mb4_unicode_ci,
  `type` enum('billing','shipping','both') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'both',
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `addresses`
--

INSERT INTO `addresses` (`id`, `user_id`, `full_name`, `phone`, `email`, `country`, `city`, `state`, `zip_code`, `address_line_1`, `address_line_2`, `type`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 2, 'John Doe', '+1234567890', NULL, 'United States', 'New York', 'NY', '10001', '123 Main Street, Apt 4B', 'Near Central Park', 'both', 1, '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(2, 2, 'John Doe', '+1234567890', NULL, 'United States', 'Los Angeles', 'CA', '90001', '456 Sunset Boulevard', NULL, 'shipping', 0, '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(3, 3, 'Jane Smith', '+1987654321', NULL, 'United States', 'Chicago', 'IL', '60601', '789 Michigan Ave', 'Suite 100', 'both', 1, '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(4, 7, 'Cairocoders Ednalan', '234234', 'cairocoders@gmail.com', 'US', 'Olongapo City', NULL, '22000', 'New Cabalan', NULL, 'billing', 0, '2026-05-21 21:05:12', '2026-05-21 21:05:55'),
(5, 7, 'Cairocoders Ednalan', '55534344', 'cairocoders@gmail.com', 'US', 'Olongapo City', NULL, '22200', 'New Cabalan', NULL, 'shipping', 0, '2026-05-21 21:06:19', '2026-05-21 21:07:13'),
(8, 7, 'Cairocoders Ednalan', '55534344', NULL, 'US', 'Olongapo City', NULL, '22200', 'New Cabalan', NULL, 'shipping', 0, '2026-05-21 21:29:15', '2026-05-21 21:29:15'),
(9, 7, 'Cairocoders Ednalan', '55534344', NULL, 'US', 'Olongapo City', NULL, '22200', 'New Cabalan', NULL, 'shipping', 0, '2026-05-21 21:32:50', '2026-05-21 21:32:50'),
(10, 7, 'Cairocoders Ednalan', '55534344', NULL, 'US', 'Olongapo City', NULL, '22200', 'New Cabalan', NULL, 'shipping', 0, '2026-05-21 21:33:38', '2026-05-21 21:33:38'),
(11, 7, 'Cairocoders Ednalan', '55534344', NULL, 'US', 'Olongapo City', NULL, '22200', 'New Cabalan', NULL, 'shipping', 0, '2026-05-21 21:46:43', '2026-05-21 21:46:43'),
(12, 7, 'Cairocoders Ednalan', '55534344', NULL, 'US', 'Olongapo City', NULL, '22200', 'New Cabalan', NULL, 'shipping', 0, '2026-05-21 21:56:20', '2026-05-21 21:56:20'),
(13, 7, 'Cairocoders Ednalan', '55534344', NULL, 'US', 'Olongapo City', NULL, '22200', 'New Cabalan', NULL, 'shipping', 0, '2026-05-21 23:58:54', '2026-05-21 23:58:54'),
(14, 7, 'Cairocoders Ednalan', '55534344', NULL, 'US', 'Olongapo City', NULL, '22200', 'New Cabalan', NULL, 'shipping', 0, '2026-05-22 00:05:47', '2026-05-22 00:05:47'),
(15, 7, 'Cairocoders Ednalan', '55534344', NULL, 'US', 'Olongapo City', NULL, '22200', 'New Cabalan', NULL, 'shipping', 0, '2026-05-22 01:35:29', '2026-05-22 01:35:29'),
(16, 7, 'Cairocoders Ednalan', '55534344', NULL, 'US', 'Olongapo City', NULL, '22200', 'New Cabalan', NULL, 'shipping', 0, '2026-05-22 01:39:27', '2026-05-22 01:39:27'),
(17, 8, 'Clydey Ednalan', '4345345', 'clydey@gmail.com', 'US', 'Olongapo City', NULL, '2200', 'New Cabalan', NULL, 'billing', 0, '2026-05-22 13:38:55', '2026-05-22 13:38:55'),
(18, 8, 'Clydey Ednalan', '545345', 'clydey@gmail.com', 'US', 'Olongapo City', NULL, '22000', 'New Cabalan', NULL, 'shipping', 0, '2026-05-22 13:39:34', '2026-05-22 13:39:34'),
(19, 8, 'Clydey Ednalan', '545345', NULL, 'US', 'Olongapo City', NULL, '22000', 'New Cabalan', NULL, 'shipping', 0, '2026-05-22 13:41:58', '2026-05-22 13:41:58'),
(20, 8, 'Clydey Ednalan', '545345', NULL, 'US', 'Olongapo City', NULL, '22000', 'New Cabalan', NULL, 'shipping', 0, '2026-05-22 13:55:13', '2026-05-22 13:55:13'),
(21, 8, 'Clydey Ednalan', '545345', NULL, 'US', 'Olongapo City', NULL, '22000', 'New Cabalan', NULL, 'shipping', 0, '2026-05-22 14:00:15', '2026-05-22 14:00:15');

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subtitle` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `button_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `button_link` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `title`, `subtitle`, `image`, `button_text`, `button_link`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Summer Sale', 'Up to 30% off on smartphones', 'banners/summer-sale.jpg', 'Shop Now', '/products?category=smartphones', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(2, 'New Arrivals', 'Check out the latest gadgets', 'banners/new-arrivals.jpg', 'Explore', '/products?sort=newest', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(3, 'Premium Audio', 'Experience sound like never before', 'banners/audio-sale.jpg', 'View Deals', '/products?category=audio', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39');

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `slug`, `logo`, `description`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Apple', 'apple', NULL, 'Premium electronics brand', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(2, 'Samsung', 'samsung', NULL, 'Leading electronics manufacturer', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(3, 'Sony', 'sony', NULL, 'Japanese electronics giant', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(4, 'LG', 'lg', NULL, 'Consumer electronics and appliances', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(5, 'Dell', 'dell', NULL, 'Computer hardware company', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(6, 'HP', 'hp', NULL, 'Personal computing solutions', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(7, 'Bose', 'bose', NULL, 'Premium audio equipment', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(8, 'Canon', 'canon', NULL, 'Camera and imaging equipment', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(9, 'Beats', 'beats', NULL, 'Beats', 'active', '2026-05-20 21:58:22', '2026-05-20 21:58:22'),
(10, 'Xiaomi', 'xiaomi', NULL, 'Xiaomi', 'active', '2026-05-20 22:01:34', '2026-05-20 22:01:34'),
(11, 'Huawei', 'huawei', NULL, 'Huawei', 'active', '2026-05-21 02:17:36', '2026-05-21 02:17:36');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-6d1d6bcead988a6e9d6fd447799830de', 'i:1;', 1779418738),
('laravel-cache-6d1d6bcead988a6e9d6fd447799830de:timer', 'i:1779418738;', 1779418738),
('laravel-cache-920d18427cb145484f32b13b5f13be32', 'i:1;', 1779487584),
('laravel-cache-920d18427cb145484f32b13b5f13be32:timer', 'i:1779487584;', 1779487584),
('laravel-cache-a6b63c3de89a04996a8d4f1711ef7788', 'i:1;', 1779419217),
('laravel-cache-a6b63c3de89a04996a8d4f1711ef7788:timer', 'i:1779419217;', 1779419217),
('laravel-cache-a927878e2ba05efd437ca320bd3cf4a5', 'i:2;', 1779435031),
('laravel-cache-a927878e2ba05efd437ca320bd3cf4a5:timer', 'i:1779435031;', 1779435031),
('laravel-cache-aae52217a57c5fa0f6c9d59a80300126', 'i:2;', 1779435090),
('laravel-cache-aae52217a57c5fa0f6c9d59a80300126:timer', 'i:1779435090;', 1779435090),
('laravel-cache-c254943e50f55af63a60b3fa4f4043f0', 'i:1;', 1779421554),
('laravel-cache-c254943e50f55af63a60b3fa4f4043f0:timer', 'i:1779421554;', 1779421554),
('laravel-cache-cairocoders@gmail.com|127.0.0.1', 'i:2;', 1779435031),
('laravel-cache-cairocoders@gmail.com|127.0.0.1:timer', 'i:1779435031;', 1779435031),
('laravel-cache-dc44958e29ffba8b810d21377ae366b5', 'i:1;', 1779486289),
('laravel-cache-dc44958e29ffba8b810d21377ae366b5:timer', 'i:1779486289;', 1779486289),
('laravel-cache-e09279284605a0420ed22e8d65fd4838', 'i:1;', 1779486064),
('laravel-cache-e09279284605a0420ed22e8d65fd4838:timer', 'i:1779486064;', 1779486064);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `capacities`
--

CREATE TABLE `capacities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `capacities`
--

INSERT INTO `capacities` (`id`, `name`, `slug`, `label`, `status`, `created_at`, `updated_at`) VALUES
(1, '32GB', '32gb', '32 GB', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(2, '64GB', '64gb', '64 GB', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(3, '128GB', '128gb', '128 GB', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(4, '256GB', '256gb', '256 GB', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(5, '512GB', '512gb', '512 GB', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(6, '1TB', '1tb', '1 TB', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39');

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 7, '2026-05-21 18:20:48', '2026-05-21 18:20:48'),
(2, 1, '2026-05-21 18:20:52', '2026-05-21 18:20:52'),
(3, 6, '2026-05-21 19:07:48', '2026-05-21 19:07:48'),
(4, 5, '2026-05-21 19:46:58', '2026-05-21 19:46:58'),
(5, 8, '2026-05-22 13:41:08', '2026-05-22 13:41:08');

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `cart_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `variant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT '1',
  `price` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cart_items`
--

INSERT INTO `cart_items` (`id`, `cart_id`, `product_id`, `variant_id`, `quantity`, `price`, `created_at`, `updated_at`) VALUES
(18, 1, 33, NULL, 1, '329.99', '2026-05-22 01:42:35', '2026-05-22 01:42:35');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `parent_id`, `name`, `slug`, `image`, `description`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, 'Smartphones', 'smartphones', 'categories/vG7TqljyiJatMUaxiys5Q8E93uszfihbjFX4NOtl.jpg', 'Latest smartphones and mobile phones', 'active', '2026-05-19 22:16:39', '2026-05-20 00:43:09'),
(2, NULL, 'Laptops', 'laptops', 'categories/Ej9iXIpiH1YzX6rUsvFO9NCdleVF4CN7I3kMUonE.jpg', 'Premium laptops and notebooks', 'active', '2026-05-19 22:16:39', '2026-05-20 00:44:37'),
(3, NULL, 'Tablets', 'tablets', 'categories/ww7P0BvpTlx2bMHS4PRUczF07H4kOYIszrnQKPlV.png', 'Android and iOS tablets', 'active', '2026-05-19 22:16:39', '2026-05-20 00:46:48'),
(4, NULL, 'Audio', 'audio', 'categories/pRE2VNAgRhvc1ODRzlJwUnr1tW0LUz1KbJJlwKqy.jpg', 'Headphones, speakers, and audio accessories', 'active', '2026-05-19 22:16:39', '2026-05-20 00:51:30'),
(5, NULL, 'Cameras', 'cameras', 'categories/qMWeXD4JAhTw5IjJrMeF4J7AoIgolnpi4qE3Ngbc.webp', 'Digital cameras and camcorders', 'active', '2026-05-19 22:16:39', '2026-05-20 04:07:22'),
(6, NULL, 'Gaming', 'gaming', 'categories/Q0ZruWG9lNyeJ4XkdTKEpIjwZCckd9fPD3q1qHtC.png', 'Gaming consoles and accessories', 'active', '2026-05-19 22:16:39', '2026-05-20 04:08:46'),
(7, NULL, 'Wearables', 'wearables', 'categories/KE86ObkJ6wzGvh1RfghqCD1D2uZDtL5y9sNuCDTh.jpg', 'Wearables', 'active', '2026-05-19 22:16:39', '2026-05-20 04:11:07'),
(8, NULL, 'Accessories', 'accessories', 'categories/bEo31JoBzrJ5KqtJLPoxUAOvuZ8a9PQDCIIIGeYU.jpg', 'Phone and laptop accessories', 'active', '2026-05-19 22:16:39', '2026-05-20 04:16:56');

-- --------------------------------------------------------

--
-- Table structure for table `colors`
--

CREATE TABLE `colors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hex_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `colors`
--

INSERT INTO `colors` (`id`, `name`, `slug`, `hex_code`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Black', 'black', '#000000', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(2, 'White', 'white', '#FFFFFF', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(3, 'Blue', 'blue', '#0000FF', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(4, 'Red', 'red', '#FF0000', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(5, 'Green', 'green', '#008000', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(6, 'Gold', 'gold', '#FFD700', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(7, 'Silver', 'silver', '#C0C0C0', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(8, 'Purple', 'purple', '#800080', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(9, 'Pink', 'pink', '#FFC0CB', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(10, 'Gray', 'gray', '#808080', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(11, 'Dark Grey', 'dark-grey', '#333333', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39');

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('percentage','fixed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'fixed',
  `value` decimal(10,2) NOT NULL,
  `minimum_amount` decimal(10,2) DEFAULT NULL,
  `usage_limit` int(11) DEFAULT NULL,
  `used_count` int(11) NOT NULL DEFAULT '0',
  `starts_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `coupons`
--

INSERT INTO `coupons` (`id`, `code`, `type`, `value`, `minimum_amount`, `usage_limit`, `used_count`, `starts_at`, `expires_at`, `status`, `created_at`, `updated_at`) VALUES
(1, 'WELCOME20', 'percentage', '20.00', '100.00', 100, 1, '2026-05-19 22:16:39', '2026-08-19 22:16:39', 'active', '2026-05-19 22:16:39', '2026-05-22 13:55:14'),
(2, 'SAVE50', 'fixed', '50.00', '500.00', 50, 5, '2026-05-19 22:16:39', '2026-06-19 22:16:39', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(3, 'FREESHIP', 'fixed', '0.00', '200.00', 200, 20, '2026-05-19 22:16:39', '2026-07-19 22:16:39', 'active', '2026-05-19 22:16:39', '2026-05-19 22:16:39');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint(5) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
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
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_01_01_000003_create_categories_table', 1),
(5, '2025_01_01_000004_create_brands_table', 1),
(6, '2025_01_01_000005_create_products_table', 1),
(7, '2025_01_01_000006_create_product_images_table', 1),
(8, '2025_01_01_000007_create_product_variants_table', 1),
(9, '2025_01_01_000008_create_product_specifications_table', 1),
(10, '2025_01_01_000009_create_carts_table', 1),
(11, '2025_01_01_000010_create_cart_items_table', 1),
(12, '2025_01_01_000011_create_wishlists_table', 1),
(13, '2025_01_01_000012_create_addresses_table', 1),
(14, '2025_01_01_000013_create_coupons_table', 1),
(15, '2025_01_01_000014_create_orders_table', 1),
(16, '2025_01_01_000015_create_order_items_table', 1),
(17, '2025_01_01_000016_create_payments_table', 1),
(18, '2025_01_01_000017_add_tracking_to_orders_table', 1),
(19, '2025_01_01_000017_create_reviews_table', 1),
(20, '2025_01_01_000018_add_payment_method_to_orders_table', 1),
(21, '2025_01_01_000018_create_banners_table', 1),
(22, '2025_01_01_000019_create_notifications_table', 1),
(23, '2025_01_01_000020_create_newsletters_table', 1),
(24, '2025_01_01_000021_create_recently_viewed_products_table', 1),
(25, '2025_01_01_000022_create_payment_settings_table', 1),
(26, '2025_01_01_000023_create_colors_table', 1),
(27, '2025_01_01_000024_create_capacities_table', 1),
(28, '2025_01_01_000025_add_payment_method_to_products_table', 1),
(29, '2025_01_01_000026_remove_payment_method_from_products_table', 1),
(30, '2025_01_01_000027_add_phone_and_status_to_users_table', 1),
(31, '2025_08_14_170933_add_two_factor_columns_to_users_table', 1),
(32, '2026_05_22_045550_add_email_to_addresses_table', 2),
(33, '2026_05_22_050340_make_state_nullable_in_addresses', 3);

-- --------------------------------------------------------

--
-- Table structure for table `newsletters`
--

CREATE TABLE `newsletters` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `title`, `message`, `is_read`, `created_at`, `updated_at`) VALUES
(2, 7, 'Order Confirmed', 'Your order has been successfully placed. Order ID: #ORD-6A0FF004C23B4. Thank you for choosing us.', 0, '2026-05-21 21:56:20', '2026-05-21 21:56:20'),
(3, 7, 'Order Confirmed', 'Your order has been successfully placed. Order ID: #ORD-6A100CBEA1D4E. Thank you for choosing us.', 0, '2026-05-21 23:58:55', '2026-05-21 23:58:55'),
(4, 7, 'Order Confirmed', 'Your order has been successfully placed. Order ID: #ORD-6A100E5B16869. Thank you for choosing us.', 0, '2026-05-22 00:05:47', '2026-05-22 00:05:47'),
(5, 7, 'Order Update', 'Your order #ORD-6A100E5B16869 has been updated and current order status is shipped. Thank you for your patience!', 0, '2026-05-22 00:20:22', '2026-05-22 00:20:22'),
(6, 7, 'Order Update', 'Your order #ORD-6A100E5B16869 has been updated and current order status is delivered. Thank you for your patience!', 0, '2026-05-22 00:21:47', '2026-05-22 00:21:47'),
(7, 7, 'Order Update', 'Your order #ORD-6A100CBEA1D4E has been updated and current order status is shipped. Thank you for your patience!', 0, '2026-05-22 00:24:21', '2026-05-22 00:24:21'),
(8, 7, 'Order Update', 'Your order #ORD-6A100CBEA1D4E has been updated and current order status is delivered. Thank you for your patience!', 0, '2026-05-22 00:24:55', '2026-05-22 00:24:55'),
(9, 7, 'Order Confirmed', 'Your order has been successfully placed. Order ID: #ORD-6A102361911F1. Thank you for choosing us.', 0, '2026-05-22 01:35:29', '2026-05-22 01:35:29'),
(10, 7, 'Order Confirmed', 'Your order has been successfully placed. Order ID: #ORD-6A10244F06DD9. Thank you for choosing us.', 0, '2026-05-22 01:39:27', '2026-05-22 01:39:27'),
(11, 8, 'Order Confirmed', 'Your order has been successfully placed. Order ID: #ORD-6A10CDA6D3941. Thank you for choosing us.', 0, '2026-05-22 13:41:58', '2026-05-22 13:41:58'),
(12, 8, 'Order Update', 'Your order #ORD-6A10CDA6D3941 has been updated and current order status is processing. Thank you for your patience!', 0, '2026-05-22 13:48:56', '2026-05-22 13:48:56'),
(13, 8, 'Order Update', 'Your order #ORD-6A10CDA6D3941 has been updated and current order status is shipped. Thank you for your patience!', 0, '2026-05-22 13:49:41', '2026-05-22 13:49:41'),
(14, 8, 'Order Update', 'Your order #ORD-6A10CDA6D3941 has been updated and current order status is delivered. Thank you for your patience!', 0, '2026-05-22 13:50:18', '2026-05-22 13:50:18'),
(15, 8, 'Order Confirmed', 'Your order has been successfully placed. Order ID: #ORD-6A10D0C1B08EF. Thank you for choosing us.', 0, '2026-05-22 13:55:14', '2026-05-22 13:55:14'),
(16, 8, 'Order Update', 'Your order #ORD-6A10D0C1B08EF has been updated and current order status is processing. Thank you for your patience!', 0, '2026-05-22 13:56:12', '2026-05-22 13:56:12'),
(17, 8, 'Order Confirmed', 'Your order has been successfully placed. Order ID: #ORD-6A10D1EF38CF8. Thank you for choosing us.', 0, '2026-05-22 14:00:15', '2026-05-22 14:00:15'),
(18, 8, 'Order Update', 'Your order #ORD-6A10D1EF38CF8 has been updated and current order status is processing. Thank you for your patience!', 0, '2026-05-22 14:01:07', '2026-05-22 14:01:07'),
(19, 8, 'Order Update', 'Your order #ORD-6A10D1EF38CF8 has been updated and current order status is shipped. Thank you for your patience!', 0, '2026-05-22 14:03:32', '2026-05-22 14:03:32'),
(20, 8, 'Order Update', 'Your order #ORD-6A10D1EF38CF8 has been updated and current order status is delivered. Thank you for your patience!', 0, '2026-05-22 14:03:38', '2026-05-22 14:03:38');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `address_id` bigint(20) UNSIGNED NOT NULL,
  `coupon_id` bigint(20) UNSIGNED DEFAULT NULL,
  `order_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `discount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `shipping_fee` decimal(10,2) NOT NULL DEFAULT '0.00',
  `tax` decimal(10,2) NOT NULL DEFAULT '0.00',
  `total` decimal(10,2) NOT NULL,
  `payment_method` enum('card','cash','paypal') COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_status` enum('pending','paid','failed','refunded') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `order_status` enum('pending','processing','shipped','delivered','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `tracking_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tracking_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `placed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `address_id`, `coupon_id`, `order_number`, `subtotal`, `discount`, `shipping_fee`, `tax`, `total`, `payment_method`, `payment_status`, `order_status`, `notes`, `tracking_number`, `tracking_url`, `placed_at`, `created_at`, `updated_at`) VALUES
(1, 5, 1, NULL, 'ORD-ZN3VRQMG', '1699.99', '29.00', '0.00', '170.00', '1840.99', 'card', 'paid', 'delivered', NULL, NULL, NULL, '2026-05-16 18:16:39', '2026-05-16 18:16:39', '2026-05-16 18:16:39'),
(2, 6, 1, NULL, 'ORD-BCJPNBDY', '3299.97', '40.00', '0.00', '330.00', '3589.97', 'card', 'paid', 'shipped', NULL, NULL, NULL, '2026-05-13 20:16:39', '2026-05-13 20:16:39', '2026-05-13 20:16:39'),
(3, 2, 1, NULL, 'ORD-TMY6STGE', '6699.95', '43.00', '0.00', '670.00', '7326.95', 'card', 'paid', 'shipped', NULL, NULL, NULL, '2026-05-11 10:16:39', '2026-05-11 10:16:39', '2026-05-11 10:16:39'),
(4, 2, 1, NULL, 'ORD-ITEXVPXJ', '10495.97', '15.00', '0.00', '1049.60', '11530.57', 'card', 'paid', 'shipped', NULL, NULL, NULL, '2026-05-12 06:16:39', '2026-05-12 06:16:39', '2026-05-12 06:16:39'),
(5, 6, 1, NULL, 'ORD-GGKP9ZOT', '4998.00', '35.00', '0.00', '499.80', '5462.80', 'card', 'paid', 'delivered', NULL, NULL, NULL, '2026-05-13 14:16:39', '2026-05-13 14:16:39', '2026-05-13 14:16:39'),
(6, 2, 1, NULL, 'ORD-WWEMTCVH', '6097.00', '44.00', '0.00', '609.70', '6662.70', 'card', 'paid', 'pending', NULL, NULL, NULL, '2026-05-06 22:16:39', '2026-05-06 22:16:39', '2026-05-06 22:16:39'),
(7, 5, 1, NULL, 'ORD-VSEHDEKG', '1137.00', '49.00', '0.00', '113.70', '1201.70', 'card', 'paid', 'pending', NULL, NULL, NULL, '2026-05-07 21:16:39', '2026-05-07 21:16:39', '2026-05-07 21:16:39'),
(8, 6, 1, NULL, 'ORD-ZAFJDGLA', '5256.97', '15.00', '0.00', '525.70', '5767.67', 'card', 'paid', 'delivered', NULL, NULL, NULL, '2026-05-11 03:16:39', '2026-05-11 03:16:39', '2026-05-11 03:16:39'),
(9, 6, 1, NULL, 'ORD-HYDOJLMQ', '8698.96', '15.00', '0.00', '869.90', '9553.86', 'card', 'paid', 'delivered', NULL, NULL, NULL, '2026-05-07 01:16:39', '2026-05-07 01:16:39', '2026-05-07 01:16:39'),
(10, 4, 1, NULL, 'ORD-F4GTZKFF', '6576.00', '13.00', '0.00', '657.60', '7220.60', 'card', 'paid', 'delivered', NULL, NULL, NULL, '2026-05-19 17:16:39', '2026-05-19 17:16:39', '2026-05-19 17:16:39'),
(11, 2, 1, NULL, 'ORD-1EPDXJCE', '758.00', '45.00', '0.00', '75.80', '788.80', 'card', 'paid', 'shipped', NULL, NULL, NULL, '2026-05-09 16:16:39', '2026-05-09 16:16:39', '2026-05-09 16:16:39'),
(12, 2, 1, NULL, 'ORD-72CI2PV9', '2499.00', '29.00', '0.00', '249.90', '2719.90', 'card', 'paid', 'processing', NULL, NULL, NULL, '2026-05-08 14:16:39', '2026-05-08 14:16:39', '2026-05-08 14:16:39'),
(13, 4, 1, NULL, 'ORD-RGS0GWFR', '4877.98', '34.00', '0.00', '487.80', '5331.78', 'card', 'paid', 'delivered', NULL, NULL, NULL, '2026-05-06 08:16:39', '2026-05-06 08:16:39', '2026-05-06 08:16:39'),
(14, 4, 1, NULL, 'ORD-MZNAZHBN', '5099.97', '34.00', '0.00', '510.00', '5575.97', 'card', 'paid', 'processing', NULL, NULL, NULL, '2026-05-19 00:16:39', '2026-05-19 00:16:39', '2026-05-19 00:16:39'),
(15, 4, 1, NULL, 'ORD-N4DOZETH', '5797.98', '33.00', '0.00', '579.80', '6344.78', 'card', 'paid', 'delivered', NULL, NULL, NULL, '2026-05-11 03:16:39', '2026-05-11 03:16:39', '2026-05-11 03:16:39'),
(16, 2, 1, NULL, 'ORD-CKK6VSMW', '4998.00', '44.00', '0.00', '499.80', '5453.80', 'card', 'paid', 'processing', NULL, NULL, NULL, '2026-05-17 23:16:39', '2026-05-17 23:16:39', '2026-05-17 23:16:39'),
(17, 4, 1, NULL, 'ORD-K6RNLELE', '1137.00', '31.00', '0.00', '113.70', '1219.70', 'card', 'paid', 'processing', NULL, NULL, NULL, '2026-05-16 18:16:39', '2026-05-16 18:16:39', '2026-05-16 18:16:39'),
(18, 6, 1, NULL, 'ORD-GPHLXPCE', '1099.99', '34.00', '0.00', '110.00', '1175.99', 'card', 'paid', 'delivered', NULL, NULL, NULL, '2026-05-19 05:16:39', '2026-05-19 05:16:39', '2026-05-19 05:16:39'),
(19, 5, 1, NULL, 'ORD-GHDETEMM', '8295.98', '33.00', '0.00', '829.60', '9092.58', 'card', 'paid', 'delivered', NULL, NULL, NULL, '2026-05-11 18:16:39', '2026-05-11 18:16:39', '2026-05-11 18:16:39'),
(20, 4, 1, NULL, 'ORD-Q0PYZOVS', '4775.00', '11.00', '0.00', '477.50', '5241.50', 'card', 'paid', 'pending', NULL, NULL, NULL, '2026-05-19 12:16:39', '2026-05-19 12:16:39', '2026-05-19 12:16:39'),
(21, 2, 1, NULL, 'ORD-S34FYREZ', '9298.96', '47.00', '0.00', '929.90', '10181.86', 'card', 'paid', 'processing', NULL, NULL, NULL, '2026-05-16 09:16:39', '2026-05-16 09:16:39', '2026-05-16 09:16:39'),
(22, 4, 1, NULL, 'ORD-KAO9LD7F', '3156.00', '47.00', '0.00', '315.60', '3424.60', 'card', 'paid', 'pending', NULL, NULL, NULL, '2026-05-06 08:16:39', '2026-05-06 08:16:39', '2026-05-06 08:16:39'),
(23, 2, 1, NULL, 'ORD-UT5FTQ5C', '1099.00', '18.00', '0.00', '109.90', '1190.90', 'card', 'paid', 'pending', NULL, NULL, NULL, '2026-05-16 16:16:39', '2026-05-16 16:16:39', '2026-05-16 16:16:39'),
(24, 6, 1, NULL, 'ORD-0M46HYXI', '3297.00', '43.00', '0.00', '329.70', '3583.70', 'card', 'paid', 'processing', NULL, NULL, NULL, '2026-05-19 06:16:39', '2026-05-19 06:16:39', '2026-05-19 06:16:39'),
(25, 5, 1, NULL, 'ORD-FRAORRMW', '15996.95', '32.00', '0.00', '1599.70', '17564.65', 'card', 'paid', 'pending', NULL, NULL, NULL, '2026-05-17 12:16:39', '2026-05-17 12:16:39', '2026-05-17 12:16:39'),
(27, 7, 9, NULL, 'ORD-6A0FEA826F335', '599.00', '0.00', '0.00', '59.90', '658.90', 'cash', 'pending', 'processing', NULL, NULL, NULL, '2026-05-21 21:32:50', '2026-05-21 21:32:50', '2026-05-21 21:36:54'),
(28, 7, 10, NULL, 'ORD-6A0FEAB2DD8D9', '1213.00', '0.00', '0.00', '121.30', '1334.30', 'cash', 'pending', 'pending', NULL, NULL, NULL, '2026-05-21 21:33:38', '2026-05-21 21:33:38', '2026-05-21 21:33:38'),
(30, 7, 12, NULL, 'ORD-6A0FF004C23B4', '9999.00', '0.00', '0.00', '999.90', '10998.90', 'cash', 'pending', 'pending', NULL, NULL, NULL, '2026-05-21 21:56:20', '2026-05-21 21:56:20', '2026-05-21 21:56:20'),
(31, 7, 13, NULL, 'ORD-6A100CBEA1D4E', '14.00', '0.00', '0.00', '1.40', '15.40', 'card', 'paid', 'delivered', NULL, NULL, NULL, '2026-05-21 23:58:54', '2026-05-21 23:58:54', '2026-05-22 00:24:55'),
(32, 7, 14, NULL, 'ORD-6A100E5B16869', '9999.00', '0.00', '0.00', '999.90', '10998.90', 'card', 'paid', 'delivered', NULL, NULL, NULL, '2026-05-22 00:05:47', '2026-05-22 00:05:47', '2026-05-22 00:21:47'),
(33, 7, 15, NULL, 'ORD-6A102361911F1', '14.00', '0.00', '0.00', '1.40', '15.40', 'paypal', 'paid', 'pending', NULL, NULL, NULL, '2026-05-22 01:35:29', '2026-05-22 01:35:29', '2026-05-22 01:35:29'),
(34, 7, 16, NULL, 'ORD-6A10244F06DD9', '78.00', '0.00', '0.00', '7.80', '85.80', 'paypal', 'paid', 'pending', NULL, NULL, NULL, '2026-05-22 01:39:27', '2026-05-22 01:39:27', '2026-05-22 01:39:27'),
(35, 8, 19, NULL, 'ORD-6A10CDA6D3941', '14.00', '0.00', '0.00', '1.40', '15.40', 'cash', 'paid', 'delivered', NULL, NULL, NULL, '2026-05-22 13:41:58', '2026-05-22 13:41:58', '2026-05-22 13:50:18'),
(36, 8, 20, 1, 'ORD-6A10D0C1B08EF', '10067.00', '2013.40', '0.00', '805.36', '8858.96', 'card', 'paid', 'processing', 'discount', NULL, NULL, '2026-05-22 13:55:13', '2026-05-22 13:55:13', '2026-05-22 13:56:12'),
(37, 8, 21, NULL, 'ORD-6A10D1EF38CF8', '82.00', '0.00', '0.00', '8.20', '90.20', 'paypal', 'paid', 'delivered', NULL, NULL, NULL, '2026-05-22 14:00:15', '2026-05-22 14:00:15', '2026-05-22 14:03:38');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `variant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `variant_id`, `quantity`, `price`, `total`, `created_at`, `updated_at`) VALUES
(1, 1, 3, NULL, 1, '1699.99', '1699.99', '2026-05-16 18:16:39', '2026-05-16 18:16:39'),
(2, 2, 1, NULL, 3, '1099.99', '3299.97', '2026-05-13 20:16:39', '2026-05-13 20:16:39'),
(3, 3, 1, NULL, 2, '1099.99', '2199.98', '2026-05-11 10:16:39', '2026-05-11 10:16:39'),
(4, 3, 1, NULL, 1, '1099.99', '1099.99', '2026-05-11 10:16:39', '2026-05-11 10:16:39'),
(5, 3, 3, NULL, 2, '1699.99', '3399.98', '2026-05-11 10:16:39', '2026-05-11 10:16:39'),
(6, 4, 1, NULL, 3, '1099.99', '3299.97', '2026-05-12 06:16:39', '2026-05-12 06:16:39'),
(7, 4, 6, NULL, 2, '2499.00', '4998.00', '2026-05-12 06:16:39', '2026-05-12 06:16:39'),
(8, 4, 4, NULL, 2, '1099.00', '2198.00', '2026-05-12 06:16:39', '2026-05-12 06:16:39'),
(9, 5, 6, NULL, 2, '2499.00', '4998.00', '2026-05-13 14:16:39', '2026-05-13 14:16:39'),
(10, 6, 4, NULL, 1, '1099.00', '1099.00', '2026-05-06 22:16:39', '2026-05-06 22:16:39'),
(11, 6, 6, NULL, 2, '2499.00', '4998.00', '2026-05-06 22:16:39', '2026-05-06 22:16:39'),
(12, 7, 5, NULL, 3, '379.00', '1137.00', '2026-05-07 21:16:39', '2026-05-07 21:16:39'),
(13, 8, 1, NULL, 3, '1099.99', '3299.97', '2026-05-11 03:16:39', '2026-05-11 03:16:39'),
(14, 8, 5, NULL, 2, '379.00', '758.00', '2026-05-11 03:16:39', '2026-05-11 03:16:39'),
(15, 8, 2, NULL, 1, '1199.00', '1199.00', '2026-05-11 03:16:39', '2026-05-11 03:16:39'),
(16, 9, 6, NULL, 1, '2499.00', '2499.00', '2026-05-07 01:16:39', '2026-05-07 01:16:39'),
(17, 9, 3, NULL, 3, '1699.99', '5099.97', '2026-05-07 01:16:39', '2026-05-07 01:16:39'),
(18, 9, 1, NULL, 1, '1099.99', '1099.99', '2026-05-07 01:16:39', '2026-05-07 01:16:39'),
(19, 10, 6, NULL, 2, '2499.00', '4998.00', '2026-05-19 17:16:39', '2026-05-19 17:16:39'),
(20, 10, 2, NULL, 1, '1199.00', '1199.00', '2026-05-19 17:16:39', '2026-05-19 17:16:39'),
(21, 10, 5, NULL, 1, '379.00', '379.00', '2026-05-19 17:16:39', '2026-05-19 17:16:39'),
(22, 11, 5, NULL, 2, '379.00', '758.00', '2026-05-09 16:16:39', '2026-05-09 16:16:39'),
(23, 12, 6, NULL, 1, '2499.00', '2499.00', '2026-05-08 14:16:39', '2026-05-08 14:16:39'),
(24, 13, 4, NULL, 1, '1099.00', '1099.00', '2026-05-06 08:16:39', '2026-05-06 08:16:39'),
(25, 13, 5, NULL, 1, '379.00', '379.00', '2026-05-06 08:16:39', '2026-05-06 08:16:39'),
(26, 13, 3, NULL, 2, '1699.99', '3399.98', '2026-05-06 08:16:39', '2026-05-06 08:16:39'),
(27, 14, 3, NULL, 3, '1699.99', '5099.97', '2026-05-19 00:16:39', '2026-05-19 00:16:39'),
(28, 15, 3, NULL, 2, '1699.99', '3399.98', '2026-05-11 03:16:39', '2026-05-11 03:16:39'),
(29, 15, 2, NULL, 2, '1199.00', '2398.00', '2026-05-11 03:16:39', '2026-05-11 03:16:39'),
(30, 16, 6, NULL, 2, '2499.00', '4998.00', '2026-05-17 23:16:39', '2026-05-17 23:16:39'),
(31, 17, 5, NULL, 2, '379.00', '758.00', '2026-05-16 18:16:39', '2026-05-16 18:16:39'),
(32, 17, 5, NULL, 1, '379.00', '379.00', '2026-05-16 18:16:39', '2026-05-16 18:16:39'),
(33, 18, 1, NULL, 1, '1099.99', '1099.99', '2026-05-19 05:16:39', '2026-05-19 05:16:39'),
(34, 19, 2, NULL, 3, '1199.00', '3597.00', '2026-05-11 18:16:39', '2026-05-11 18:16:39'),
(35, 19, 6, NULL, 1, '2499.00', '2499.00', '2026-05-11 18:16:39', '2026-05-11 18:16:39'),
(36, 19, 1, NULL, 2, '1099.99', '2199.98', '2026-05-11 18:16:39', '2026-05-11 18:16:39'),
(37, 20, 5, NULL, 1, '379.00', '379.00', '2026-05-19 12:16:39', '2026-05-19 12:16:39'),
(38, 20, 4, NULL, 2, '1099.00', '2198.00', '2026-05-19 12:16:39', '2026-05-19 12:16:39'),
(39, 20, 4, NULL, 2, '1099.00', '2198.00', '2026-05-19 12:16:39', '2026-05-19 12:16:39'),
(40, 21, 3, NULL, 3, '1699.99', '5099.97', '2026-05-16 09:16:39', '2026-05-16 09:16:39'),
(41, 21, 6, NULL, 1, '2499.00', '2499.00', '2026-05-16 09:16:39', '2026-05-16 09:16:39'),
(42, 21, 3, NULL, 1, '1699.99', '1699.99', '2026-05-16 09:16:39', '2026-05-16 09:16:39'),
(43, 22, 5, NULL, 2, '379.00', '758.00', '2026-05-06 08:16:39', '2026-05-06 08:16:39'),
(44, 22, 2, NULL, 2, '1199.00', '2398.00', '2026-05-06 08:16:39', '2026-05-06 08:16:39'),
(45, 23, 4, NULL, 1, '1099.00', '1099.00', '2026-05-16 16:16:39', '2026-05-16 16:16:39'),
(46, 24, 4, NULL, 3, '1099.00', '3297.00', '2026-05-19 06:16:39', '2026-05-19 06:16:39'),
(47, 25, 3, NULL, 3, '1699.99', '5099.97', '2026-05-17 12:16:39', '2026-05-17 12:16:39'),
(48, 25, 6, NULL, 3, '2499.00', '7497.00', '2026-05-17 12:16:39', '2026-05-17 12:16:39'),
(49, 25, 3, NULL, 2, '1699.99', '3399.98', '2026-05-17 12:16:39', '2026-05-17 12:16:39'),
(53, 27, 18, NULL, 1, '599.00', '599.00', '2026-05-21 21:32:50', '2026-05-21 21:32:50'),
(54, 28, 16, NULL, 1, '14.00', '14.00', '2026-05-21 21:33:38', '2026-05-21 21:33:38'),
(55, 28, 2, NULL, 1, '1199.00', '1199.00', '2026-05-21 21:33:38', '2026-05-21 21:33:38'),
(57, 30, 14, NULL, 1, '9999.00', '9999.00', '2026-05-21 21:56:20', '2026-05-21 21:56:20'),
(58, 31, 16, NULL, 1, '14.00', '14.00', '2026-05-21 23:58:55', '2026-05-21 23:58:55'),
(59, 32, 14, NULL, 1, '9999.00', '9999.00', '2026-05-22 00:05:47', '2026-05-22 00:05:47'),
(60, 33, 16, NULL, 1, '14.00', '14.00', '2026-05-22 01:35:29', '2026-05-22 01:35:29'),
(61, 34, 11, NULL, 1, '78.00', '78.00', '2026-05-22 01:39:27', '2026-05-22 01:39:27'),
(62, 35, 16, NULL, 1, '14.00', '14.00', '2026-05-22 13:41:58', '2026-05-22 13:41:58'),
(63, 36, 8, NULL, 1, '68.00', '68.00', '2026-05-22 13:55:14', '2026-05-22 13:55:14'),
(64, 36, 14, NULL, 1, '9999.00', '9999.00', '2026-05-22 13:55:14', '2026-05-22 13:55:14'),
(65, 37, 9, NULL, 1, '82.00', '82.00', '2026-05-22 14:00:15', '2026-05-22 14:00:15');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `payment_method` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `transaction_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `currency` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'USD',
  `status` enum('pending','completed','failed','refunded') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `paid_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `order_id`, `payment_method`, `transaction_id`, `amount`, `currency`, `status`, `paid_at`, `created_at`, `updated_at`) VALUES
(1, 31, 'card', 'pi_3TZnyqCXbPPKAWay1launvGR', '15.40', 'USD', 'completed', '2026-05-21 23:58:55', '2026-05-21 23:58:55', '2026-05-21 23:58:55'),
(2, 32, 'card', 'pi_3TZo5VCXbPPKAWay0fCeaKgz', '10998.90', 'USD', 'completed', '2026-05-22 00:05:47', '2026-05-22 00:05:47', '2026-05-22 00:05:47'),
(3, 33, 'paypal', '66H58331LP2246835', '15.40', 'USD', 'completed', '2026-05-22 01:35:29', '2026-05-22 01:35:29', '2026-05-22 01:35:29'),
(4, 34, 'paypal', '8E298745U6474992W', '85.80', 'USD', 'completed', '2026-05-22 01:39:27', '2026-05-22 01:39:27', '2026-05-22 01:39:27'),
(5, 36, 'card', 'pi_3Ta12CCXbPPKAWay1LUWKWAB', '8858.96', 'USD', 'completed', '2026-05-22 13:55:14', '2026-05-22 13:55:14', '2026-05-22 13:55:14'),
(6, 37, 'paypal', '32822172BM784180K', '90.20', 'USD', 'completed', '2026-05-22 14:00:15', '2026-05-22 14:00:15', '2026-05-22 14:00:15');

-- --------------------------------------------------------

--
-- Table structure for table `payment_settings`
--

CREATE TABLE `payment_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `group` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payment_settings`
--

INSERT INTO `payment_settings` (`id`, `key`, `group`, `value`, `created_at`, `updated_at`) VALUES
(1, 'stripe_publishable_key', 'payment', 'pk_test_vIQ4bvsZlYdFP9YEL4H6ikyy', '2026-05-19 22:16:39', '2026-05-22 00:40:28'),
(2, 'stripe_secret_key', 'payment', 'sk_test_mnT9JSEucLntq5fFi5hdNlce', '2026-05-19 22:16:39', '2026-05-22 00:40:28'),
(3, 'paypal_client_id', 'payment', 'AQMRQtOBfmLRHYcdej0aecaoWEtbojaZhnK2zMQbfZcgAVx_xyfHwiTByWINCxGZOrJ2Zbg4HRTBLu92', '2026-05-19 22:16:39', '2026-05-22 00:40:28'),
(4, 'paypal_client_secret', 'payment', 'ENdIpy9EnU5dh_-QP7duYTy_mIr35KZ4eIbqmmNt_etcjiJZiE5WR1xJGOHJZYqKrB-ZaloDBp3S4zIT', '2026-05-19 22:16:39', '2026-05-22 00:40:28'),
(5, 'currency', 'payment', 'USD', '2026-05-19 22:16:39', '2026-05-22 00:40:28'),
(6, 'tax_rate', 'payment', '10', '2026-05-19 22:16:39', '2026-05-22 00:40:28');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `brand_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sku` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `short_description` text COLLATE utf8mb4_unicode_ci,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `price` decimal(10,2) NOT NULL,
  `sale_price` decimal(10,2) DEFAULT NULL,
  `stock` int(11) NOT NULL DEFAULT '0',
  `thumbnail` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `weight` decimal(8,2) DEFAULT NULL,
  `warranty` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `featured` tinyint(1) NOT NULL DEFAULT '0',
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `views` int(11) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `brand_id`, `name`, `slug`, `sku`, `short_description`, `description`, `price`, `sale_price`, `stock`, `thumbnail`, `weight`, `warranty`, `featured`, `status`, `views`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 'Samsung Galaxy S24 Ultra', 'samsung-galaxy-s24-ultra', 'SM-S928B', 'The ultimate Galaxy experience with AI features', 'Experience the future of smartphones with Samsung Galaxy S24 Ultra featuring advanced AI capabilities.', '1199.99', '1099.99', 50, 'products/jQj6rfAeoKfiYyf6nHUXH1NZCy1cwi0dIZkGFknc.jpg', '0.23', '1 Year', 1, 'active', 1011, '2026-05-19 22:16:39', '2026-05-22 13:34:34'),
(2, 1, 1, 'iPhone 15 Pro Max', 'iphone-15-pro-max', 'IP15PM-256', 'Titanium design with A17 Pro chip', 'The most powerful iPhone ever with titanium design and advanced camera system.', '1199.00', NULL, 30, 'products/o40pUvGCMltaAmVnrV0NPKif9z5A2rNjB2Lo7CMI.jpg', '0.22', '1 Year', 1, 'active', 1501, '2026-05-19 22:16:39', '2026-05-22 13:50:55'),
(3, 2, 5, 'Dell XPS 15', 'dell-xps-15', 'XPS-15-9530', 'Premium Windows laptop with stunning display', 'Dell XPS 15 features a beautiful 15.6-inch display and powerful performance.', '1899.99', '1699.99', 20, 'products/Cv9FW3syasaueOIYUbK7pCXwCqHePljA9F3nYBEs.jpg', '1.85', '2 Year', 1, 'active', 801, '2026-05-19 22:16:39', '2026-05-21 17:29:18'),
(4, 3, 1, 'iPad Pro 12.9', 'ipad-pro-129', 'IPAD-PRO-12-256', 'Ultimate iPad experience with M2 chip', 'The most advanced iPad ever with M2 chip and Liquid Retina XDR display.', '1099.00', NULL, 25, 'products/1hwYWZGiUFfC0A5KIiiG9ULRZEwdbfMbwcpBTJqz.png', '0.68', '1 Year', 1, 'active', 616, '2026-05-19 22:16:39', '2026-05-22 13:51:12'),
(5, 4, 7, 'Bose QuietComfort Ultra', 'bose-quietcomfort-ultra', 'QC-ULTRA-001', 'Premium noise-cancelling headphones', 'World-class noise cancellation and immersive audio experience.', '429.00', '379.00', 40, 'products/tKKOA7UlgQAIHmLbnJI3hlPe4TgCThkbpprBeCgU.jpg', '0.25', '2 Year', 1, 'active', 901, '2026-05-19 22:16:39', '2026-05-21 20:06:00'),
(6, 5, 8, 'Canon EOS R6 Mark II', 'canon-eos-r6-mark-ii', 'EOS-R6-II', 'Full-frame mirrorless camera', 'Professional full-frame mirrorless camera with advanced features.', '2499.00', NULL, 10, 'products/pmH4DuJprThai7u6W7Cy3mfWofNesZ38aAva6IzB.jpg', '0.67', '2 Year', 1, 'active', 400, '2026-05-19 22:16:39', '2026-05-20 00:39:03'),
(7, 2, 6, 'HP,Spectre x360, Pavilion 14', 'hpspectre-x360-pavilion-14', 'SKU-12345QWERT', 'HP,Spectre x360, Pavilion 14', '<p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"op-productShop-title fs-24 fs-24-four mb-10\" href=\"https://omers-multipurpose-e-commerce-html.vercel.app/shop-details-one.html\"><strong>HP,Spectre x360, Pavilion 14</strong></a></p>', '78.00', '78.00', 100, 'products/iK7wJlRyIAD476KJA1A7EGcYXdzuKS3jpdrHoW1S.webp', '1.80', '1 year', 0, 'active', 2, '2026-05-20 21:56:17', '2026-05-22 00:25:50'),
(8, 4, 9, 'Beats – Studio Pro, Fit Pro', 'beats-studio-pro-fit-pro', 'SKU-12345QWERT123', 'Beats – Studio Pro, Fit Pro', '<p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"op-productShop-title fs-24 fs-24-four mb-10\" href=\"https://omers-multipurpose-e-commerce-html.vercel.app/shop-details-one.html\"><strong>Beats – Studio Pro, Fit Pro</strong></a></p>', '68.00', '68.00', 200, 'products/2Jex8mjQqLWEibETlg9dAEfUpiclhbEMHJFf4F1g.jpg', '0.28', '1 year', 0, 'active', 1, '2026-05-20 21:58:10', '2026-05-22 13:52:46'),
(9, 1, 10, 'Redmi Note 13 Pro – Xiaomi', 'redmi-note-13-pro-xiaomi', 'SKU-12345QWERT124', 'Redmi Note 13 Pro – Xiaomi', '<p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"op-productShop-title fs-24 fs-24-four mb-10\" href=\"https://omers-multipurpose-e-commerce-html.vercel.app/shop-details-one.html\"><strong>Redmi Note 13 Pro – Xiaomi</strong></a></p>', '82.00', '82.00', 70, 'products/Hsomk86cBBhZP7KagWQaHQGNmatE8jql8jyBuxKf.jpg', '0.31', '1 year', 0, 'active', 6, '2026-05-20 22:01:12', '2026-05-22 14:04:41'),
(11, 7, 2, 'Galaxy Watch 6 Classic', 'galaxy-watch-6-classic', 'SKU-12345QWERT125', 'Galaxy Watch 6 Classic', '<p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"op-productShop-title fs-24 fs-24-four mb-10\" href=\"https://omers-multipurpose-e-commerce-html.vercel.app/shop-details-one.html\"><strong>Galaxy Watch 6 Classic</strong></a></p>', '78.00', '78.00', 34, 'products/3ObvCwBPgtcGxcNGsBDIz3LYqZ0n2r5e9hGYVAjb.png', '0.28', '1 year', 0, 'active', 8, '2026-05-20 22:10:21', '2026-05-22 02:12:08'),
(12, 1, 2, 'Samsung Galaxy Z Fold7 5G 512GB', 'samsung-galaxy-z-fold7-5g-512gb', 'SM-F966B', 'Samsung Galaxy Z Fold7 5G 512GB', '<ul><li><p><strong>Main Display:</strong> 7.6-inch QXGA+ (2176 × 1812) Dynamic AMOLED 2X, 120Hz</p></li><li><p><strong>Cover Display:</strong> 6.2-inch HD+ Dynamic AMOLED 2X, 120Hz</p></li><li><p><strong>Processor:</strong> Snapdragon 8 Gen series (flagship-class, octa-core)</p></li><li><p><strong>Memory / Storage:</strong> 12GB RAM + 512GB internal storage</p></li><li><p><strong>Rear Camera:</strong> 50MP (Wide) + 12MP (Ultra-Wide) + 10MP (Telephoto, 3x Optical Zoom)</p></li><li><p><strong>Front Cameras:</strong> 10MP (Cover) + 4MP (Under-Display Main Screen)</p></li><li><p><strong>Battery:</strong> 4400mAh (typical)</p></li><li><p><strong>Charging:</strong> 25W wired fast charging, Fast Wireless Charging supported, Wireless PowerShare</p></li><li><p><strong>Connectivity:</strong> 5G, Dual SIM (Nano + eSIM), Wi-Fi 6E, Bluetooth 5.3, NFC, USB-C</p></li><li><p><strong>Build:</strong> Armor Aluminum frame, Gorilla Glass Victus (cover), IPX8 water resistance</p></li><li><p><strong>OS:</strong> Android with Samsung One UI</p></li><li><p><strong>Biometrics:</strong> Side-mounted fingerprint sensor</p></li><li><p><strong>S Pen:</strong> S Pen Fold Edition support (sold separately)</p></li></ul><p></p>', '788.00', '788.00', 59, 'products/RQpHJH1OrIqx7JFsOTjlNEUlHlwg1Es0iVY9rkd7.jpg', '0.31', '1 year', 0, 'active', 0, '2026-05-20 22:47:22', '2026-05-20 22:47:22'),
(13, 2, 11, 'Huawei MateBook D16', 'huawei-matebook-d16', 'SKU-12345QWERT126', 'Huawei MateBook D16 | 16\" IPS | i5-12450H | UHD Graphics | 16GB RAM | 512GB SSD | WIN 11', '<h1><strong>Huawei MateBook D16 | 16\" IPS | i5-12450H | UHD Graphics | 16GB RAM | 512GB SSD | WIN 11</strong></h1><p></p>', '799.00', '799.00', 40, 'products/5kUpD7bVwStBG1MCHtHYqw8Zt2YFyKC9DZteb41J.webp', '1.12', '1 year', 0, 'active', 1, '2026-05-21 02:17:16', '2026-05-21 23:31:29'),
(14, 2, 1, 'Mac Studio', 'mac-studio', 'SKU-12345QWERT127', 'Mac Studio', '<h1><strong>Mac Studio</strong></h1><p></p>', '9999.00', '9999.00', 56, 'products/mnPc502yQOsFhpuy8WrQxE122UFpC82pOBZDtl6t.webp', '1.60', '1 year', 0, 'active', 32, '2026-05-21 02:22:09', '2026-05-22 13:51:07'),
(15, 7, 1, 'Apple Watch Ultra 3 Alpine Loop', 'apple-watch-ultra-3-alpine-loop', 'SKU-12345QWERT129', 'Apple Watch Ultra 3 Alpine Loop', '<p><strong>Apple Watch Ultra 3 Alpine Loop</strong></p>', '299.00', '299.00', 45, 'products/HcDZR5FNcST2zWqgmc1r7Mx2xXwmpxu1FhGZIk4e.webp', '0.29', '1 year', 0, 'active', 2, '2026-05-21 02:29:14', '2026-05-21 20:05:28'),
(16, 4, 1, 'AirPods Pro 3', 'airpods-pro-3', 'SKU-12345QWERT12A', 'AirPods Pro 3   The world’s best in-ear Active Noise', '<p>AirPods Pro 3   The world’s best in-ear Active Noise</p>', '14.00', '14.00', 454, 'products/RVkAREmxdn6UaF0slUsBQXbxLldx7hEnAZ5p3GHi.webp', '0.16', '1 year', 0, 'active', 45, '2026-05-21 02:38:24', '2026-05-22 13:58:21'),
(17, 8, 2, '27\" Odyssey OLED G8 G80SH 4K 240Hz Gaming Monitor', '27-odyssey-oled-g8-g80sh-4k-240hz-gaming-monitor', 'SKU-12345QWERT124de', '27\" Odyssey OLED G8 G80SH 4K 240Hz Gaming Monitor', '<h1>27\" Odyssey OLED G8 G80SH 4K 240Hz Gaming Monitor</h1><p></p>', '499.00', '499.00', 34, 'products/oglk0VDZwop9K84ViWUiwG7yf4eY93XpOXDr72Us.jpg', '1.80', '1 year', 0, 'active', 4, '2026-05-21 02:56:21', '2026-05-21 21:13:17'),
(18, 7, 2, 'Galaxy Watch8 Classic (Bluetooth, 46 mm)', 'galaxy-watch8-classic-bluetooth-46-mm', 'SKU-12345QWERT12456', 'Galaxy Watch8 Classic (Bluetooth, 46 mm)', '<p><a target=\"_blank\" rel=\"noopener noreferrer nofollow\" class=\"pd21-product-card__name\" href=\"https://www.samsung.com/ph/watches/galaxy-watch/galaxy-watch8-classic-46mm-white-bluetooth-sm-l500nzwaasa/\"><strong>Galaxy Watch8 Classic (Bluetooth, 46 mm)</strong></a></p>', '599.00', '599.00', 234, 'products/xHF7ljgC3k5LbraB0eozu0abUcicLInkJhAJhhrm.jpg', '0.17', '1 year', 0, 'active', 15, '2026-05-21 02:59:36', '2026-05-22 13:34:21'),
(19, 1, 2, 'Samsung Galaxy Z Fold 6', 'samsung-galaxy-z-fold-6', 'SMS-ZFOLD6', 'Foldable smartphone with multitasking power', 'Samsung Galaxy Z Fold 6 combines tablet productivity with flagship smartphone performance.', '1899.99', '1799.99', 22, 'products/0XGUwfkp2PQnPTSUYz7X7AzUroPV7xuQrMKUOxTa.jpg', '0.25', '1 Year', 1, 'active', 720, '2026-05-20 03:01:00', '2026-05-21 16:28:24'),
(20, 1, 4, 'Xiaomi 14 Ultra', 'xiaomi-14-ultra', 'XM-14ULTRA', 'Flagship Xiaomi smartphone with Leica camera', 'Xiaomi 14 Ultra offers advanced photography features and blazing-fast performance.', '1099.99', '999.99', 40, 'products/QWw3bXVqIOcfZkbAWmdiErXarh7FIKibBdUFcjDn.png', '0.23', '1 Year', 1, 'active', 481, '2026-05-20 03:02:00', '2026-05-21 17:30:09'),
(21, 1, 4, 'Google Pixel 9 Pro', 'google-pixel-9-pro', 'GGL-PXL9PRO', 'AI-powered smartphone from Google', 'Pixel 9 Pro delivers exceptional photography and pure Android experience.', '1099.99', '1049.99', 38, 'products/d1uUZzbhUogIMDMrCYOUHkuqP5TOx7mAgj9aPX8D.webp', '0.21', '1 Year', 1, 'active', 520, '2026-05-20 03:03:00', '2026-05-21 16:27:18'),
(22, 2, 1, 'MacBook Pro 16 M3 Max', 'macbook-pro-16-m3-max', 'APL-MBP16M3', 'Professional laptop with Apple M3 Max chip', 'MacBook Pro 16 delivers unmatched performance for creators and developers.', '3499.99', '3349.99', 15, 'products/omuJ3mPV7Vn6tFJkNBbUzgo1Wy1IHTstXItZqPs3.jpg', '2.10', '1 Year', 1, 'active', 950, '2026-05-20 03:04:00', '2026-05-21 16:21:07'),
(23, 2, 5, 'Lenovo Legion Pro 7', 'lenovo-legion-pro-7', 'LNV-LGPRO7', 'Gaming laptop with RTX graphics', 'Legion Pro 7 combines high refresh display and RTX graphics for gaming.', '2399.99', '2199.99', 18, 'products/TlHpGiaQ3XDcTetFQJSWaomwYIwnmzVk4P8htGyV.jpg', '2.80', '2 Years', 1, 'active', 430, '2026-05-20 03:05:00', '2026-05-21 16:26:31'),
(24, 2, 5, 'Dell Inspiron 14', 'dell-inspiron-14', 'DLL-INS14', 'Reliable laptop for everyday use', 'Dell Inspiron 14 is designed for students and office productivity.', '699.99', '649.99', 55, 'products/Tewdh0JdTFJBTO1ohYSI86x2RfJV1LBhUwCXlE7C.webp', '1.60', '1 Year', 0, 'active', 220, '2026-05-20 03:06:00', '2026-05-21 16:25:51'),
(25, 2, 5, 'Asus ZenBook 14 OLED', 'asus-zenbook-14-oled', 'ASUS-ZB14OLED', 'Slim OLED ultrabook laptop', 'ZenBook 14 OLED offers vibrant visuals and lightweight portability.', '1199.99', '1099.99', 28, 'products/lqf1HW8Xud4oohUTEUULobT4SXvhH7FInSgbdcKC.jpg', '1.35', '2 Years', 1, 'active', 390, '2026-05-20 03:07:00', '2026-05-21 16:25:15'),
(26, 7, 3, 'Sony WF-1000XM5', 'sony-wf-1000xm5', 'SNY-WF1000XM5', 'Premium wireless earbuds', 'Sony WF-1000XM5 provides industry-leading noise cancellation in compact earbuds.', '299.99', '269.99', 70, 'products/2RyaEWg5xVcTN4d4iAMH5QeS193CTOvXzhGZi73P.webp', '0.05', '1 Year', 1, 'active', 610, '2026-05-20 03:08:00', '2026-05-21 16:24:36'),
(27, 4, 7, 'Bose QuietComfort Ultra 2', 'bose-quietcomfort-ultra-2', 'BOSE-QCULTRA', 'High-end noise cancelling headphones-2', 'Bose QuietComfort Ultra delivers premium comfort and immersive audio.', '429.99', '399.99', 32, 'products/yyNMyctHhs2gXkAcsUk4Ih6KhTo188ux121cOQWw.jpg', '0.24', '1 Year', 1, 'active', 410, '2026-05-20 03:09:00', '2026-05-21 16:23:04'),
(28, 4, 7, 'JBL Flip 6', 'jbl-flip-6', 'JBL-FLIP6', 'Portable waterproof Bluetooth speaker', 'JBL Flip 6 offers powerful sound in a rugged portable design.', '149.99', '129.99', 90, 'products/Iqwmr99mNOd80G2PYsbovKocDQjHbv65851U43wE.webp', '0.55', '1 Year', 0, 'active', 310, '2026-05-20 03:10:00', '2026-05-21 16:20:12'),
(29, 8, 4, 'LG NanoCell 65 Inch TV', 'lg-nanocell-65-inch-tv', 'LG-NANO65', '4K Smart TV with vivid colors', 'LG NanoCell TV provides immersive entertainment and smart streaming features.', '1199.99', '1099.99', 20, 'products/DdZPrr6CSTbROruVCQ2PhzwnpMiVWdF97AQVhWsT.jpg', '17.40', '2 Years', 0, 'active', 275, '2026-05-20 03:11:00', '2026-05-21 16:19:26'),
(30, 8, 2, 'Samsung Crystal UHD 75', 'samsung-crystal-uhd-75', 'SMS-UHD75', 'Large-screen 4K UHD TV', 'Samsung Crystal UHD TV offers crystal clear visuals and smart connectivity.', '1399.99', '1299.99', 18, 'products/6WM3Nz2xBd8CipAcibeuzK62EOoJTkWNzy0SYBel.jpg', '21.30', '2 Years', 1, 'active', 340, '2026-05-20 03:12:00', '2026-05-21 16:18:52'),
(31, 5, 8, 'Canon EOS R50', 'canon-eos-r50', 'CNN-R50', 'Compact mirrorless camera', 'Canon EOS R50 is ideal for vloggers and photography beginners.', '899.99', '849.99', 26, 'products/6gQx5TfZ4TMvJOw393wqtHGY5tN02Xw2iquwvdcO.jpg', '0.56', '1 Year', 0, 'active', 180, '2026-05-20 03:13:00', '2026-05-21 16:18:02'),
(32, 5, 3, 'Sony Alpha A7 IV', 'sony-alpha-a7-iv', 'SNY-A7IV', 'Professional full-frame mirrorless camera', 'Sony Alpha A7 IV delivers stunning image quality and advanced autofocus.', '2499.99', '2399.99', 14, 'products/AaalZZOOqVjdKRPPuWHgGbIcK11nObAaw9pauZWI.jpg', '0.66', '1 Year', 1, 'active', 620, '2026-05-20 03:14:00', '2026-05-21 16:17:28'),
(33, 6, 3, 'Nintendo Switch OLED', 'nintendo-switch-oled', 'NTD-SWOLED', 'Portable gaming console with OLED display', 'Nintendo Switch OLED enhances portable gaming with vibrant visuals.', '349.99', '329.99', 65, 'products/pF2oS4bXxNVeJHjrup8arfrg7EBBfqyQGtWD3IdJ.webp', '0.42', '1 Year', 1, 'active', 780, '2026-05-20 03:15:00', '2026-05-21 16:16:12'),
(34, 6, 3, 'PlayStation Portal', 'playstation-portal', 'SONY-PSPORTAL', 'Remote gaming handheld device', 'PlayStation Portal lets you stream PS5 games anywhere at home.', '249.99', '229.99', 40, 'products/57dpZeN3aXRV6Ff5IVclkHfbmmT2oIB2bVFIlAVH.webp', '0.53', '1 Year', 0, 'active', 290, '2026-05-20 03:16:00', '2026-05-21 16:15:29'),
(35, 8, 3, 'Razer DeathAdder V3', 'razer-deathadder-v3', 'RZR-DAV3', 'Ergonomic gaming mouse', 'Razer DeathAdder V3 offers precision tracking and lightweight performance.', '89.99', '79.99', 100, 'products/SkDHoQcsWjRXTiFtQNc88GCeqOVnANCURSJ3utmk.jpg', '0.08', '1 Year', 0, 'active', 260, '2026-05-20 03:17:00', '2026-05-21 16:14:43'),
(36, 8, 2, 'Corsair K70 RGB Pro', 'corsair-k70-rgb-pro', 'CSR-K70RGB', 'Mechanical RGB gaming keyboard', 'Corsair K70 RGB Pro delivers responsive switches and customizable RGB.', '169.99', '149.99', 50, 'products/LwxkZhyOVWa0va9kNMzGzkUALe7fNpmJYkeqirpu.jpg', '1.15', '2 Years', 1, 'active', 350, '2026-05-20 03:18:00', '2026-05-21 16:14:05'),
(37, 8, 2, 'MSI GeForce RTX 4070 Ti', 'msi-geforce-rtx-4070-ti', 'MSI-RTX4070TI', 'High-performance gaming graphics card', 'MSI RTX 4070 Ti provides excellent 1440p and 4K gaming performance.', '899.99', '849.99', 22, 'products/O8FKfkeSKrJ0zabFM8sMoSt58uZwD4khtKYkuwSV.png', '1.40', '3 Years', 1, 'active', 560, '2026-05-20 03:19:00', '2026-05-21 16:11:39'),
(38, 8, 2, 'AMD Radeon RX 7900 XTX', 'amd-radeon-rx-7900-xtx', 'AMD-7900XTX', 'Flagship AMD graphics card', 'Radeon RX 7900 XTX delivers elite gaming and creator performance.', '999.99', '949.99', 19, 'products/htcm9iy6V1ZbDS1sy93XPAHAOmDAgCPlcbCVHI6b.jpg', '1.50', '3 Years', 1, 'active', 470, '2026-05-20 03:20:00', '2026-05-21 16:11:04'),
(39, 1, 1, 'Apple iPhone 15', 'apple-iphone-15', 'APL-IP15-128', 'Latest iPhone with Dynamic Island', 'The Apple iPhone 15 delivers powerful performance, excellent cameras, and premium design.', '999.99', '949.99', 45, 'products/vHN67kg1LrEPaf3srseie58HOTwFmUzX4eNWlN7M.jpg', '0.19', '1 Year', 1, 'active', 850, '2026-05-20 03:00:00', '2026-05-21 16:10:33'),
(40, 8, 11, 'TP-Link Archer AX73', 'tp-link-archer-ax73', 'TPL-AX73', 'WiFi 6 high-speed router', 'TP-Link Archer AX73 delivers fast and stable wireless connectivity.', '199.99', '179.99', 60, 'products/mpS6BWXWXfYtlRmUHBpyvyvvsA1lpq2lgwS2AMwO.jpg', '0.75', '2 Years', 0, 'active', 185, '2026-05-20 03:22:00', '2026-05-21 16:09:47'),
(41, 8, 6, 'Netgear Nighthawk AX12', 'netgear-nighthawk-ax12', 'NTG-AX12', 'Premium WiFi 6 gaming router', 'Nighthawk AX12 provides ultra-fast speeds and gaming optimization.', '499.99', '459.99', 20, 'products/5ibCtGBbdWhOfk3ELQj1Vv2kb3qjeeIfGyv8pPD9.png', '1.10', '2 Years', 1, 'active', 290, '2026-05-20 03:23:00', '2026-05-21 16:07:34'),
(42, 8, 4, 'Seagate Barracuda 2TB HDD', 'seagate-barracuda-2tb-hdd', 'SEA-BARR2TB', 'Reliable desktop hard drive', 'Seagate Barracuda 2TB offers dependable storage for everyday computing.', '79.99', '69.99', 85, 'products/AD45QH4JwwEl5IPTl4lkO3VrYltDIkUAQPJnrHdD.webp', '0.42', '2 Years', 0, 'active', 140, '2026-05-20 03:24:00', '2026-05-21 16:06:59'),
(43, 8, 2, 'Samsung 990 Pro 2TB SSD', 'samsung-990-pro-2tb-ssd', 'SMS-990PRO2TB', 'High-speed NVMe SSD', 'Samsung 990 Pro delivers blazing-fast speeds for gaming and productivity.', '249.99', '229.99', 48, 'products/0HSZnv3uu2uYQnGnf0oZUMvjKxrk20HrjL7bsdX2.webp', '0.09', '5 Years', 1, 'active', 390, '2026-05-20 03:25:00', '2026-05-21 16:06:13'),
(44, 8, 4, 'WD Black SN850X 1TB', 'wd-black-sn850x-1tb', 'WD-SN850X1TB', 'Gaming NVMe SSD', 'WD Black SN850X provides ultra-fast load times for gamers.', '149.99', '129.99', 58, 'products/oK3nZpbP50CpoLixIoDtTScymcjXHnGJNajeYkDU.jpg', '0.08', '5 Years', 1, 'active', 280, '2026-05-20 03:26:00', '2026-05-21 16:05:39'),
(45, 7, 1, 'Apple Watch Series 10', 'apple-watch-series-10', 'APL-WATCH10', 'Premium smartwatch with health tracking', 'Apple Watch Series 10 offers fitness monitoring and seamless connectivity.', '499.99', '469.99', 42, 'products/UsIwvj7u383caY3AVoQX3ry7pTnLcc75axFRpCiB.jpg', '0.06', '1 Year', 1, 'active', 610, '2026-05-20 03:27:00', '2026-05-21 16:04:54'),
(46, 7, 2, 'Samsung Galaxy Watch 7', 'samsung-galaxy-watch-7', 'SMS-GW7', 'Smartwatch with advanced fitness tracking', 'Galaxy Watch 7 combines health tracking with stylish design.', '399.99', '369.99', 55, 'products/1jBLy5d2TcY06jIXQ3Zg36Vg2DnjsNzJ9y1BeIvL.jpg', '0.07', '1 Year', 0, 'active', 330, '2026-05-20 03:28:00', '2026-05-21 16:04:10'),
(47, 8, 4, 'Garmin Fenix 8', 'garmin-fenix-8', 'GAR-FENIX8', 'Outdoor GPS multisport smartwatch', 'Garmin Fenix 8 is built for athletes and outdoor adventures.', '899.99', '849.99', 24, 'products/bqB3odu4YeVJqSkfSMHt4vqKZup6RwAA4R5ViLKy.webp', '0.09', '2 Years', 1, 'active', 220, '2026-05-20 03:29:00', '2026-05-21 16:03:13'),
(48, 8, 10, 'Dyson V15 Detect', 'dyson-v15-detect', 'DYS-V15', 'Cordless vacuum cleaner with laser detection', 'Dyson V15 Detect provides powerful suction and intelligent cleaning.', '799.99', '749.99', 18, 'products/YFS0AIk3Eu6Cf5E4rZGLPuATvetGMAkgnUcr9XSR.jpg', '3.10', '2 Years', 1, 'active', 170, '2026-05-20 03:30:00', '2026-05-21 16:02:29'),
(49, 8, 2, 'Philips Air Fryer XXL', 'philips-air-fryer-xxl', 'PHL-AFXXL', 'Large-capacity healthy air fryer', 'Philips Air Fryer XXL cooks crispy meals with less oil.', '349.99', '319.99', 34, 'products/W12MlEMFeJZcL6mlbEisU8x5BWDkDcljrflPKgNk.jpg', '7.80', '2 Years', 0, 'active', 210, '2026-05-20 03:31:00', '2026-05-21 16:01:42'),
(50, 8, 11, 'Xiaomi Robot Vacuum X20+', 'xiaomi-robot-vacuum-x20', 'XM-X20PLUS', 'Smart robot vacuum cleaner', 'Xiaomi Robot Vacuum X20+ automates cleaning with intelligent mapping.', '599.99', '549.99', 22, 'products/ghTTIzNr3Gd08gdCdfNA0eY0f6fZalqorxSW7NYb.png', '4.60', '1 Year', 0, 'active', 180, '2026-05-20 03:32:00', '2026-05-21 16:00:34'),
(51, 8, 6, 'Anker 737 Power Bank', 'anker-737-power-bank', 'ANK-737PB', 'High-capacity portable charger', 'Anker 737 Power Bank supports fast charging for laptops and phones.', '149.99', '129.99', 90, 'products/xNNucX1MbxoWooAsuCxnawtMEY6oYqJpq305XFGK.jpg', '0.63', '18 Months', 0, 'active', 250, '2026-05-20 03:33:00', '2026-05-21 15:56:01'),
(52, 8, 1, 'Belkin BoostCharge Pro', 'belkin-boostcharge-pro', 'BLK-BOOSTPRO', 'Wireless charging pad', 'Belkin BoostCharge Pro delivers efficient wireless charging for devices.', '89.99', '79.99', 75, 'products/4Q0ok6rwTdhJrSlmZZCVwqUQxCUOUDGlfNGgUKZn.jpg', '0.22', '1 Year', 0, 'active', 160, '2026-05-20 03:34:00', '2026-05-21 15:55:24'),
(53, 8, 7, 'UGREEN Nexode 100W Charger', 'ugreen-nexode-100w-charger', 'UGR-NEX100W', 'Fast GaN USB-C charger', 'UGREEN Nexode 100W charger powers laptops and smartphones efficiently.', '79.99', '69.99', 120, 'products/HudlArkRRC1J6heOzcStdjM1oYnqQBy4YTrbqosV.jpg', '0.18', '1 Year', 0, 'active', 145, '2026-05-20 03:35:00', '2026-05-21 15:54:51'),
(54, 5, 8, 'GoPro HERO13 Black', 'gopro-hero13-black', 'GPR-H13BLK', 'Waterproof action camera', 'GoPro HERO13 Black captures stunning 5.3K video adventures.', '499.99', '459.99', 30, 'products/nYD55e4FYyD9ieUZjGQzyEdWWGGofem5HNrBUL0T.png', '0.15', '1 Year', 1, 'active', 320, '2026-05-20 03:36:00', '2026-05-21 15:54:14'),
(55, 8, 6, 'DJI Mini 4 Pro', 'dji-mini-4-pro', 'DJI-MINI4PRO', 'Compact drone with 4K camera', 'DJI Mini 4 Pro delivers stable aerial footage in a lightweight design.', '899.99', '849.99', 20, 'products/m0OACU9JZds4PpgDeV1sXqpPvS3RGl1zoFYZatxu.jpg', '0.25', '1 Year', 1, 'active', 271, '2026-05-20 03:37:00', '2026-05-21 21:43:13'),
(56, 8, 11, 'Amazon Echo Dot 5', 'amazon-echo-dot-5', 'AMZ-ECHODOT5', 'Smart speaker with Alexa', 'Echo Dot 5 provides voice control and smart home integration.', '59.99', '49.99', 110, 'products/TVGhFnHKIVAjersrERtNxCXLJklbzMDBNmBzvD2P.webp', '0.34', '1 Year', 0, 'active', 310, '2026-05-20 03:38:00', '2026-05-21 15:52:58'),
(57, 5, 4, 'Google Nest Hub Max', 'google-nest-hub-max', 'GGL-NESTMAX', 'Smart display for home automation', 'Nest Hub Max combines entertainment with Google Assistant features.', '229.99', '199.99', 38, 'products/kmDjMkzeQw5TWpebSTvLi3bVEvApBQtyJvO5MJdO.webp', '1.32', '1 Year', 0, 'active', 191, '2026-05-20 03:39:00', '2026-05-21 17:30:03'),
(58, 8, 4, 'Ring Video Doorbell Pro 2', 'ring-video-doorbell-pro-2', 'RNG-VDBPRO2', 'Smart security doorbell camera', 'Ring Video Doorbell Pro 2 enhances home security with HD video.', '249.99', '219.99', 45, 'products/UjMbgRrepPSJmY90XHLH063sP1h1MWS9o68uKNPL.jpg', '0.48', '1 Year', 0, 'active', 210, '2026-05-20 03:40:00', '2026-05-21 15:51:29'),
(59, 4, 3, 'HyperX Cloud III', 'hyperx-cloud-iii', 'HPX-CLOUD3', 'Comfortable gaming headset', 'HyperX Cloud III offers immersive sound and long-lasting comfort.', '129.99', '109.99', 66, 'products/39VNXNxRrDF6nldxYPrlg2OwmMEAwFeXF1wz2P7V.jpg', '0.31', '2 Years', 0, 'active', 175, '2026-05-20 03:41:00', '2026-05-21 15:50:44'),
(60, 4, 11, 'SteelSeries Arctis Nova Pro', 'steelseries-arctis-nova-pro', 'STS-NOVAPRO', 'Premium wireless gaming headset', 'Arctis Nova Pro provides high-fidelity gaming audio and ANC.', '349.99', '319.99', 27, 'products/YgtWOndoCKmib33Nexopo8NnHdURnozbgCnv7hz0.webp', '0.34', '2 Years', 1, 'active', 280, '2026-05-20 03:42:00', '2026-05-21 15:49:58');

-- --------------------------------------------------------

--
-- Table structure for table `product_images`
--

CREATE TABLE `product_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_images`
--

INSERT INTO `product_images` (`id`, `product_id`, `image`, `created_at`, `updated_at`) VALUES
(9, 1, 'products/SUHHyHYBN3eYWrKFxO67tOPuMU8gkgZkIn08XEaC.webp', '2026-05-20 00:29:06', '2026-05-20 00:29:06'),
(10, 2, 'products/VixMo891jEko2GbulhhslXGUqIWR1MC0FEWohBfc.png', '2026-05-20 00:33:16', '2026-05-20 00:33:16'),
(11, 4, 'products/T0COY97DMrgzeALQ9h30NGyWSaoFsXwZF6d2sdNg.jpg', '2026-05-20 00:36:06', '2026-05-20 00:36:06'),
(12, 5, 'products/L513nwHwcQNK4omefVlEt6vVKQqzoFZl1U2ZjMfP.jpg', '2026-05-20 00:37:50', '2026-05-20 00:37:50'),
(13, 6, 'products/FR5J5v0F7lrevgRFnMQWL5OxBgk6nllgDMNX4UdN.jpg', '2026-05-20 00:39:03', '2026-05-20 00:39:03'),
(14, 7, 'products/FFvs38zIYkhLyr9A451cTNI35YiM65LWAbRt1lsE.jpg', '2026-05-20 21:56:17', '2026-05-20 21:56:17'),
(15, 8, 'products/uEv5XyyfgqnALwN0KTacM8KrNitsQ0a0h9XKzFgt.jpg', '2026-05-20 21:58:10', '2026-05-20 21:58:10'),
(16, 13, 'products/e2uEQPSusGIfGcqiA2vHZp096bDTchrlNhXweIoX.webp', '2026-05-21 02:17:16', '2026-05-21 02:17:16');

-- --------------------------------------------------------

--
-- Table structure for table `product_specifications`
--

CREATE TABLE `product_specifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `spec_key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `spec_value` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_specifications`
--

INSERT INTO `product_specifications` (`id`, `product_id`, `spec_key`, `spec_value`, `created_at`, `updated_at`) VALUES
(16, 1, 'Display', '6.8\" Dynamic AMOLED 2X', '2026-05-20 00:29:06', '2026-05-20 00:29:06'),
(17, 1, 'Processor', 'Snapdragon 8 Gen 3', '2026-05-20 00:29:06', '2026-05-20 00:29:06'),
(18, 1, 'RAM', '12GB', '2026-05-20 00:29:06', '2026-05-20 00:29:06'),
(19, 1, 'Battery', '5000mAh', '2026-05-20 00:29:06', '2026-05-20 00:29:06'),
(20, 1, 'Camera', '200MP Main + 50MP Ultra Wide', '2026-05-20 00:29:06', '2026-05-20 00:29:06'),
(21, 2, 'Display', '6.7\" Super Retina XDR', '2026-05-20 00:33:16', '2026-05-20 00:33:16'),
(22, 2, 'Processor', 'A17 Pro', '2026-05-20 00:33:16', '2026-05-20 00:33:16'),
(23, 2, 'RAM', '8GB', '2026-05-20 00:33:16', '2026-05-20 00:33:16'),
(24, 2, 'Battery', '4422mAh', '2026-05-20 00:33:16', '2026-05-20 00:33:16'),
(25, 2, 'Camera', '48MP Main + 12MP Ultra Wide + 12MP Telephoto', '2026-05-20 00:33:16', '2026-05-20 00:33:16'),
(26, 3, 'Display', '15.6\" 3.5K OLED', '2026-05-20 00:35:20', '2026-05-20 00:35:20'),
(27, 3, 'Processor', 'Intel Core i7-13700H', '2026-05-20 00:35:20', '2026-05-20 00:35:20'),
(28, 3, 'RAM', '16GB DDR5', '2026-05-20 00:35:20', '2026-05-20 00:35:20'),
(29, 3, 'Storage', '512GB SSD', '2026-05-20 00:35:20', '2026-05-20 00:35:20'),
(30, 3, 'Graphics', 'NVIDIA RTX 4060', '2026-05-20 00:35:20', '2026-05-20 00:35:20');

-- --------------------------------------------------------

--
-- Table structure for table `product_variants`
--

CREATE TABLE `product_variants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `variant_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `variant_value` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sku` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `stock` int(11) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_variants`
--

INSERT INTO `product_variants` (`id`, `product_id`, `variant_name`, `variant_value`, `sku`, `price`, `stock`, `created_at`, `updated_at`) VALUES
(1, 1, 'Storage', '256GB', 'SM-S928B-256', '1099.99', 20, '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(2, 1, 'Storage', '512GB', 'SM-S928B-512', '1199.99', 15, '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(3, 1, 'Storage', '1TB', 'SM-S928B-1TB', '1379.99', 10, '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(4, 2, 'Storage', '256GB', 'IP15PM-256', '1199.00', 10, '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(5, 2, 'Storage', '512GB', 'IP15PM-512', '1399.00', 10, '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(6, 2, 'Storage', '1TB', 'IP15PM-1TB', '1599.00', 10, '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(7, 3, 'RAM', '16GB', 'XPS-15-16GB', '1699.99', 10, '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(8, 3, 'RAM', '32GB', 'XPS-15-32GB', '2099.99', 5, '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(9, 5, 'Color', 'Black', 'QC-ULTRA-BLK', '379.00', 20, '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(10, 5, 'Color', 'White', 'QC-ULTRA-WHT', '379.00', 15, '2026-05-19 22:16:39', '2026-05-19 22:16:39');

-- --------------------------------------------------------

--
-- Table structure for table `recently_viewed_products`
--

CREATE TABLE `recently_viewed_products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `viewed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `rating` int(11) NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci,
  `status` enum('pending','approved','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `user_id`, `product_id`, `rating`, `comment`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 5, 'The best electronics store I\'ve found online. Fast shipping, genuine products, and excellent customer support. Every gadget I\'ve purchased has been flawless!', 'approved', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(2, 4, 2, 5, 'Incredible selection of premium tech. The product I ordered arrived in perfect condition with all original accessories. Highly recommend for anyone looking for quality electronics.', 'approved', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(3, 5, 3, 5, 'My go-to store for camera gear and accessories. Competitive prices, authentic products, and the warranty support is top-notch. They truly understand tech enthusiasts.', 'approved', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(4, 6, 4, 4, 'Good product but shipping took a bit longer than expected.', 'approved', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(5, 2, 5, 3, 'Product is okay but not as described.', 'pending', '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(6, 7, 16, 5, 'Great Product', 'approved', '2026-05-22 02:12:44', '2026-05-22 02:41:26'),
(7, 7, 14, 5, 'greate product', 'approved', '2026-05-22 02:13:28', '2026-05-22 02:40:59'),
(8, 8, 16, 4, 'Great 5 star', 'approved', '2026-05-22 13:51:47', '2026-05-22 13:52:17'),
(9, 8, 9, 5, 'Excellent product', 'approved', '2026-05-22 14:04:08', '2026-05-22 14:04:32');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('EWPKGP0GNn7HO8Hopq5HK2CSwGuO63x8RaCResed', NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 OPR/131.0.0.0', 'eyJfdG9rZW4iOiJReEhtaG9hR2o3UEt1OHowRTVsV2tZNEtqSEtCM3F4UVNXUEhZcHgxIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJ1cmwiOnsiaW50ZW5kZWQiOiJodHRwOlwvXC8xMjcuMC4wLjE6ODAwMFwvYWRtaW5cL3VzZXJzIn0sIl9wcmV2aW91cyI6eyJ1cmwiOiJodHRwOlwvXC8xMjcuMC4wLjE6ODAwMFwvbG9naW4iLCJyb3V0ZSI6ImxvZ2luIn19', 1779486197),
('eZ5R6U0nc9YVC15rIOjBRyVhD0bdqaNbiO6jfgZx', NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 OPR/131.0.0.0', 'eyJfdG9rZW4iOiJkdXpvYXJGM1pFSDlyd0M4Tkt4VFJBZnp1bDdZNEZvWmg4N1ZycnJnIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1779486194),
('kDjzcPmT1DPteCx5fziBRlMe3VYT6Y2TIFSuauss', NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJ4WmxuNWFhdkpSQnYxbGVtUWNNVFVHYnA2Q3BkdFNid0IwUHNiNENpIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1779487556),
('YT2sM5J3pQtdUGYEkRMnCqFG8jfGPBZtZPdV2IgB', NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJRQ3NqN1FQSHQyaEtzNllHZEJoYlA5aVhUR0ZZWXhJVTk5bmhWeXpvIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1779487543);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `two_factor_secret` text COLLATE utf8mb4_unicode_ci,
  `two_factor_recovery_codes` text COLLATE utf8mb4_unicode_ci,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `role` enum('admin','customer','staff') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'customer',
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `email_verified_at`, `password`, `two_factor_secret`, `two_factor_recovery_codes`, `two_factor_confirmed_at`, `role`, `status`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin User', 'admin@example.com', NULL, NULL, '$2y$12$gqsJf1S1khJZP9C2yyN9N.1hcWGR0uAqMwpG23OQ7ks0Sz8JLfLQC', NULL, NULL, NULL, 'admin', 'active', NULL, '2026-05-19 22:16:37', '2026-05-19 22:16:37'),
(2, 'Customer User', 'customer@example.com', NULL, NULL, '$2y$12$G5waMZVKs9AStTq/0sT6Zezu7mP3DLXQenI1Eog.A.SRIsSu3wFym', NULL, NULL, NULL, 'customer', 'active', NULL, '2026-05-19 22:16:38', '2026-05-19 22:16:38'),
(3, 'Staff User', 'staff@example.com', NULL, NULL, '$2y$12$PHHo2R3VZwGTYkIusqe9eucW0yZYqYcZ8CniSk9Xa8TuN9pEw2wu.', NULL, NULL, NULL, 'staff', 'active', NULL, '2026-05-19 22:16:38', '2026-05-19 22:16:38'),
(4, 'John Doe', 'john@example.com', NULL, NULL, '$2y$12$c6Mud4WW9KK8mYT1CdV5i.SqcMmgByKT.Ep2DUanmgns2GM/U.87K', NULL, NULL, NULL, 'customer', 'active', NULL, '2026-05-19 22:16:38', '2026-05-19 22:16:38'),
(5, 'Jane Smith', 'jane@example.com', NULL, NULL, '$2y$12$n/1iKQfwJGaHqEwpR.L.COqGVuSI4wUl8um7IW8e5utS..5vWJKAG', NULL, NULL, NULL, 'customer', 'active', NULL, '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(6, 'Bob Wilson', 'bob@example.com', NULL, NULL, '$2y$12$J48E3kHdww1ht6XbM7I8wOok8VlWLaXA5T2FaugBe3pcN2AteKUsS', NULL, NULL, NULL, 'customer', 'active', NULL, '2026-05-19 22:16:39', '2026-05-19 22:16:39'),
(7, 'Cairocoders Ednalan', 'cairocoders@gmal.com', '234234234', NULL, '$2y$12$S4HiGhNZlxKT5mdxM6Zkne0OTLzpuOxpYq9r2ggEzn45rhb./yU1W', NULL, NULL, NULL, 'customer', 'active', NULL, '2026-05-21 17:55:38', '2026-05-22 02:50:51'),
(8, 'Clydey Ednalan', 'clydey@gmail.com', '12334234234', NULL, '$2y$12$yV.8TAhN1V93k1Z9dj6fB.Vm2gw4Ldjib1LR1sXVlobagqAfj68jG', NULL, NULL, NULL, 'customer', 'active', NULL, '2026-05-22 13:37:39', '2026-05-22 13:38:04');

-- --------------------------------------------------------

--
-- Table structure for table `wishlists`
--

CREATE TABLE `wishlists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wishlists`
--

INSERT INTO `wishlists` (`id`, `user_id`, `product_id`, `created_at`, `updated_at`) VALUES
(1, 7, 18, '2026-05-21 18:22:27', '2026-05-21 18:22:27'),
(4, 7, 16, '2026-05-21 19:26:03', '2026-05-21 19:26:03'),
(5, 8, 16, '2026-05-22 13:40:23', '2026-05-22 13:40:23');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `addresses_user_id_foreign` (`user_id`);

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `brands_slug_unique` (`slug`);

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
-- Indexes for table `capacities`
--
ALTER TABLE `capacities`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `capacities_slug_unique` (`slug`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carts_user_id_foreign` (`user_id`);

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cart_items_cart_id_foreign` (`cart_id`),
  ADD KEY `cart_items_product_id_foreign` (`product_id`),
  ADD KEY `cart_items_variant_id_foreign` (`variant_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`),
  ADD KEY `categories_parent_id_foreign` (`parent_id`);

--
-- Indexes for table `colors`
--
ALTER TABLE `colors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `colors_slug_unique` (`slug`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `coupons_code_unique` (`code`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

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
-- Indexes for table `newsletters`
--
ALTER TABLE `newsletters`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `newsletters_email_unique` (`email`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_user_id_foreign` (`user_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orders_order_number_unique` (`order_number`),
  ADD KEY `orders_user_id_foreign` (`user_id`),
  ADD KEY `orders_address_id_foreign` (`address_id`),
  ADD KEY `orders_coupon_id_foreign` (`coupon_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`),
  ADD KEY `order_items_product_id_foreign` (`product_id`),
  ADD KEY `order_items_variant_id_foreign` (`variant_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payments_order_id_foreign` (`order_id`);

--
-- Indexes for table `payment_settings`
--
ALTER TABLE `payment_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payment_settings_key_group_unique` (`key`,`group`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_slug_unique` (`slug`),
  ADD UNIQUE KEY `products_sku_unique` (`sku`),
  ADD KEY `products_category_id_foreign` (`category_id`),
  ADD KEY `products_brand_id_foreign` (`brand_id`);

--
-- Indexes for table `product_images`
--
ALTER TABLE `product_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_images_product_id_foreign` (`product_id`);

--
-- Indexes for table `product_specifications`
--
ALTER TABLE `product_specifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_specifications_product_id_foreign` (`product_id`);

--
-- Indexes for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `product_variants_sku_unique` (`sku`),
  ADD KEY `product_variants_product_id_foreign` (`product_id`);

--
-- Indexes for table `recently_viewed_products`
--
ALTER TABLE `recently_viewed_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `recently_viewed_products_product_id_foreign` (`product_id`),
  ADD KEY `recently_viewed_products_user_id_viewed_at_index` (`user_id`,`viewed_at`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_user_id_foreign` (`user_id`),
  ADD KEY `reviews_product_id_foreign` (`product_id`);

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
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `wishlists_user_id_product_id_unique` (`user_id`,`product_id`),
  ADD KEY `wishlists_product_id_foreign` (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `addresses`
--
ALTER TABLE `addresses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `capacities`
--
ALTER TABLE `capacities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `colors`
--
ALTER TABLE `colors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `newsletters`
--
ALTER TABLE `newsletters`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `payment_settings`
--
ALTER TABLE `payment_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `product_images`
--
ALTER TABLE `product_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `product_specifications`
--
ALTER TABLE `product_specifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `product_variants`
--
ALTER TABLE `product_variants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `recently_viewed_products`
--
ALTER TABLE `recently_viewed_products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `wishlists`
--
ALTER TABLE `wishlists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `addresses`
--
ALTER TABLE `addresses`
  ADD CONSTRAINT `addresses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_cart_id_foreign` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_variant_id_foreign` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_address_id_foreign` FOREIGN KEY (`address_id`) REFERENCES `addresses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_coupon_id_foreign` FOREIGN KEY (`coupon_id`) REFERENCES `coupons` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_variant_id_foreign` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_images`
--
ALTER TABLE `product_images`
  ADD CONSTRAINT `product_images_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_specifications`
--
ALTER TABLE `product_specifications`
  ADD CONSTRAINT `product_specifications_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD CONSTRAINT `product_variants_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `recently_viewed_products`
--
ALTER TABLE `recently_viewed_products`
  ADD CONSTRAINT `recently_viewed_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `recently_viewed_products_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD CONSTRAINT `wishlists_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

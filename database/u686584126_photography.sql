-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Oct 25, 2026 at 08:57 AM
-- Server version: 11.8.9-MariaDB-log
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `u686584126_photography`
--

-- --------------------------------------------------------

--
-- Table structure for table `assets`
--

CREATE TABLE `assets` (
  `id` int(11) NOT NULL,
  `type` varchar(100) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `purchaseDate` date DEFAULT NULL,
  `nextService` date DEFAULT NULL,
  `quantity` int(11) DEFAULT 0,
  `condition` varchar(50) DEFAULT NULL,
  `mm` varchar(100) DEFAULT NULL,
  `section` varchar(100) DEFAULT NULL,
  `updatedAt` date DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `address` text DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `zipCode` varchar(20) DEFAULT NULL,
  `category` enum('Regular','VIP','New Inquiry') DEFAULT 'New Inquiry',
  `notes` text DEFAULT NULL,
  `totalBilled` decimal(15,2) DEFAULT 0.00,
  `totalPaid` decimal(15,2) DEFAULT 0.00,
  `pendingAmount` decimal(15,2) DEFAULT 0.00,
  `event` varchar(100) DEFAULT NULL,
  `budget` decimal(15,2) DEFAULT 0.00,
  `status` enum('Lead','Active','Archived') DEFAULT 'Lead',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clients`
--

INSERT INTO `clients` (`id`, `name`, `email`, `phone`, `address`, `city`, `state`, `zipCode`, `category`, `notes`, `totalBilled`, `totalPaid`, `pendingAmount`, `event`, `budget`, `status`, `created_at`, `updated_at`) VALUES
(33, 'Akshay Jadhav', '', '‪+91 91 6859 272 3‬', NULL, NULL, NULL, NULL, 'New Inquiry', NULL, 0.00, 0.00, 0.00, NULL, 0.00, 'Active', '2026-06-18 14:44:48', '2026-06-18 14:44:48');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `status` enum('New','Read','Replied') DEFAULT 'New',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `enquiries`
--

CREATE TABLE `enquiries` (
  `id` int(11) NOT NULL,
  `groomName` varchar(100) NOT NULL,
  `brideName` varchar(100) NOT NULL,
  `phoneNumber` varchar(20) NOT NULL,
  `eventStartDate` date NOT NULL,
  `eventEndDate` date NOT NULL,
  `events` text NOT NULL,
  `budget` decimal(15,2) DEFAULT NULL,
  `location` varchar(255) NOT NULL,
  `services` text NOT NULL,
  `message` text DEFAULT NULL,
  `status` enum('New','Contacted','Booked','Closed') DEFAULT 'New',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `enquiry_events`
--

CREATE TABLE `enquiry_events` (
  `id` int(11) NOT NULL,
  `enquiry_id` int(11) DEFAULT NULL,
  `event_name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `enquiry_services`
--

CREATE TABLE `enquiry_services` (
  `id` int(11) NOT NULL,
  `enquiry_id` int(11) DEFAULT NULL,
  `service_name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `event_types`
--

CREATE TABLE `event_types` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `label` varchar(100) DEFAULT NULL,
  `isActive` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `event_types`
--

INSERT INTO `event_types` (`id`, `name`, `label`, `isActive`, `created_at`, `updated_at`) VALUES
(1, 'Wedding', 'Wedding', 1, '2026-02-20 12:23:37', '2026-02-20 12:23:37'),
(2, 'Pre-Wedding', 'Pre-Wedding', 1, '2026-03-02 11:04:24', '2026-03-02 11:04:24'),
(3, 'Birthday', 'Birthday', 1, '2026-03-06 10:37:20', '2026-03-06 10:37:20'),
(20, 'Prewedding', NULL, 1, '2026-06-05 09:18:22', '2026-06-05 09:18:22');

-- --------------------------------------------------------

--
-- Table structure for table `films`
--

CREATE TABLE `films` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `youtubeUrl` varchar(255) NOT NULL,
  `category` varchar(100) DEFAULT 'Wedding',
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `display_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `films`
--

INSERT INTO `films` (`id`, `title`, `youtubeUrl`, `category`, `status`, `created_at`, `updated_at`, `display_order`) VALUES
(6, 'Kajal & Akshay', 'https://www.youtube.com/watch?v=6OTORrCMUbc', 'Wedding', 'Active', '2026-02-20 13:16:55', '2026-02-20 13:16:55', 0),
(7, 'Yogesh & Vandana', 'https://www.youtube.com/watch?v=7FFbSeUR04c', 'Wedding', 'Active', '2026-02-20 13:19:42', '2026-02-25 11:11:18', 0),
(8, 'Saurabh & Kiran', 'https://www.youtube.com/watch?v=fXXT5bfjEUo&list=PLbFkWrVfg3-zDYoF3YovCQswlJv27ZKPB&index=3', 'Wedding', 'Active', '2026-02-20 13:21:40', '2026-02-20 13:21:40', 0),
(9, ' Vijay & Shubhada', 'https://www.youtube.com/watch?v=RsfS7V_5u78', 'Wedding', 'Active', '2026-02-20 13:16:04', '2026-02-20 13:16:04', 0);

-- --------------------------------------------------------

--
-- Table structure for table `gallery`
--

CREATE TABLE `gallery` (
  `id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `image` text NOT NULL,
  `category` varchar(100) DEFAULT 'General',
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `display_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `gallery`
--

INSERT INTO `gallery` (`id`, `title`, `image`, `category`, `status`, `created_at`, `updated_at`, `display_order`) VALUES
(46, 'Mayur & Gauri', 'uploads/gallery/gallery_1780597247_d4abf052.webp~%~uploads/gallery/gallery_1780597250_d89166cb.webp~%~uploads/gallery/gallery_1780597252_2d211f5f.webp~%~uploads/gallery/gallery_1780597254_c3a41c55.webp~%~uploads/gallery/gallery_1780597256_fba3aba6.webp~%~uploads/gallery/gallery_1780597258_d0d5df0b.webp~%~uploads/gallery/gallery_1780597260_af772fda.webp', 'Pre-Wedding', 'Active', '2026-06-04 18:21:02', '2026-06-04 18:21:02', 0),
(47, 'Mayur & Gauri', 'uploads/gallery/gallery_1780597485_501ac6be.webp~%~uploads/gallery/gallery_1780597487_254dee3e.webp~%~uploads/gallery/gallery_1780597490_9fbfbb12.webp~%~uploads/gallery/gallery_1780597492_94efbf97.webp~%~uploads/gallery/gallery_1780597495_56448e96.webp~%~uploads/gallery/gallery_1780597497_fac592da.webp~%~uploads/gallery/gallery_1780597500_a27708d2.webp~%~uploads/gallery/gallery_1780597503_a54fb26c.webp~%~uploads/gallery/gallery_1780597505_eb2d2b9f.webp~%~uploads/gallery/gallery_1780597507_45bc571d.webp~%~uploads/gallery/gallery_1780597509_6ef6f26b.webp~%~uploads/gallery/gallery_1780597511_f3149cb7.webp~%~uploads/gallery/gallery_1780597513_06ab0ce7.webp~%~uploads/gallery/gallery_1780597514_bafc71bd.webp~%~uploads/gallery/gallery_1780597516_50800436.webp', 'Pre-Wedding', 'Active', '2026-06-04 18:25:18', '2026-06-04 18:25:18', 0),
(48, 'Avishkar & Nikita ❤️', 'uploads/gallery/gallery_1780597705_d68d511c.webp~%~uploads/gallery/gallery_1780597707_0413e5c5.webp~%~uploads/gallery/gallery_1780597709_329299f1.webp~%~uploads/gallery/gallery_1780597711_50bac4df.webp~%~uploads/gallery/gallery_1780597714_9a059a49.webp~%~uploads/gallery/gallery_1780597716_2e8c7298.webp~%~uploads/gallery/gallery_1780597719_11096ce2.webp~%~uploads/gallery/gallery_1780597721_2da9a676.webp', 'Pre-Wedding', 'Active', '2026-06-04 18:28:42', '2026-06-04 18:52:27', 0),
(49, 'Shaunak & Rupal', 'uploads/gallery/gallery_1780598068_db2ecd7e.webp~%~uploads/gallery/gallery_1780598070_a177624c.webp~%~uploads/gallery/gallery_1780598070_341e1568.webp~%~uploads/gallery/gallery_1780598072_51f7eee2.webp~%~uploads/gallery/gallery_1780598073_e155c7fa.webp~%~uploads/gallery/gallery_1780598075_f52d07db.webp~%~uploads/gallery/gallery_1780598077_dac53ec2.webp~%~uploads/gallery/gallery_1780598079_f0ac68a8.webp~%~uploads/gallery/gallery_1780598081_65fdee0c.webp~%~uploads/gallery/gallery_1780598083_e5791179.webp~%~uploads/gallery/gallery_1780598086_503e7f8c.webp~%~uploads/gallery/gallery_1780598088_a3d631eb.webp~%~uploads/gallery/gallery_1780598090_c4b0e82b.webp~%~uploads/gallery/gallery_1780598091_751389b8.webp', 'Pre-Wedding', 'Active', '2026-06-04 18:34:53', '2026-06-06 14:50:29', 0),
(50, 'Shubham & Gayatri', 'uploads/gallery/gallery_1780598450_14b3abc4.webp~%~uploads/gallery/gallery_1780598451_024141f6.webp~%~uploads/gallery/gallery_1780598453_3bb45693.webp~%~uploads/gallery/gallery_1780598454_a0aae251.webp~%~uploads/gallery/gallery_1780598456_b40bdc5a.webp~%~uploads/gallery/gallery_1780598458_b2e0b04b.webp~%~uploads/gallery/gallery_1780598459_d36eb458.webp~%~uploads/gallery/gallery_1780598461_457e7807.webp~%~uploads/gallery/gallery_1780598463_f78d8d5a.webp~%~uploads/gallery/gallery_1780598465_7ff3d807.webp~%~uploads/gallery/gallery_1780598467_fd064a98.webp~%~uploads/gallery/gallery_1780598469_365c3954.webp~%~uploads/gallery/gallery_1780598471_8c05d977.webp~%~uploads/gallery/gallery_1780598474_9e1d0a3c.webp', 'Pre-Wedding', 'Active', '2026-06-04 18:41:16', '2026-06-04 18:41:16', 0),
(51, 'Saurabh & Prajkta', 'uploads/gallery/gallery_1780598777_d74b2550.webp~%~uploads/gallery/gallery_1780598779_2ebb415a.webp~%~uploads/gallery/gallery_1780598781_31850b3e.webp~%~uploads/gallery/gallery_1780598783_3c5e041c.webp~%~uploads/gallery/gallery_1780598785_a268e6fb.webp~%~uploads/gallery/gallery_1780598787_40de48a6.webp~%~uploads/gallery/gallery_1780598789_38ec825b.webp~%~uploads/gallery/gallery_1780598791_242df7fb.webp~%~uploads/gallery/gallery_1780598794_e6808c38.webp', 'Wedding', 'Active', '2026-06-04 18:46:36', '2026-06-04 18:46:36', 0),
(52, 'Kajal & Akshay', 'uploads/gallery/gallery_1780598962_f10fae4e.webp~%~uploads/gallery/gallery_1780598962_46738652.webp~%~uploads/gallery/gallery_1780598962_3ab59292.webp~%~uploads/gallery/gallery_1780598962_cf23248d.webp~%~uploads/gallery/gallery_1780598962_78d8e107.webp~%~uploads/gallery/gallery_1780598963_35f908a4.webp~%~uploads/gallery/gallery_1780598963_86718b6c.webp~%~uploads/gallery/gallery_1780598963_75c5b328.webp~%~uploads/gallery/gallery_1780598963_de4dd6b9.webp~%~uploads/gallery/gallery_1780598963_606ab430.webp~%~uploads/gallery/gallery_1780598963_aff786d0.webp~%~uploads/gallery/gallery_1780598963_e519bc00.webp~%~uploads/gallery/gallery_1780598963_5b8171c5.webp', 'Wedding', 'Active', '2026-06-04 18:49:23', '2026-06-04 18:49:23', 0),
(53, 'VIJAY ❤️ SHUBHADA', 'uploads/gallery/gallery_1780654163_a78c042d.webp~%~uploads/gallery/gallery_1780654163_93b55998.webp~%~uploads/gallery/gallery_1780654164_85a37234.webp~%~uploads/gallery/gallery_1780654164_98271a77.webp~%~uploads/gallery/gallery_1780654164_80a912af.webp~%~uploads/gallery/gallery_1780654164_d29b3635.webp~%~uploads/gallery/gallery_1780654164_5de078c0.webp~%~uploads/gallery/gallery_1780654164_20222724.webp~%~uploads/gallery/gallery_1780654164_851b9cc0.webp~%~uploads/gallery/gallery_1780654165_0d84ff8d.webp~%~uploads/gallery/gallery_1780654165_1c8306c3.webp~%~uploads/gallery/gallery_1780654165_ca8e4f31.webp~%~uploads/gallery/gallery_1780654165_c9b31afe.webp~%~uploads/gallery/gallery_1780654165_7640b315.webp~%~uploads/gallery/gallery_1780654165_e3fb1294.webp~%~uploads/gallery/gallery_1780654165_63f203f6.webp~%~uploads/gallery/gallery_1780654166_2aad07a1.webp~%~uploads/gallery/gallery_1780654166_c4a21a4d.webp~%~uploads/gallery/gallery_1780654166_f037408d.webp~%~uploads/gallery/gallery_1780654166_459b95f4.webp~%~uploads/gallery/gallery_1780654166_fb38b529.webp~%~uploads/gallery/gallery_1780654166_eb6766af.webp~%~uploads/gallery/gallery_1780654166_1c06fd03.webp~%~uploads/gallery/gallery_1780654167_e3406e3f.webp~%~uploads/gallery/gallery_1780654167_b19384e5.webp~%~uploads/gallery/gallery_1780654167_76faeefe.webp~%~uploads/gallery/gallery_1780654167_703b4af9.webp~%~uploads/gallery/gallery_1780654167_5bcc543f.webp~%~uploads/gallery/gallery_1780654167_079d7d09.webp', 'Wedding', 'Active', '2026-06-05 10:09:27', '2026-06-05 10:09:27', 0),
(54, 'Sumit & Supriya ', 'uploads/gallery/gallery_1780658630_7127d5c1.webp~%~uploads/gallery/gallery_1780658635_ac3bdc1e.webp~%~uploads/gallery/gallery_1780658638_9c80b04a.webp~%~uploads/gallery/gallery_1780658640_217e1765.webp~%~uploads/gallery/gallery_1780658642_a5626221.webp~%~uploads/gallery/gallery_1780658645_13e14851.webp~%~uploads/gallery/gallery_1780658648_f6c0aa0f.webp~%~uploads/gallery/gallery_1780658651_5a17c6e4.webp~%~uploads/gallery/gallery_1780658654_196d752d.webp~%~uploads/gallery/gallery_1780658657_f6116818.webp', 'Pre-Wedding', 'Active', '2026-06-05 11:24:25', '2026-06-05 11:24:25', 0),
(55, 'Prajakta & Gaurav – A Love Story That Began in Pune', 'uploads/gallery/gallery_1780757301_4b661c95.webp~%~uploads/gallery/gallery_1780757303_2d69d97c.webp~%~uploads/gallery/gallery_1780757305_a5aea4e3.webp~%~uploads/gallery/gallery_1780757306_e89516b7.webp~%~uploads/gallery/gallery_1780757308_018117c3.webp~%~uploads/gallery/gallery_1780757310_c6affcc6.webp~%~uploads/gallery/gallery_1780757311_17bd835b.webp~%~uploads/gallery/gallery_1780757313_b91ba8e2.webp~%~uploads/gallery/gallery_1780757315_a4a57c02.webp~%~uploads/gallery/gallery_1780757316_50f905e4.webp~%~uploads/gallery/gallery_1780757318_43f98d5f.webp~%~uploads/gallery/gallery_1780757319_8b1b847c.webp~%~uploads/gallery/gallery_1780757321_f4b7a51d.webp~%~uploads/gallery/gallery_1780757323_6cb93390.webp~%~uploads/gallery/gallery_1780757325_1354cd53.webp~%~uploads/gallery/gallery_1780757326_8cbb71ff.webp~%~uploads/gallery/gallery_1780757329_0d3bcb1d.webp~%~uploads/gallery/gallery_1780757330_8bed6504.webp~%~uploads/gallery/gallery_1780757332_97df5840.webp~%~uploads/gallery/gallery_1780757334_04024dbc.webp~%~uploads/gallery/gallery_1780757335_e39fb8bf.webp~%~uploads/gallery/gallery_1780757337_b5af41cd.webp', 'Wedding', 'Active', '2026-06-06 14:48:59', '2026-06-06 14:48:59', 0);

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `id` int(11) NOT NULL,
  `invoiceNumber` varchar(50) NOT NULL,
  `clientId` int(11) DEFAULT NULL,
  `quotationId` int(11) DEFAULT NULL,
  `eventType` varchar(100) NOT NULL,
  `invoiceDate` date NOT NULL,
  `eventDate` date NOT NULL,
  `dueDate` date NOT NULL,
  `subtotal` decimal(15,2) DEFAULT 0.00,
  `discount` decimal(15,2) DEFAULT 0.00,
  `discountType` enum('fixed','percentage') DEFAULT 'fixed',
  `taxPercentage` decimal(5,2) DEFAULT 0.00,
  `tax` decimal(15,2) DEFAULT 0.00,
  `grandTotal` decimal(15,2) DEFAULT 0.00,
  `paymentStatus` enum('Paid','Partially Paid','Partial','Unpaid','Overdue','Draft','Sent') DEFAULT 'Unpaid',
  `amountPaid` decimal(15,2) DEFAULT 0.00,
  `workflowStage` varchar(100) DEFAULT 'Planning',
  `paymentMethod` varchar(50) DEFAULT 'UPI',
  `clientName` varchar(100) DEFAULT NULL,
  `accountName` varchar(100) DEFAULT NULL,
  `accountNumber` varchar(50) DEFAULT NULL,
  `ifscCode` varchar(20) DEFAULT NULL,
  `upiId` varchar(100) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `thankYouMessage` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `invoices`
--

INSERT INTO `invoices` (`id`, `invoiceNumber`, `clientId`, `quotationId`, `eventType`, `invoiceDate`, `eventDate`, `dueDate`, `subtotal`, `discount`, `discountType`, `taxPercentage`, `tax`, `grandTotal`, `paymentStatus`, `amountPaid`, `workflowStage`, `paymentMethod`, `clientName`, `accountName`, `accountNumber`, `ifscCode`, `upiId`, `notes`, `thankYouMessage`, `created_at`, `updated_at`) VALUES
(1, '', NULL, NULL, 'Commercial', '2026-05-27', '2026-05-27', '2026-06-10', 0.00, 0.00, 'fixed', 0.00, 0.00, 12500.00, 'Paid', 12500.00, 'Editing', 'Bank Transfer', 'sanket godase ', NULL, NULL, NULL, NULL, '', NULL, '2026-05-27 13:56:56', '2026-07-14 08:39:31'),
(9, '002', NULL, NULL, 'Wedding', '2026-05-29', '2026-05-29', '2026-06-24', 0.00, 0.00, 'fixed', 0.00, 0.00, 55000.00, 'Paid', 33000.00, 'Planning', 'UPI', 'KAUSTUBH ZHIMBRE', NULL, NULL, NULL, NULL, '70% PAYMENT ON WEDDING DAY & REMAINING ON DELIVERY ', NULL, '2026-06-05 10:12:54', '2026-07-14 08:38:55'),
(10, '003', NULL, NULL, 'Wedding', '2026-05-30', '2026-05-30', '2026-06-27', 0.00, 0.00, 'fixed', 0.00, 0.00, 17500.00, 'Partial', 17500.00, 'Planning', 'UPI', 'Shambhu Chavan', NULL, NULL, NULL, NULL, 'REMAINING PAYMENT ON WEDDING DAY ', NULL, '2026-06-05 10:21:54', '2026-07-14 08:39:21'),
(11, '004', NULL, NULL, 'Wedding', '2026-06-10', '2026-06-10', '2026-06-27', 0.00, 0.00, 'fixed', 0.00, 0.00, 70000.00, 'Sent', 50000.00, 'Editing', 'UPI', 'Mayur Nadgire ', NULL, NULL, NULL, NULL, '', NULL, '2026-06-10 14:45:08', '2026-07-14 08:38:25'),
(12, '005', NULL, NULL, 'Wedding', '2026-06-13', '2026-06-13', '2026-07-09', 0.00, 0.00, 'fixed', 0.00, 0.00, 35000.00, 'Sent', 25000.00, 'Editing', 'UPI', 'Ajinkya Kadam', NULL, NULL, NULL, NULL, '', NULL, '2026-06-13 14:54:52', '2026-07-14 08:39:58');

-- --------------------------------------------------------

--
-- Table structure for table `invoice_items`
--

CREATE TABLE `invoice_items` (
  `id` int(11) NOT NULL,
  `invoice_id` int(11) DEFAULT NULL,
  `service_id` int(11) DEFAULT NULL,
  `serviceName` varchar(255) DEFAULT NULL,
  `quantity` int(11) DEFAULT 1,
  `days` int(11) DEFAULT 1,
  `ratePerDay` decimal(15,2) NOT NULL,
  `total` decimal(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `love_stories`
--

CREATE TABLE `love_stories` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `location` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `thumbnail` text NOT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `display_order` int(11) DEFAULT 1,
  `order` int(11) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `gallery` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `love_stories`
--

INSERT INTO `love_stories` (`id`, `title`, `location`, `description`, `thumbnail`, `status`, `display_order`, `order`, `created_at`, `updated_at`, `gallery`) VALUES
(7, 'Mayur & Gauri ', 'Satara', 'Nestled in the serenity of nature, Gauri and Mayur’s pre-wedding journey unfolds beside a tranquil stream, where laughter flows as effortlessly as the water around them. Surrounded by lush greenery and the gentle sounds of nature, the couple shares intimate moments filled with genuine smiles, playful conversations, and dreams of a beautiful future together.\n\nTheir paper boat-themed shoot symbolizes a love that began with simple moments and now sails toward a lifetime of togetherness. Sitting hand in hand on river stones, watching their paper boats drift downstream, Gauri and Mayur embrace the joy of companionship and the excitement of new beginnings.\n\nThis love story is a reminder that the most beautiful journeys start with the smallest gestures—and when two hearts move in the same direction, every path becomes an unforgettable adventure.\n\n“Like paper boats carried by a gentle stream, Gauri & Mayur’s love flows effortlessly toward forever.” ❤️✨', 'uploads/stories/stories_1780655220_03bd3653.webp', 'Active', 2, 2, '2026-06-05 10:27:37', '2026-06-06 14:47:12', 'uploads/stories/gallery/stories_gallery_1780655222_a2b9c30d.webp~%~uploads/stories/gallery/stories_gallery_1780655225_391d803a.webp~%~uploads/stories/gallery/stories_gallery_1780655227_6a5d730e.webp~%~uploads/stories/gallery/stories_gallery_1780655229_eaa1b66d.webp~%~uploads/stories/gallery/stories_gallery_1780655232_145de266.webp~%~uploads/stories/gallery/stories_gallery_1780655235_cca6b1e8.webp~%~uploads/stories/gallery/stories_gallery_1780655238_8611c3b5.webp~%~uploads/stories/gallery/stories_gallery_1780655240_a4b954c0.webp~%~uploads/stories/gallery/stories_gallery_1780655243_58a74fd0.webp~%~uploads/stories/gallery/stories_gallery_1780655245_9310d405.webp~%~uploads/stories/gallery/stories_gallery_1780655247_367ce8f3.webp~%~uploads/stories/gallery/stories_gallery_1780655249_9e12b0a4.webp~%~uploads/stories/gallery/stories_gallery_1780655251_17287795.webp~%~uploads/stories/gallery/stories_gallery_1780655253_2893584b.webp~%~uploads/stories/gallery/stories_gallery_1780655255_0a657dcd.webp'),
(9, 'Royal Wedding', 'Ishwarpur', 'Vijay & Shubhada — A Timeless Maharashtrian Wedding Story❤️\nRooted in tradition and adorned with the vibrant colors of Maharashtrian culture, Vijay and Shubhada’s wedding was a beautiful celebration of love, family, and heritage.\n\nDressed in elegant traditional attire, the couple embodied grace and royalty. Vijay’s regal pheta and classic dhoti-kurta perfectly complemented Shubhada’s stunning Nauvari saree, creating a picture of timeless Marathi tradition. Every glance they shared, every smile exchanged, and every step they took together reflected the excitement of beginning a new chapter as husband and wife.\n\nTheir wedding was more than just a union of two hearts—it was the coming together of two families, two journeys, and countless dreams. Surrounded by blessings, laughter, and cherished traditions, Vijay and Shubhada embraced the sacred promises of togetherness, trust, and lifelong companionship.\n\nFrom heartfelt moments to joyful celebrations, every frame tells a story of love that is deeply rooted in culture and destined to last forever.\n\n“Wrapped in tradition, blessed by love, and united for a lifetime — Vijay & Shubhada’s wedding is a beautiful tale of two souls becoming one.” ✨❤️📸\n\n— The Patil Photography & Films', 'uploads/stories/stories_1780655638_5588618b.webp', 'Active', 1, 1, '2026-06-05 10:34:03', '2026-06-06 14:47:12', 'uploads/stories/gallery/stories_gallery_1780655638_5abc80a8.webp~%~uploads/stories/gallery/stories_gallery_1780655639_40338b9e.webp~%~uploads/stories/gallery/stories_gallery_1780655639_0df95ba4.webp~%~uploads/stories/gallery/stories_gallery_1780655639_d72f0506.webp~%~uploads/stories/gallery/stories_gallery_1780655639_e3c85b9d.webp~%~uploads/stories/gallery/stories_gallery_1780655639_533fb5c2.webp~%~uploads/stories/gallery/stories_gallery_1780655640_ce7f6713.webp~%~uploads/stories/gallery/stories_gallery_1780655640_f3c8d5de.webp~%~uploads/stories/gallery/stories_gallery_1780655640_f4ac24a6.webp~%~uploads/stories/gallery/stories_gallery_1780655640_b00e8948.webp~%~uploads/stories/gallery/stories_gallery_1780655640_3feb8858.webp~%~uploads/stories/gallery/stories_gallery_1780655640_b6c320c5.webp~%~uploads/stories/gallery/stories_gallery_1780655640_edcc2b4f.webp~%~uploads/stories/gallery/stories_gallery_1780655641_9fed5d46.webp~%~uploads/stories/gallery/stories_gallery_1780655641_fe3006d5.webp~%~uploads/stories/gallery/stories_gallery_1780655641_97650188.webp~%~uploads/stories/gallery/stories_gallery_1780655641_6ba9408b.webp~%~uploads/stories/gallery/stories_gallery_1780655641_89e8c6e6.webp~%~uploads/stories/gallery/stories_gallery_1780655641_57adc979.webp~%~uploads/stories/gallery/stories_gallery_1780655641_ea26eb37.webp~%~uploads/stories/gallery/stories_gallery_1780655642_51fd5140.webp~%~uploads/stories/gallery/stories_gallery_1780655642_40fc1a6e.webp~%~uploads/stories/gallery/stories_gallery_1780655642_43dcfeaf.webp~%~uploads/stories/gallery/stories_gallery_1780655642_d328b8da.webp~%~uploads/stories/gallery/stories_gallery_1780655642_2091fa72.webp~%~uploads/stories/gallery/stories_gallery_1780655642_d38070a9.webp~%~uploads/stories/gallery/stories_gallery_1780655642_1e0ffa0f.webp~%~uploads/stories/gallery/stories_gallery_1780655643_12740e97.webp~%~uploads/stories/gallery/stories_gallery_1780655643_6973e6b0.webp'),
(10, 'Vintage Prewedding', 'Koyna', 'Sumit & Supriya – A Vintage Love Story\n\nSteeped in nostalgia and inspired by the charm of old-world romance, Sumit and Supriya’s pre-wedding shoot takes us back to a simpler time. Set against the backdrop of quiet streets, classic auto-rickshaws, and timeless surroundings, their story beautifully captures the essence of vintage love.\n\nDressed in elegant retro-inspired attire, the couple effortlessly blends into the old-town atmosphere, creating moments that feel straight out of a cherished memory. Every frame reflects the warmth of companionship, the comfort of familiar roads, and the beauty of a love that grows stronger with every journey shared together.\n\nTheir vintage-themed shoot is a celebration of genuine connection—where love isn\'t measured by grand gestures, but by the simple joy of walking side by side, creating memories in the places that feel like home.\n\n“Some love stories never go out of style. Like the timeless streets they walked together, Sumit & Supriya’s love is beautifully vintage, endlessly charming, and destined to last forever.” ❤️✨📸\n\n— The Patil Photography & Films', 'uploads/stories/stories_1780657367_db21910c.webp', 'Active', 4, 4, '2026-06-05 11:03:24', '2026-06-06 14:47:12', 'uploads/stories/gallery/stories_gallery_1780657369_b7614799.webp~%~uploads/stories/gallery/stories_gallery_1780657375_53e32881.webp~%~uploads/stories/gallery/stories_gallery_1780657377_607d8b51.webp~%~uploads/stories/gallery/stories_gallery_1780657379_8714ef14.webp~%~uploads/stories/gallery/stories_gallery_1780657381_1a028e7c.webp~%~uploads/stories/gallery/stories_gallery_1780657384_0e21cfa7.webp~%~uploads/stories/gallery/stories_gallery_1780657387_989c2b82.webp~%~uploads/stories/gallery/stories_gallery_1780657390_2438a259.webp~%~uploads/stories/gallery/stories_gallery_1780657392_6e98e4c0.webp~%~uploads/stories/gallery/stories_gallery_1780657395_930d0807.webp'),
(11, 'Kajal & Akshay — A Love Story from Mumbai to Karad', 'Karad', 'Some love stories begin in the rush of city lights and find their forever in the warmth of traditions. Kajal and Akshay’s journey is one such beautiful tale—two hearts brought together in Mumbai and united forever amidst the blessings of family and culture in Karad.\n\nWhat started as a bond filled with understanding, laughter, and countless shared dreams gradually blossomed into a love meant to last a lifetime. Through every conversation, every challenge, and every cherished moment, they discovered a companionship that felt like home.\n\nSurrounded by their loved ones in the heart of Karad, Kajal and Akshay celebrated their wedding with vibrant Maharashtrian traditions and heartfelt emotions. Dressed in elegant traditional attire, they exchanged sacred vows around the holy fire, promising to stand by each other through every season of life. Every ritual, every smile, and every blessing marked the beginning of a new chapter filled with love, trust, and togetherness.\n\nFrom the fast-paced streets of Mumbai to the sacred wedding rituals in Karad, their journey is a beautiful reminder that true love always finds its way home.\n\n“Miles apart, hearts aligned—Kajal & Akshay’s story is a celebration of love, tradition, and a lifetime of togetherness.” ❤️✨📸\n\n— The Patil Photography & Films', 'uploads/stories/stories_1780658075_738c2324.webp', 'Active', 5, 5, '2026-06-05 11:14:37', '2026-06-06 14:47:12', 'uploads/stories/gallery/stories_gallery_1780658075_a44af1ab.webp~%~uploads/stories/gallery/stories_gallery_1780658076_d11b5505.webp~%~uploads/stories/gallery/stories_gallery_1780658076_67acea66.webp~%~uploads/stories/gallery/stories_gallery_1780658076_c663b272.webp~%~uploads/stories/gallery/stories_gallery_1780658076_9e2a4d2c.webp~%~uploads/stories/gallery/stories_gallery_1780658076_4ece223f.webp~%~uploads/stories/gallery/stories_gallery_1780658076_9b4678f3.webp~%~uploads/stories/gallery/stories_gallery_1780658076_bb7e77cf.webp~%~uploads/stories/gallery/stories_gallery_1780658077_3a4de77a.webp~%~uploads/stories/gallery/stories_gallery_1780658077_b1bb7ddb.webp~%~uploads/stories/gallery/stories_gallery_1780658077_8260b47a.webp~%~uploads/stories/gallery/stories_gallery_1780658077_398964f4.webp~%~uploads/stories/gallery/stories_gallery_1780658077_9a35fea3.webp'),
(12, 'Prajkta & Gaurav ', 'PUNE', 'Prajakta & Gaurav – A Love Story That Began in Pune\n\nSome love stories unfold quietly, growing stronger with every shared moment. Prajakta and Gaurav’s journey began in the vibrant city of Pune, where friendship gradually blossomed into a beautiful bond built on trust, laughter, and understanding.\n\nFrom long conversations and countless memories to supporting each other through life\'s milestones, their connection grew deeper with time. What started as two paths crossing in Pune soon became a promise to walk through life together.\n\nTheir wedding day was a perfect reflection of their story—filled with heartfelt smiles, loving glances, and traditions that celebrated not only their union but also the families and memories that brought them here. Dressed in timeless Maharashtrian attire, surrounded by the warmth of their loved ones, Prajakta and Gaurav embraced the beginning of a new chapter with grace and joy.\n\nCaptured by The Patil Photography & Films, every frame tells a story of genuine emotions, timeless traditions, and a love that found its forever in the most beautiful way. ❤️\n\n\"From the streets of Pune to a lifetime of togetherness, Prajakta & Gaurav\'s story is a reminder that the most beautiful journeys begin with a simple connection and grow into forever.\"', 'uploads/stories/stories_1780757172_9277d7e7.webp', 'Active', 3, 3, '2026-06-06 14:46:52', '2026-06-06 14:47:12', 'uploads/stories/gallery/stories_gallery_1780757174_4701e9a8.webp~%~uploads/stories/gallery/stories_gallery_1780757176_35881b56.webp~%~uploads/stories/gallery/stories_gallery_1780757177_90ccc912.webp~%~uploads/stories/gallery/stories_gallery_1780757179_b532e493.webp~%~uploads/stories/gallery/stories_gallery_1780757181_43c5c287.webp~%~uploads/stories/gallery/stories_gallery_1780757183_a02bf8bf.webp~%~uploads/stories/gallery/stories_gallery_1780757184_d8aef0cd.webp~%~uploads/stories/gallery/stories_gallery_1780757186_de562a9a.webp~%~uploads/stories/gallery/stories_gallery_1780757188_515b28d6.webp~%~uploads/stories/gallery/stories_gallery_1780757189_a9bf0f68.webp~%~uploads/stories/gallery/stories_gallery_1780757191_30475d20.webp~%~uploads/stories/gallery/stories_gallery_1780757193_3bd501c4.webp~%~uploads/stories/gallery/stories_gallery_1780757194_7ed44fad.webp~%~uploads/stories/gallery/stories_gallery_1780757196_e52235ff.webp~%~uploads/stories/gallery/stories_gallery_1780757198_b3c7cb4e.webp~%~uploads/stories/gallery/stories_gallery_1780757200_01472e48.webp~%~uploads/stories/gallery/stories_gallery_1780757202_4491fcc2.webp~%~uploads/stories/gallery/stories_gallery_1780757204_9ae847a8.webp~%~uploads/stories/gallery/stories_gallery_1780757206_92e6804e.webp~%~uploads/stories/gallery/stories_gallery_1780757207_44c5e5b9.webp~%~uploads/stories/gallery/stories_gallery_1780757209_962c771c.webp~%~uploads/stories/gallery/stories_gallery_1780757211_1dc6939e.webp');

-- --------------------------------------------------------

--
-- Table structure for table `love_story_gallery`
--

CREATE TABLE `love_story_gallery` (
  `id` int(11) NOT NULL,
  `love_story_id` int(11) DEFAULT NULL,
  `image` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `customerName` varchar(255) DEFAULT NULL,
  `customerPhone` varchar(50) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `event_name` varchar(255) DEFAULT NULL,
  `photographyType` varchar(100) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `event_end_date` date DEFAULT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `services` text DEFAULT NULL,
  `albumPages` int(11) DEFAULT NULL,
  `amount` decimal(15,2) DEFAULT 0.00,
  `paidAmount` decimal(15,2) DEFAULT 0.00,
  `remaining_amount` decimal(15,2) DEFAULT 0.00,
  `deliverables` varchar(255) DEFAULT NULL,
  `delivery_date` date DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Pending',
  `notes` text DEFAULT NULL,
  `serviceConfig` text DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `customerName`, `customerPhone`, `email`, `event_name`, `photographyType`, `location`, `date`, `event_end_date`, `start_time`, `end_time`, `services`, `albumPages`, `amount`, `paidAmount`, `remaining_amount`, `deliverables`, `delivery_date`, `status`, `notes`, `serviceConfig`, `created_at`, `updated_at`) VALUES
(7, 'kaustubh zhimbre ', '7071703535', '', '', 'Wedding', 'PUNE', '2026-06-24', '2026-06-24', '00:00:00', '00:00:00', '[\"Traditional Photography\",\"Candid Photography\",\"Cinematic Video\",\"Traditional Video\"]', NULL, 55000.00, 5000.00, 50000.00, '', '2026-07-15', 'Pending', '', '{\"email\":\"\",\"event_name\":\"\",\"photography_type\":\"Wedding\",\"location\":\"PUNE\",\"start_time\":\"00:00:00\",\"end_time\":\"00:00:00\",\"service\":\"Traditional Photography, Candid Photography, Cinematic Video, Traditional Video\",\"album_pages\":\"\",\"amount_paid\":\"5000.00\",\"remaining_amount\":\"50000.00\",\"notes\":\"\",\"deliverables\":\"\",\"delivery_date\":\"2026-07-15\",\"name\":\"kaustubh zhimbre \",\"whatsapp_no\":\"7071703535\",\"order_status\":\"In Progress\",\"event_date\":\"2026-06-24\",\"event_end_date\":\"2026-06-24\"}', '2026-06-05 09:18:59', '2026-06-05 09:18:59'),
(8, 'Shambhu chavan ', '9075515361', '', '', 'Wedding', 'marul', '2026-06-26', '2026-06-27', '00:00:00', '00:00:00', '[\"Traditional Photography\"]', 30, 17500.00, 2000.00, 15500.00, '', '2026-07-15', 'Pending', '', '{\"email\":\"\",\"event_name\":\"\",\"photography_type\":\"Wedding\",\"location\":\"marul\",\"start_time\":\"00:00:00\",\"end_time\":\"00:00:00\",\"service\":\"Traditional Photography\",\"album_pages\":\"30\",\"amount_paid\":\"2000.00\",\"remaining_amount\":\"15500.00\",\"notes\":\"\",\"deliverables\":\"\",\"delivery_date\":\"2026-07-15\",\"name\":\"Shambhu chavan \",\"whatsapp_no\":\"9075515361\",\"order_status\":\"Pending\",\"event_date\":\"2026-06-26\",\"event_end_date\":\"2026-06-27\"}', '2026-06-05 09:21:13', '2026-06-05 09:21:13'),
(9, 'shantanu chavan photography ', '98233807677', '', '', 'Wedding', 'marali', '2026-06-18', '2026-06-19', '00:00:00', '00:00:00', '[\"Cinematic Video\",\"Traditional Video\",\"Drone\"]', NULL, 13500.00, 0.00, 13500.00, '', '2026-07-10', 'Pending', 'highlights + traditional video with edits', '{\"email\":\"\",\"event_name\":\"\",\"photography_type\":\"Wedding\",\"location\":\"marali\",\"start_time\":\"00:00:00\",\"end_time\":\"00:00:00\",\"service\":\"Cinematic Video, Traditional Video, Drone\",\"album_pages\":\"\",\"amount_paid\":\"0.00\",\"remaining_amount\":\"13500.00\",\"notes\":\"highlights + traditional video with edits\",\"deliverables\":\"\",\"delivery_date\":\"2026-07-10\",\"name\":\"shantanu chavan photography \",\"whatsapp_no\":\"98233807677\",\"order_status\":\"Pending\",\"event_date\":\"2026-06-18\",\"event_end_date\":\"2026-06-19\"}', '2026-06-05 09:24:06', '2026-06-05 09:24:06'),
(10, 'mayur nadgire ', '7057597069', '', '', 'Wedding', 'Solapur', '2026-06-26', '2026-06-27', '00:00:00', '00:00:00', '[\"Traditional Photography\",\"Candid Photography\",\"Cinematic Video\",\"Traditional Video\",\"Album 30 page\"]', 30, 70000.00, 10000.00, 60000.00, '15-20', '2026-07-12', 'Pending', '', '{\"email\":\"\",\"event_name\":\"\",\"photography_type\":\"Wedding\",\"location\":\"Solapur\",\"start_time\":\"\",\"end_time\":\"\",\"service\":\"Traditional Photography, Candid Photography, Cinematic Video, Traditional Video, Album 30 page \",\"album_pages\":\"30\",\"amount_paid\":\"10000\",\"remaining_amount\":60000,\"notes\":\"\",\"deliverables\":\"15-20\",\"delivery_date\":\"2026-07-12\",\"name\":\"mayur nadgire \",\"whatsapp_no\":\"7057597069\",\"order_status\":\"In Progress\",\"event_date\":\"2026-06-26\",\"event_end_date\":\"2026-06-27\"}', '2026-06-10 14:43:36', '2026-06-10 14:43:36'),
(11, 'amit Nagunana ', '8432834254', '', '', 'Wedding', 'sajur marul', '2026-06-23', '2026-06-24', '00:00:00', '00:00:00', '[\"Traditional Photography\"]', NULL, 7000.00, 0.00, 7000.00, '2 days ', '2026-06-25', 'Pending', 'Yuraj Suryawanshi on exposing ', '{\"email\":\"\",\"event_name\":\"\",\"photography_type\":\"Wedding\",\"location\":\"sajur marul\",\"start_time\":\"00:00:00\",\"end_time\":\"00:00:00\",\"service\":\"Traditional Photography\",\"album_pages\":\"\",\"amount_paid\":\"0.00\",\"remaining_amount\":\"7000.00\",\"notes\":\"Yuraj Suryawanshi on exposing \",\"deliverables\":\"2 days \",\"delivery_date\":\"2026-06-25\",\"name\":\"amit Nagunana \",\"whatsapp_no\":\"8432834254\",\"order_status\":\"Pending\",\"event_date\":\"2026-06-23\",\"event_end_date\":\"2026-06-24\"}', '2026-06-11 15:18:01', '2026-06-11 15:18:01'),
(12, 'Ajinkya Kadam ', '7378305595', '', '', 'Wedding', '', '2026-07-08', '2026-07-09', '00:00:00', '00:00:00', '[\"Traditional Photography\",\"Traditional Video\",\"Album 30 page\"]', 30, 35000.00, 5000.00, 30000.00, '15', '2026-07-24', 'Pending', '', '{\"email\":\"\",\"event_name\":\"\",\"photography_type\":\"Wedding\",\"location\":\"\",\"start_time\":\"\",\"end_time\":\"\",\"service\":\"Traditional Photography, Traditional Video, Album 30 page \",\"album_pages\":\"30\",\"amount_paid\":\"5000\",\"remaining_amount\":30000,\"notes\":\"\",\"deliverables\":\"15\",\"delivery_date\":\"2026-07-24\",\"name\":\"Ajinkya Kadam \",\"whatsapp_no\":\"7378305595\",\"order_status\":\"In Progress\",\"event_date\":\"2026-07-08\",\"event_end_date\":\"2026-07-09\"}', '2026-06-13 14:26:50', '2026-06-13 14:26:50');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `invoiceId` int(11) NOT NULL,
  `clientId` int(11) NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `paymentDate` date NOT NULL,
  `paymentMethod` enum('Cash','Bank Transfer','UPI','Credit Card','Cheque','Other') NOT NULL,
  `transactionId` varchar(100) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `isRecorded` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `popups`
--

CREATE TABLE `popups` (
  `id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `image` text DEFAULT NULL,
  `isActive` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `subtitle` text DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `popups`
--

INSERT INTO `popups` (`id`, `title`, `content`, `image`, `isActive`, `created_at`, `updated_at`, `subtitle`, `link`, `status`) VALUES
(1, '', '', 'uploads/popups/popups_1775579303_25d86364.jpg', 0, '2026-02-16 11:52:09', '2026-06-05 21:07:34', NULL, NULL, 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `quotations`
--

CREATE TABLE `quotations` (
  `id` int(11) NOT NULL,
  `quotationNumber` varchar(50) NOT NULL,
  `clientId` int(11) DEFAULT NULL,
  `eventType` varchar(100) NOT NULL,
  `quotationDate` date NOT NULL,
  `eventDate` date NOT NULL,
  `validityDate` date NOT NULL,
  `subtotal` decimal(15,2) DEFAULT 0.00,
  `discount` decimal(15,2) DEFAULT 0.00,
  `discountType` enum('fixed','percentage') DEFAULT 'fixed',
  `taxPercentage` decimal(5,2) DEFAULT 0.00,
  `tax` decimal(15,2) DEFAULT 0.00,
  `grandTotal` decimal(15,2) DEFAULT 0.00,
  `paymentTerms` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `thankYouMessage` text DEFAULT NULL,
  `status` enum('Draft','Sent','Accepted','Rejected','Expired','Negotiation') DEFAULT 'Draft',
  `clientName` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `whatsapp_no` varchar(20) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `retainerAmount` decimal(15,2) DEFAULT 0.00,
  `stage` varchar(100) DEFAULT 'Concept',
  `moodboard` text DEFAULT NULL,
  `channel` enum('Email','WhatsApp','Call','Other') DEFAULT 'Email',
  `followUpDate` date DEFAULT NULL,
  `convertedToInvoice` tinyint(1) DEFAULT 0,
  `invoiceId` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `quotations`
--

INSERT INTO `quotations` (`id`, `quotationNumber`, `clientId`, `eventType`, `quotationDate`, `eventDate`, `validityDate`, `subtotal`, `discount`, `discountType`, `taxPercentage`, `tax`, `grandTotal`, `paymentTerms`, `notes`, `thankYouMessage`, `status`, `clientName`, `email`, `whatsapp_no`, `location`, `retainerAmount`, `stage`, `moodboard`, `channel`, `followUpDate`, `convertedToInvoice`, `invoiceId`, `created_at`, `updated_at`) VALUES
(23, 'QT-20260605-755', 0, 'Wedding', '2026-06-05', '2027-01-01', '2026-08-04', 55000.00, 0.00, 'percentage', 0.00, 0.00, 55000.00, '50% advance, 50% on event date', '10 % advance 70% on wedding Day & remaining on delivery ', 'Thank you for choosing The Patil Photography & Film\'s. We look forward to capturing your special moments!', 'Draft', 'Pratik Taybid', '', '9527321096', 'taybid', 0.00, 'Concept', NULL, 'Email', NULL, 0, NULL, '2026-06-05 10:19:48', '2026-06-05 10:19:48'),
(25, 'QT-20260610-135', 0, 'Wedding', '2026-06-10', '2026-06-27', '2026-06-27', 70000.00, 0.00, 'percentage', 0.00, 0.00, 70000.00, '50% advance, 50% on event date', '', 'Thank you for choosing The Patil Photography & Film\'s. We look forward to capturing your special moments!', 'Draft', 'Mayur Nadgire', '', '7057597069', 'Solapur ', 0.00, 'Concept', NULL, 'Email', NULL, 0, NULL, '2026-06-10 14:56:11', '2026-06-10 14:56:11'),
(28, 'QT-20260610-430', 0, 'Wedding', '2026-06-10', '2026-07-09', '2026-07-09', 40000.00, 0.00, 'percentage', 0.00, 0.00, 40000.00, '50% advance, 50% on event date', 'Order Details\ntraditional Video - 30-40 mins \nHighlight 3-4 min \nAll Raw Data \n1 Pendrive \n30 page contain _ 240 photos \nextra page extra will be charge extra amount \nPayment Schedule\n20% – Booking Confirmation Advance (Non-Refundable)\n60% – Due 7 days before the event date (or on the event day)\n20% – Due before final delivery of edited photographs, albums, and films', 'Thank you for choosing The Patil Photography & Film\'s. We look forward to capturing your special moments!', 'Draft', 'Ajinkya Kadam', '', '7378305595', 'Sajur', 0.00, 'Concept', NULL, 'Email', NULL, 0, NULL, '2026-06-10 15:09:49', '2026-06-10 15:09:49'),
(29, 'QT-20260613-489', 0, 'Wedding', '2026-06-13', '2026-08-15', '2026-06-29', 62000.00, 5.00, 'percentage', 0.00, 0.00, 58900.00, '50% advance, 50% on event date', 'Payment Schedule\n20% – Booking Confirmation Advance (Non-Refundable)\n60% – Due 7 days before the event date (or on the event day)\n20% – Due before final delivery of edited photographs, albums, and films', 'Thank you for choosing The Patil Photography & Film\'s. We look forward to capturing your special moments!', 'Draft', 'Ruturaj Tasavde', '', '9579787616', 'Tasavde', 0.00, 'Concept', NULL, 'Email', NULL, 0, NULL, '2026-06-13 14:48:02', '2026-06-13 14:48:02'),
(30, 'QT-20260618-076', 0, 'Wedding', '2026-06-18', '2026-07-11', '2026-07-11', 38000.00, 0.00, 'percentage', 0.00, 0.00, 38000.00, '50% advance, 50% on event date', '', 'Thank you for choosing The Patil Photography & Film\'s. We look forward to capturing your special moments!', 'Draft', 'Akshay Jadhav', '', '‪+91 91 6859 272 3‬', 'Aatke', 0.00, 'Concept', NULL, 'Email', NULL, 0, NULL, '2026-06-18 14:44:48', '2026-06-18 14:44:48');

-- --------------------------------------------------------

--
-- Table structure for table `quotation_items`
--

CREATE TABLE `quotation_items` (
  `id` int(11) NOT NULL,
  `quotation_id` int(11) DEFAULT NULL,
  `service_id` int(11) DEFAULT NULL,
  `serviceName` varchar(255) DEFAULT NULL,
  `quantity` int(11) DEFAULT 1,
  `days` int(11) DEFAULT 1,
  `ratePerDay` decimal(15,2) NOT NULL,
  `total` decimal(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `quotation_items`
--

INSERT INTO `quotation_items` (`id`, `quotation_id`, `service_id`, `serviceName`, `quantity`, `days`, `ratePerDay`, `total`) VALUES
(14, 23, NULL, 'Traditional Photography', 1, 2, 6000.00, 12000.00),
(15, 23, NULL, 'Candid Photography', 1, 1, 8000.00, 8000.00),
(16, 23, NULL, 'Cinematic Video', 1, 1, 25000.00, 25000.00),
(17, 23, NULL, 'Album 30 page ', 1, 1, 10000.00, 10000.00),
(28, 25, NULL, 'Traditional Photography', 1, 2, 5000.00, 10000.00),
(29, 25, NULL, 'Candid Photography', 1, 2, 10000.00, 20000.00),
(30, 25, NULL, 'Cinematic Video', 1, 1, 20000.00, 20000.00),
(31, 25, NULL, 'Traditional Video', 1, 1, 10000.00, 10000.00),
(32, 25, NULL, 'Album 30 page ', 1, 1, 10000.00, 10000.00),
(42, 28, NULL, 'Traditional Photography', 1, 1, 12000.00, 12000.00),
(43, 28, NULL, 'Traditional Video', 1, 1, 20000.00, 20000.00),
(44, 28, NULL, 'Album 30 page ', 1, 1, 8000.00, 8000.00),
(45, 29, NULL, 'Traditional Photography', 1, 1, 7000.00, 7000.00),
(46, 29, NULL, 'Candid Photography', 1, 1, 8000.00, 8000.00),
(47, 29, NULL, 'Cinematic Video', 1, 1, 20000.00, 20000.00),
(48, 29, NULL, 'Traditional Video', 1, 1, 12000.00, 12000.00),
(49, 29, NULL, 'Album 30 page ', 1, 1, 10000.00, 10000.00),
(50, 29, NULL, 'Drone', 1, 1, 5000.00, 5000.00),
(51, 30, NULL, 'Traditional Photography', 1, 1, 8000.00, 8000.00),
(52, 30, NULL, 'Cinematic Video', 1, 1, 20000.00, 20000.00),
(53, 30, NULL, 'Album 30 page ', 1, 1, 10000.00, 10000.00);

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `basePrice` decimal(15,2) DEFAULT 0.00,
  `ratePerDay` decimal(15,2) DEFAULT 0.00,
  `category` varchar(100) DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `name`, `description`, `basePrice`, `ratePerDay`, `category`, `status`, `created_at`, `updated_at`) VALUES
(5, 'Cinematic Video', 'Retouching and color managed delivery pipeline.', 0.00, 0.00, 'photography', 'Active', '2026-02-16 12:22:59', '2026-03-02 10:57:18'),
(6, 'Traditional Photography', NULL, 0.00, 0.00, 'photography', 'Active', '2026-03-02 10:53:43', '2026-03-02 10:57:05'),
(7, 'Drone Shoot', NULL, 0.00, 0.00, 'drone', 'Active', '2026-03-02 10:54:04', '2026-03-02 10:54:04'),
(8, 'Traditional Video', NULL, 0.00, 0.00, 'video', 'Active', '2026-03-02 10:54:39', '2026-03-02 10:55:55'),
(9, 'Candid Photography', NULL, 0.00, 0.00, 'photography', 'Active', '2026-03-02 10:56:38', '2026-03-02 10:56:38'),
(10, 'Reel', NULL, 0.00, 0.00, 'video', 'Active', '2026-03-02 10:56:55', '2026-03-02 10:56:55'),
(11, 'Birthday Shoot', NULL, 0.00, 0.00, 'photography', 'Active', '2026-03-02 11:37:18', '2026-03-02 11:37:18'),
(19, 'Album 30 page ', NULL, 0.00, 0.00, 'photography', 'Active', '2026-05-18 08:18:23', '2026-05-18 08:18:23'),
(20, 'Drone', NULL, 0.00, 5000.00, 'drone', 'Active', '2026-06-05 09:22:58', '2026-06-05 09:22:58'),
(21, 'Drone', NULL, 0.00, 5000.00, 'drone', 'Active', '2026-06-05 09:22:59', '2026-06-05 09:22:59');

-- --------------------------------------------------------

--
-- Table structure for table `sliders`
--

CREATE TABLE `sliders` (
  `id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `image` text NOT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `order` int(11) DEFAULT 0,
  `subtitle` varchar(255) DEFAULT NULL,
  `display_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sliders`
--

INSERT INTO `sliders` (`id`, `title`, `image`, `status`, `created_at`, `updated_at`, `order`, `subtitle`, `display_order`) VALUES
(16, 'Mayur & Gauri ', 'uploads/sliders/sliders_1780599740_5f9647f0.webp', 'Active', '2026-06-04 19:02:22', '2026-08-03 07:31:32', 0, 'Like two paper boats finding their way in the same stream, Mayur & Gauri\'s hearts were destined to sail together. ❤️⛵', 0),
(17, 'Shaunak & Rupal', 'uploads/sliders/sliders_1780599923_31b801c9.webp', 'Active', '2026-06-04 19:05:24', '2026-08-03 07:31:32', 2, 'Turning a beautiful proposal into a lifetime of love, laughter, and endless memories. ✨💍', 0),
(18, 'Mayur & Gauri celebrate a love rooted in tradition', 'uploads/sliders/sliders_1780600096_3db4677d.webp', 'Active', '2026-06-04 19:08:18', '2026-10-07 09:40:23', 1, 'Mayur & Gauri embracing tradition at the timeless beauty of Mahuli Sangam, Satara. ✨', 0),
(19, 'Avishkar & Nikita, flying together toward forever.', 'uploads/sliders/sliders_1780600301_4969d814.webp', 'Active', '2026-06-04 19:11:43', '2026-08-03 07:31:32', 3, 'Every paper plane carries a wish; theirs carried a promise. ✨✈️', 0);

-- --------------------------------------------------------

--
-- Table structure for table `social_links`
--

CREATE TABLE `social_links` (
  `id` int(11) NOT NULL,
  `settings_id` int(11) DEFAULT 1,
  `platform` enum('WhatsApp','Instagram','Facebook','YouTube','Twitter','LinkedIn','Other') NOT NULL,
  `url` varchar(255) NOT NULL,
  `icon` varchar(100) DEFAULT '',
  `active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `social_links`
--

INSERT INTO `social_links` (`id`, `settings_id`, `platform`, `url`, `icon`, `active`) VALUES
(35, 1, 'Instagram', 'https://www.instagram.com/thepatilphotography/', '', 1),
(36, 1, 'YouTube', 'https://www.youtube.com/@aakashdharmepatil', '', 1),
(37, 1, 'WhatsApp', 'https://wa.me/9168746332', '', 1);

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `id` int(11) NOT NULL DEFAULT 1,
  `businessName` varchar(255) DEFAULT 'The Patil Photography & Film''s',
  `primaryLogo` text DEFAULT NULL,
  `secondaryLogo` text DEFAULT NULL,
  `backgroundImage` text DEFAULT NULL,
  `contactEmail` varchar(100) DEFAULT NULL,
  `contactPhone` varchar(20) DEFAULT NULL,
  `primaryMobileNumber` varchar(20) DEFAULT NULL,
  `secondaryMobileNumber` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `gstNumber` varchar(50) DEFAULT NULL,
  `hideServices` tinyint(1) DEFAULT 0,
  `websiteUrl` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`id`, `businessName`, `primaryLogo`, `secondaryLogo`, `backgroundImage`, `contactEmail`, `contactPhone`, `primaryMobileNumber`, `secondaryMobileNumber`, `address`, `gstNumber`, `hideServices`, `websiteUrl`, `created_at`, `updated_at`) VALUES
(1, 'The Patil Photography & Film\'s', 'uploads/settings/settings_1775496947_206b6132.png', 'uploads/settings/settings_1775580213_d4152723.png', 'uploads/settings/settings_1777549663_7a031d88.webp', 'thepatilphotographyfilms@gmail.com', NULL, '9168746332', '9322959028', 'Sakurdi Peth Tambve Fata Ashokraj Super market karad patan Road Karad, Maharashtra, India.', '', 0, '', '2026-03-16 16:06:01', '2026-05-02 14:04:31');

-- --------------------------------------------------------

--
-- Table structure for table `team_members`
--

CREATE TABLE `team_members` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `role` varchar(100) DEFAULT NULL,
  `image` text DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `text` text DEFAULT NULL,
  `rating` int(11) DEFAULT 5,
  `status` enum('Active','Inactive','Pending') DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `display_order` int(11) NOT NULL DEFAULT 0,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `role` varchar(100) DEFAULT NULL,
  `thumbnail` text DEFAULT NULL,
  `order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `testimonials`
--

INSERT INTO `testimonials` (`id`, `name`, `text`, `rating`, `status`, `created_at`, `display_order`, `updated_at`, `role`, `thumbnail`, `order`) VALUES
(14, 'Vijay & Shubhada', 'We had an amazing experience with The Patil Photography & Film\'s. They beautifully captured every important Maharashtrian wedding ritual, from Haldi to Saat Phere. The team was professional, friendly, and made us feel comfortable. Every photo reflects real emotions. Our family loved the album. Highly recommended for anyone looking for quality wedding photography.', 5, 'Active', '2026-04-07 17:50:51', 0, '2026-06-06 14:54:28', 'Karad', 'uploads/testimonials/testimonials_1775584251_39bd8fbf.jpg', 0),
(15, 'Kajal & Akshay', 'The Patil Photography & Film\'s did a fantastic job at our wedding. They captured every small detail and special moment beautifully. The team understood Maharashtrian rituals and emotions very well. Photos and videos came out beyond our expectations. We will always cherish these memories. Highly professional and creative team.', 5, 'Active', '2026-04-07 17:52:16', 0, '2026-06-06 14:54:27', ' Karad', 'uploads/testimonials/testimonials_1775584336_cf71b340.jpg', 1),
(16, 'Gauri & Mayur', 'Choosing The Patil Photography & Film\'s was the best decision for our wedding. They captured all our Maharashtrian traditions perfectly, including Sakharpuda and wedding vidhis. The photos are natural, elegant, and emotional. The team was very supportive and punctual. We are truly happy and thankful for these lifetime memories.', 5, 'Active', '2026-04-07 17:53:28', 0, '2026-06-06 14:54:26', 'Karad', 'uploads/testimonials/testimonials_1775584406_758e0890.webp', 2),
(17, 'Shaunak & Rupal', 'We had an amazing experience during our photoshoot. The photographer made us feel very comfortable from the beginning, which helped us be natural in front of the camera. The sunset location was perfect, and the way the moments were captured was truly beautiful. Every photo reflects real emotions, love, and happiness. We didn’t feel like we were posing; it felt like we were just enjoying our time together. The final pictures came out better than we expected. We are really happy with the results and will always cherish these memories. Highly recommended for anyone looking for natural and beautiful photography.', 5, 'Active', '2026-04-07 17:54:55', 0, '2026-06-06 14:54:25', 'Mumbai', 'uploads/testimonials/testimonials_1775584493_ef4de58e.webp', 3);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('user','admin','editor') DEFAULT 'user',
  `phone` varchar(20) DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `resetToken` varchar(255) DEFAULT NULL,
  `resetTokenExpiry` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `phone`, `status`, `resetToken`, `resetTokenExpiry`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@example.com', '$2y$10$YourHashedPasswordHere', 'admin', NULL, 'Active', NULL, NULL, '2026-03-16 16:06:01', '2026-03-16 16:06:01'),
(2, 'Admin', 'admin@lumina.studio', '$2y$10$Tmrg02jULbxluSeh/YNu2ueUu53vd/dUBmDTpphdP9Abe0Z.eBB8O', 'admin', NULL, 'Active', NULL, NULL, '2026-03-28 13:07:14', '2026-03-28 13:07:14'),
(9, 'Aakash Dharme', 'thepatilphotographyfilms@gmail.com', '$2y$10$GAzgx8hfHANAAnGOIswvWuAePfLaeT4HClcQmBlbDv7TgvqeqRbFW', 'user', '', 'Active', NULL, NULL, '2026-05-12 16:31:03', '2026-05-12 16:31:03');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `assets`
--
ALTER TABLE `assets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `enquiries`
--
ALTER TABLE `enquiries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `enquiry_events`
--
ALTER TABLE `enquiry_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `enquiry_id` (`enquiry_id`);

--
-- Indexes for table `enquiry_services`
--
ALTER TABLE `enquiry_services`
  ADD PRIMARY KEY (`id`),
  ADD KEY `enquiry_id` (`enquiry_id`);

--
-- Indexes for table `event_types`
--
ALTER TABLE `event_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `films`
--
ALTER TABLE `films`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gallery`
--
ALTER TABLE `gallery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `invoiceNumber` (`invoiceNumber`);

--
-- Indexes for table `invoice_items`
--
ALTER TABLE `invoice_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_id` (`invoice_id`);

--
-- Indexes for table `love_stories`
--
ALTER TABLE `love_stories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `love_story_gallery`
--
ALTER TABLE `love_story_gallery`
  ADD PRIMARY KEY (`id`),
  ADD KEY `love_story_id` (`love_story_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoiceId` (`invoiceId`);

--
-- Indexes for table `popups`
--
ALTER TABLE `popups`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `quotations`
--
ALTER TABLE `quotations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `quotationNumber` (`quotationNumber`);

--
-- Indexes for table `quotation_items`
--
ALTER TABLE `quotation_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quotation_id` (`quotation_id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sliders`
--
ALTER TABLE `sliders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `social_links`
--
ALTER TABLE `social_links`
  ADD PRIMARY KEY (`id`),
  ADD KEY `settings_id` (`settings_id`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `team_members`
--
ALTER TABLE `team_members`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `assets`
--
ALTER TABLE `assets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `enquiries`
--
ALTER TABLE `enquiries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `enquiry_events`
--
ALTER TABLE `enquiry_events`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT for table `enquiry_services`
--
ALTER TABLE `enquiry_services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `event_types`
--
ALTER TABLE `event_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `films`
--
ALTER TABLE `films`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `gallery`
--
ALTER TABLE `gallery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT for table `invoices`
--
ALTER TABLE `invoices`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `invoice_items`
--
ALTER TABLE `invoice_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `love_stories`
--
ALTER TABLE `love_stories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `love_story_gallery`
--
ALTER TABLE `love_story_gallery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `popups`
--
ALTER TABLE `popups`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `quotations`
--
ALTER TABLE `quotations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `quotation_items`
--
ALTER TABLE `quotation_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `sliders`
--
ALTER TABLE `sliders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `social_links`
--
ALTER TABLE `social_links`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `team_members`
--
ALTER TABLE `team_members`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `enquiry_events`
--
ALTER TABLE `enquiry_events`
  ADD CONSTRAINT `enquiry_events_ibfk_1` FOREIGN KEY (`enquiry_id`) REFERENCES `enquiries` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `enquiry_services`
--
ALTER TABLE `enquiry_services`
  ADD CONSTRAINT `enquiry_services_ibfk_1` FOREIGN KEY (`enquiry_id`) REFERENCES `enquiries` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `invoice_items`
--
ALTER TABLE `invoice_items`
  ADD CONSTRAINT `invoice_items_ibfk_1` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `love_story_gallery`
--
ALTER TABLE `love_story_gallery`
  ADD CONSTRAINT `love_story_gallery_ibfk_1` FOREIGN KEY (`love_story_id`) REFERENCES `love_stories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`invoiceId`) REFERENCES `invoices` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quotation_items`
--
ALTER TABLE `quotation_items`
  ADD CONSTRAINT `quotation_items_ibfk_1` FOREIGN KEY (`quotation_id`) REFERENCES `quotations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `social_links`
--
ALTER TABLE `social_links`
  ADD CONSTRAINT `social_links_ibfk_1` FOREIGN KEY (`settings_id`) REFERENCES `system_settings` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

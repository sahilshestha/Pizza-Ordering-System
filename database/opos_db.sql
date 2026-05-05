-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 25, 2026 at 10:08 AM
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
-- Database: `opos_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(30) NOT NULL,
  `client_ip` varchar(20) NOT NULL,
  `user_id` int(30) NOT NULL,
  `product_id` int(30) NOT NULL,
  `qty` int(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`id`, `client_ip`, `user_id`, `product_id`, `qty`) VALUES
(49, '', 4, 3, 1);

-- --------------------------------------------------------

--
-- Table structure for table `category_list`
--

CREATE TABLE `category_list` (
  `id` int(30) NOT NULL,
  `name` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category_list`
--

INSERT INTO `category_list` (`id`, `name`) VALUES
(1, 'non-veg pizza'),
(2, 'Thick Crust Pizza'),
(3, 'Sicilian Pizza'),
(4, 'Thin Crust Pizza'),
(6, 'veg pizza');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(30) NOT NULL,
  `name` text NOT NULL,
  `address` text NOT NULL,
  `mobile` text NOT NULL,
  `email` text NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `name`, `address`, `mobile`, `email`, `status`) VALUES
(22, 'Lasta Maharjan', 'Lubhoo,Lalitpur', '9843498131', 'lastamaharjan89@gmail.com', 1),
(23, 'Lasta Maharjan', 'Lubhoo,Lalitpur', '9843498131', 'lastamaharjan89@gmail.com', 1),
(24, 'Lasta Maharjan', 'Lubhoo,Lalitpur', '9843498131', 'lastamaharjan89@gmail.com', 1),
(25, 'Sahil  Shrestha', 'Lubhoo', '9823635186', 'sahilshrestha533@gmail.com', 1),
(26, 'Sahil  Shrestha', 'Lubhoo', '9823635186', 'sahilshrestha533@gmail.com', 0),
(27, 'Lasta Maharjan', 'Lubhoo,Lalitpur', '9843498131', 'lastamaharjan89@gmail.com', 0),
(28, 'Lasta Maharjan', 'Lubhoo,Lalitpur', '9843498131', 'lastamaharjan89@gmail.com', 0),
(29, 'Lasta Maharjan', 'Lubhoo,Lalitpur', '9843498131', 'lastamaharjan89@gmail.com', 0),
(30, 'Lasta Maharjan', 'Lubhoo,Lalitpur', '9843498131', 'lastamaharjan89@gmail.com', 0),
(36, 'Lasta Maharjan', 'Lubhoo,Lalitpur', '9843498131', 'lastamaharjan89@gmail.com', 0),
(37, 'Lasta Maharjan', 'Lubhoo,Lalitpur', '9843498131', 'lastamaharjan89@gmail.com', 0),
(38, 'Lasta Maharjan', 'Lubhoo,Lalitpur', '9843498131', 'lastamaharjan89@gmail.com', 0),
(39, 'Sahil Shrestha', 'sacd', '9812345678', 'sahilshrestha234@gmail.com', 0);

-- --------------------------------------------------------

--
-- Table structure for table `order_history`
--

CREATE TABLE `order_history` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `total_price` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_history`
--

INSERT INTO `order_history` (`id`, `user_id`, `order_id`, `product_name`, `qty`, `price`, `total_price`, `created_at`) VALUES
(13, 4, 36, 'chicken pizza(300.00)', 1, 300.00, 550.00, '2025-04-07 02:46:50'),
(14, 4, 36, 'cheese pizza($250.00)', 1, 250.00, 550.00, '2025-04-07 02:46:50'),
(15, 4, 37, 'chicken pizza(300.00)', 1, 300.00, 300.00, '2025-04-09 01:59:48'),
(16, 4, 38, 'cheese pizza($250.00)', 1, 250.00, 250.00, '2025-04-15 04:29:08'),
(17, 5, 39, 'cheese pizza($250.00)', 1, 250.00, 550.00, '2026-04-08 06:43:52'),
(18, 5, 39, 'chicken pizza(300.00)', 1, 300.00, 550.00, '2026-04-08 06:43:52');

-- --------------------------------------------------------

--
-- Table structure for table `order_list`
--

CREATE TABLE `order_list` (
  `id` int(30) NOT NULL,
  `order_id` int(30) NOT NULL,
  `product_id` int(30) NOT NULL,
  `qty` int(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_list`
--

INSERT INTO `order_list` (`id`, `order_id`, `product_id`, `qty`) VALUES
(1, 1, 2, 2),
(2, 2, 6, 5),
(3, 3, 9, 2),
(4, 3, 10, 1),
(5, 4, 6, 1),
(6, 5, 7, 1),
(7, 6, 3, 1),
(8, 7, 3, 1),
(9, 8, 6, 1),
(10, 9, 3, 1),
(11, 10, 6, 1),
(12, 10, 5, 1),
(13, 11, 3, 1),
(14, 12, 3, 1),
(15, 13, 3, 1),
(16, 13, 12, 3),
(17, 14, 3, 1),
(18, 15, 2, 1),
(19, 16, 3, 1),
(20, 17, 3, 1),
(21, 18, 3, 2),
(22, 18, 3, 1),
(23, 19, 3, 1),
(24, 20, 3, 1),
(25, 21, 2, 1),
(26, 22, 1, 1),
(27, 23, 6, 1),
(28, 24, 6, 1),
(29, 25, 4, 1),
(30, 26, 2, 1),
(31, 27, 3, 1),
(32, 28, 4, 1),
(33, 29, 3, 1),
(34, 30, 3, 1),
(35, 31, 3, 3),
(36, 32, 1, 1),
(37, 32, 3, 1),
(38, 32, 4, 1),
(39, 33, 1, 1),
(40, 33, 2, 1),
(41, 34, 1, 1),
(42, 34, 3, 1),
(43, 35, 6, 2),
(44, 36, 3, 1),
(45, 36, 2, 1),
(46, 37, 3, 1),
(47, 38, 2, 1),
(48, 39, 2, 1),
(49, 39, 3, 1);

-- --------------------------------------------------------

--
-- Table structure for table `product_list`
--

CREATE TABLE `product_list` (
  `id` int(30) NOT NULL,
  `category_id` int(30) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `price` float NOT NULL DEFAULT 0,
  `img_path` text NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '0= unavailable, 2 Available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_list`
--

INSERT INTO `product_list` (`id`, `category_id`, `name`, `description`, `price`, `img_path`, `status`) VALUES
(1, 4, 'BBQ chicken pizza($450.00)', 'Sicilian pizza with bits of tomato, onion, anchovies, and herbs toppings.', 450, '1743051240_BBQ chicken pizza.jpg', 1),
(2, 1, 'cheese pizza($250.00)', 'Crispy crust with rich tomato sauce and gooey mozzarella.', 250, '1743051300_cheese pizza.jpg', 1),
(3, 2, 'chicken pizza(300.00)', 'Juicy chicken, rich tomato sauce, and melted cheese on a crispy crust.', 300, '1743051360_chicken pizza.jpg', 1),
(4, 2, 'Detroit Style($360.00)', 'Thick, crispy crust with juicy chicken, rich tomato sauce, and caramelized cheese.', 360, '1743051420_Detroit style.jpg', 1),
(5, 4, 'Pepperoni Thin($380.00)', ' Crispy thin crust topped with zesty pepperoni, rich tomato sauce, and melted cheese.', 380, '1743051540_pepperoni thin.jpg', 1),
(6, 2, 'non-veg pizza($350)', ' Loaded with juicy chicken, spicy pepperoni, and rich tomato sauce on a cheesy, crispy crust.', 350, '1743052860_non veg.jpg', 1),
(7, 3, 'Margherita pizza($250)', 'Classic thin crust with rich tomato sauce, fresh mozzarella, and fragrant basil. ', 250, '1743052200_margherita pizza.jpg', 1),
(8, 6, 'Veg pizza($100)', 'A crispy crust topped with fresh veggies, rich tomato sauce, and melted cheese.\r\n', 100, '1743052260_veg pizza.jpg', 1),
(9, 1, 'sea food pizza(500.00)', ' A crispy crust topped with succulent shrimp, calamari, rich tomato sauce, and melted cheese.', 500, '1743053760_sea food pizza.jpg', 1),
(10, 1, 'pork  sasuage  pizza($450.00)', 'Crispy crust loaded with savory pork sausage, rich tomato sauce, and melted cheese.', 450, '1743053820_pork sasuage pizza.jpg', 1),
(11, 1, 'Egg pizza($150)', 'A unique twist with a soft egg, rich tomato sauce, cheese, and a perfectly crispy crust.', 150, '1743053820_egg pizza.jpg', 1),
(12, 1, 'Pork pizza($200)', 'A savory combination of tender pork, rich tomato sauce, and melted cheese on a crispy crust.', 200, '1743053880_pork pizza.jpg', 1);

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `id` int(30) NOT NULL,
  `name` text NOT NULL,
  `email` varchar(200) NOT NULL,
  `contact` varchar(20) NOT NULL,
  `cover_img` text NOT NULL,
  `about_content` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`id`, `name`, `email`, `contact`, `cover_img`, `about_content`) VALUES
(1, 'Crazy Over Pizza', 'crazyoverpizza@gmail.com', '9876543201', '1676509500_pizza-bg.jpg', '&lt;h1 style=&quot;margin-bottom: 0px; padding: 0px; line-height: 90px; color: rgb(0, 0, 0); text-align: center; font-size: 70px; font-family: DauphinPlain;&quot;&gt;About Us&lt;/h1&gt;&lt;h1 style=&quot;margin-bottom: 0px; padding: 0px; line-height: 90px; text-align: center;&quot;&gt;&lt;span style=&quot;color: rgb(105, 103, 103); font-family: century-gothic; font-size: 16px;&quot;&gt;&lt;span style=&quot;font-size:10px;color: rgb(105, 103, 103); font-family: century-gothic;&quot;&gt;&amp;nbsp;&lt;/span&gt;Crazy Over Pizza bakes each pizza with the highest level of care and finesse making sure each bite explodes with flavor.&amp;nbsp;&lt;/span&gt;&lt;span style=&quot;color: rgb(105, 103, 103); font-family: century-gothic; font-size: 16px;&quot;&gt;One of the most popular, yet difficult to replicate dishes is the &ldquo;Pizza&rdquo;. Mad Over Pizza specializes in replicating these pizzas to perfection.&lt;/span&gt;&lt;/h1&gt;&lt;h4 style=&quot;margin: 10px 10px 5px; padding: 0px; line-height: 18px; text-align: center; font-style: italic; color: rgb(0, 0, 0); font-family: &amp;quot;Open Sans&amp;quot;, Arial, sans-serif; font-size: 14px;&quot;&gt;&lt;span style=&quot;font-size:24px;margin: 10px 10px 5px; padding: 0px; line-height: 18px; text-align: center; font-style: italic; color: rgb(0, 0, 0); font-family: &amp;quot;Open Sans&amp;quot;, Arial, sans-serif;&quot;&gt;CONTACT :9876543201&lt;/span&gt;&lt;br&gt;&lt;/h4&gt;&lt;p&gt;&lt;span style=&quot;font-size:24px;margin: 10px 10px 5px; padding: 0px; line-height: 18px; text-align: center; font-style: italic; color: rgb(0, 0, 0); font-family: &amp;quot;Open Sans&amp;quot;, Arial, sans-serif;&quot;&gt;&amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; EMAIL:crazyoverpizza@gmail.com&lt;/span&gt;&lt;/p&gt;&lt;p&gt;&lt;span style=&quot;font-size:24px;margin: 10px 10px 5px; padding: 0px; line-height: 18px; text-align: center; font-style: italic; color: rgb(0, 0, 0); font-family: &amp;quot;Open Sans&amp;quot;, Arial, sans-serif;&quot;&gt;&amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp; &amp;nbsp;&amp;nbsp;&lt;/span&gt;&lt;/p&gt;&lt;p&gt;&lt;/p&gt;&lt;p&gt;&lt;/p&gt;&lt;p&gt;&lt;/p&gt;&lt;p&gt;&lt;/p&gt;');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(30) NOT NULL,
  `name` varchar(200) NOT NULL,
  `username` text NOT NULL,
  `password` varchar(200) NOT NULL,
  `type` tinyint(1) NOT NULL DEFAULT 2 COMMENT '1=admin , 2 = staff'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `username`, `password`, `type`) VALUES
(1, 'Administrator', 'admin', '$2y$10$efDvenHYJ5Fu/xxt1ANbXuRx5/TuzNs/s4k6keUiiFvr2ueE0GmrG', 1),
(2, 'Staff', 'staff', '$2y$10$DJbGDnA6bkOiS0TW08R5FOPruw0wRW4maShgWK8k6FlEfgNjbXsvm', 2);

-- --------------------------------------------------------

--
-- Table structure for table `user_info`
--

CREATE TABLE `user_info` (
  `user_id` int(10) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(300) NOT NULL,
  `password` varchar(300) NOT NULL,
  `mobile` varchar(10) NOT NULL,
  `address` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `user_info`
--

INSERT INTO `user_info` (`user_id`, `first_name`, `last_name`, `email`, `password`, `mobile`, `address`) VALUES
(3, 'Sahil ', 'Shrestha', 'sahilshrestha533@gmail.com', '$2y$10$eUMmlXbIzjLNiD13ZuoP4Og.1kI2XujfpeaZeqpmB1916SkcuqrGe', '9823635186', 'Lubhoo'),
(5, 'Sahil', 'Shrestha', 'sahilshrestha234@gmail.com', '$2y$10$2OPoCnvZ2CBkmSQTvtJqK.NkTQkkpm9wHXgnP8KyfasA1Otuta.K2', '9812345678', 'sacd');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `category_list`
--
ALTER TABLE `category_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_history`
--
ALTER TABLE `order_history`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_list`
--
ALTER TABLE `order_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_list`
--
ALTER TABLE `product_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_info`
--
ALTER TABLE `user_info`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `category_list`
--
ALTER TABLE `category_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `order_history`
--
ALTER TABLE `order_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `order_list`
--
ALTER TABLE `order_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `product_list`
--
ALTER TABLE `product_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `user_info`
--
ALTER TABLE `user_info`
  MODIFY `user_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

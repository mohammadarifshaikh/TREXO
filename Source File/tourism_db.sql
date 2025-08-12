-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 29, 2025 at 07:03 PM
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
-- Database: `tourism_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `package_id` int(11) DEFAULT NULL,
  `destination_id` int(11) DEFAULT NULL,
  `booking_date` date NOT NULL,
  `travel_date` date NOT NULL,
  `num_travelers` int(11) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `status` enum('pending','confirmed','cancelled') DEFAULT 'pending',
  `payment_status` enum('pending','completed') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `user_id`, `package_id`, `destination_id`, `booking_date`, `travel_date`, `num_travelers`, `total_price`, `status`, `payment_status`, `created_at`) VALUES
(19, 12, NULL, 19, '2025-04-08', '2025-04-10', 2, 182400.00, 'pending', 'completed', '2025-04-07 20:22:52'),
(20, 11, 26, NULL, '2025-04-08', '2025-04-11', 1, 15500.00, 'confirmed', 'completed', '2025-04-07 20:58:44'),
(21, 10, 24, NULL, '2025-04-08', '2025-04-09', 1, 80000.00, 'pending', 'pending', '2025-04-07 21:03:55'),
(22, 10, NULL, 20, '2025-04-08', '2025-04-13', 1, 99800.00, 'cancelled', 'pending', '2025-04-07 21:06:18');

-- --------------------------------------------------------

--
-- Table structure for table `destinations`
--

CREATE TABLE `destinations` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `location` varchar(100) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `featured` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `destinations`
--

INSERT INTO `destinations` (`id`, `name`, `description`, `location`, `image`, `price`, `featured`, `created_at`) VALUES
(17, 'Nepal', 'Nepal Tour Package (4 Nights, 3 Days). Explore the breathtaking beauty of the Himalayas and the rich culture of Nepal with our 4-night, 3-day tour package. Perfect for nature lovers, adventure seekers, and spiritual travelers alike.Nepal, a landlocked country in South Asia, is a paradise for adventurers, nature lovers, and spiritual seekers. Known for being home to Mount Everest, the highest peak in the world, Nepal offers a unique blend of breathtaking landscapes, rich cultural heritage, and thrilling outdoor activities. From the bustling streets of Kathmandu to the serene Himalayan trails, Nepal is a destination that promises unforgettable experiences. Packages include: Return air ticket, Overnight stay at hotel, Daily breakfast, Airport transport. What is not included: Lunch and dinner, Sri Lanka visa fee, Personal expenses.', 'Nepal', 'destination_67f42792f1e32.jpg', 70000.00, 1, '2025-03-28 17:29:07'),
(18, 'Sri Lanka', 'Embark on a magical journey to Sri Lanka, the Pearl of the Indian Ocean. This 4-night, 5-day tour offers a perfect blend of culture, nature, and adventure across some of the country top destinations. Destinations: Colombo – Kandy – Nuwara Eliya – Bentota. Packages include: Return air ticket, Overnight stay at hotel, Daily breakfast, Airport transport. What is not included: Lunch and dinner, Sri Lanka visa fee, Personal expenses.', 'Sri Lanka', 'destination_67f4292762b43.jpg', 86200.00, 1, '2025-04-07 19:36:07'),
(19, 'Malaysia', 'Discover the vibrant culture, modern cityscapes, and natural beauty of Malaysia with our 5-night, 6-day tour package. From the buzzing streets of Kuala Lumpur to the scenic beauty of Genting Highlands, this trip promises an unforgettable experience. Packages include: Return air ticket, Overnight stay at hotel, Daily breakfast, Airport transport. What is not included: Lunch and dinner, Malaysia visa fee, Personal expenses.', 'Malaysia', 'destination_67f42a2290dc4.jpg', 91200.00, 1, '2025-04-07 19:40:18'),
(20, 'Singapore', 'Step into the future with a dazzling trip to Singapore – the Lion City! This 4-night, 5-day package offers a perfect mix of modern marvels, cultural wonders, and fun-filled attractions for all kinds of travelers. Packages include: Return air ticket, Overnight stay at hotel, Daily breakfast, Airport transport. What is not included: Lunch and dinner, Singapore visa fee, Personal expense.', 'Singapore', 'destination_67f42b4a9635a.jpg', 99800.00, 0, '2025-04-07 19:45:14'),
(21, 'Thailand', 'Thailand Tour Package (4 Days, 3 Nights). Get ready for a fun-filled tropical escape to Thailand! This 4-day, 3-night tour package offers the perfect blend of beach vibes, cultural exploration, and exciting city life in Bangkok and Pattaya. Packages include: Dhaka-Bangkok-Dhaka return air ticket, 3 nights accommodation in a standard quality hotel on a share basis for 3/4 people, Airport pick and drop, Own car for sightseeing, Breakfast daily, All side sights, All guide fees. What is not included:  Thailand e-visa, Lunch and dinner, Any kind of ride/entry fee, Personal expenses, Adventure activity expenses, Any other expenses.', 'Thailand', 'destination_67f42d0c6da8b.jpg', 89900.00, 0, '2025-04-07 19:52:44');

-- --------------------------------------------------------

--
-- Table structure for table `destination_images`
--

CREATE TABLE `destination_images` (
  `id` int(11) NOT NULL,
  `destination_id` int(11) NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `packages`
--

CREATE TABLE `packages` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `duration` varchar(50) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `featured` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `packages`
--

INSERT INTO `packages` (`id`, `name`, `description`, `price`, `duration`, `image`, `featured`, `created_at`) VALUES
(21, 'Coxs Bazar', 'Enjoy a 4-day, 3-night unforgettable trip to Cox’s Bazar with a budget-friendly package starting at just 5,000 BDT per person. Package Includes: 3 Nights hotel stay, Daily breakfast, transportation for local sightseeing, Airport/Bus stand pick-up &amp; drop-off. Exclusions: Dhaka-Cox’s Bazar-Dhaka Transport (Bus/Train), Personal Expenses, Additional Activities. Itinerary: Day 1: Reach Cox’s Bazar by bus/train (self-arranged), Check-in at hotel, Lunch &amp; free time at Kolatoli Beach, Sunset view &amp; evening walk, Dinner &amp; overnight stay. Day 2: Breakfast, Visit Himchari Waterfall &amp; National Park, Explore Inani Beach (white sand &amp; coral stones), Return to hotel, dinner &amp; relax. Day 3: Breakfast, Visit Cox’s Bazar Sea Beach (longest beach walk), Explore Market , Relax at Sugandha Beach, Dinner &amp; overnight stay. Day 4: Breakfast, Check-out &amp; free time for last-minute beach visits, Return to Dhaka (self-arranged transport).', 5000.00, '3 Nights - 4 Days', 'package_67f422535ed84.jpg', 1, '2025-03-28 17:23:44'),
(23, 'Kashmir', 'Day 1: Dhaka to Srinagar possible flight at 4.05 AM, 9.00 AM . Pick up from Srinagar Airport, Hotel Check-in at 12 noon. In the evening, visit Shikara Dal Lake and stay overnight at the hotel. Day 2: After breakfast, visit Sonmarg, Glacier Point and stay overnight at the hotel. Day 3: Start your journey from Srinagar to Pahalgam in the afternoon, check-in at the hotel there. Day 4: After visiting Pahalgam, Local City, Betaab Valley, Aro Valley, stay at the hotel for the night. Day 5: After reaching Srinagar from Pahalgam, stay at the hotel for the night after visiting Gulmarg Snow Point etc. Day 6: After visiting Srinagar Local City, Shalimar Bagh, Chashme Shahi etc., stay at the hotel for the night. Day 7: Srinagar to Dhaka possible flight in the morning: 9.00 minutes. Package includes: Three-star hotel (6 nights), Meals: Breakfast, Dinner.Personal, Transport Service (AC), Sightseeing, Guide Service. Package Not Included: Any personal expenses,Lunch,No medicine,Any accident insurance,Visa processing.', 70000.00, '6 Nights 7 Days.', 'package_67f42574a998b.jpg', 1, '2025-04-07 19:18:03'),
(24, 'GOLDEN TRIANGLE (DELHI-AGRA- JAIPUR)', 'Day 1: Arrive Jaipur by flight from Dhaka and pick up from Jaipur airport, check-in at hotel at 12 noon. In the evening, visit Asian Biggest Cinema Hall (Raj Mandir Cenama Hall) and stay overnight at the hotel. (Possible flight from Dhaka to Jaipur is 4.45 am, 5.45 am, 2.30 pm, 9.30 pm). Day 2: After breakfast, Jaipur city tour and finally stay overnight at the hotel.Day 3: After visiting Amer Fort, City Palace, Hawa Mahal etc., overnight stay at the hotel. Day 4: Depart from Jaipur for Agra and check-in at the hotel upon arrival. After lunch, visit Taj Mahal and stay at the hotel for the night. Day 5: After breakfast, visit Fatehpur Sikri, Agra Fort and Sikandra etc. and stay at the hotel for the night. Day 6: Depart from Agra for Delhi and check-in at the hotel upon arrival. After visiting Red Fort in the evening, stay at the hotel for the night. Day 7: After visiting Delhi Local City, Qutub Minar, Lotus Temple, etc., overnight stay at the hotel. Day 8: After checking out of the hotel in the morning, return by flight from Delhi Airport to Dhaka. Package includes: ✅ Flight Ticket ✅ Three star hotel (7 nights). ✅ Meals: Breakfast, Lunch, Dinner. ✅ Personal Transport Service (AC). ✅ Sightseeing.✅ Guide Service. Package does not include: ✅ Any personal expenses. ✅ Any medicine. ✅ Any accident insurance.✅ Visa processing. ✅ All kinds of tips.✅ Services not included in the package. ✅ Unexpected expenses such as strikes, blockades or natural disasters, etc.', 80000.00, '7 Nights, 8 Days', 'package_67f42e9706ec2.jpg', 1, '2025-04-07 19:58:14'),
(25, 'Ladakh', 'Dhaka-Ladakh-Dhaka | 7 nights 7 days. Booking Money: 50% per person (non-refundable). Tour Details: Day 1: Arrive Leh in the evening. Overnight stay: Leh city, Meal: Dinner (non-veg). Day 2: Leh local site seeing. And the day to get permission. Overnight: Leh city. Visit: Magnetic Hill, Shanti Stupa, Leh Palace. Meal: Breakfast + Lunch + Dinner (Non Veg). Day 3: Leh to Khardungla Pass via Hunder – Nubra Valley. Overnight: Hunder – Nubra Valley. Tour: Sand Dunes – Cold Desert – Camel Ride in Hunder. Meal: Breakfast + Lunch + Dinner (Veg). Day 4: Hunder to Turtuk.. Overnight: Turtuk Leh Ladakh Tour Package. Visit: Turtuk, Thang Village, Taksi Village. Meal: Breakfast + Lunch + Dinner (Veg). Day 5: Turtuk to Pangong via Agam Shayak. Overnight: Camp/Cottage on the banks of Pangong Lake. Travel to: Diskit Monastery. Leh Ladakh Tour Package. Meals: Breakfast+ Lunch+Dinner (Veg).Day 6: Return from Pangong to Leh. Overnight: Leh. Travel to: Tangla Pass, Sindhu Ghat, Ranchordas School. Meals: Breakfast+ Lunch+Dinner (Non Veg). Day 7: Leh - Dhaka. Meals: Breakfast', 80000.00, '7 Nights, 8 Days', 'package_67f4300fbefaf.jpg', 1, '2025-04-07 20:05:24'),
(26, 'Kolkata', 'Day 1: We all must be present at the Arambagh/Kalyanpur bus counter by 11:30 PM. Our bus will leave for the Benapole border at approximately noon. After traveling by bus all night, we will reach Benapole at approximately 07/08 AM. The immigration counter will open at 09:00 AM. After completing the immigration procedures of both countries, we will start our journey to Kolkata between approximately 11:30 AM-12:30 PM. You will be received by our local guide at Marquis Street. The rest of the day is free to rest or explore the surroundings and spend the night at the hotel. Day 2: Kolkata City Tour: After breakfast at the hotel in the morning, we will visit the sights of Kolkata city. The sights include Victoria Memorial, Indian Museum, Howrah Bridge, Science City, St. Pauls Cathedral, and Eden Garden. In the evening, you will visit the famous market area and spend the night at the hotel. Day 3: Departure from Kolkata to Dhaka. After breakfast at the hotel in the morning (approximately 5-6 am), our local guide will drop you off in a Marquis Streetcar. Inclusions: ֍ Dhaka-Kolkata-Dhaka AC bus 2 nights AC hotel room, Provision of reserve jeep to visit various spots, 5-6 people will sit on a share basis, 2 nights accommodation in a standard hotel, Accommodation facilities for 3-4 people. Not included: ֍ Indian visa fee Government government-prescribed travel tax, and port charges All types of entry fees, Meals + lunch during highway breaks, Immigration and customs clearance cost, Any personal and medical expenses.', 15500.00, '2 Nights 3 Days', 'package_67f431c4233d4.jpg', 1, '2025-04-07 20:12:39');

-- --------------------------------------------------------

--
-- Table structure for table `package_destinations`
--

CREATE TABLE `package_destinations` (
  `id` int(11) NOT NULL,
  `package_id` int(11) NOT NULL,
  `destination_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `package_images`
--

CREATE TABLE `package_images` (
  `id` int(11) NOT NULL,
  `package_id` int(11) NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `package_images`
--

INSERT INTO `package_images` (`id`, `package_id`, `image_path`, `created_at`) VALUES
(7, 21, 'package_img_67f4225361367.jpg', '2025-04-07 19:06:59'),
(8, 21, 'package_img_67f422536237e.jpg', '2025-04-07 19:06:59'),
(9, 21, 'package_img_67f42253649e7.jpg', '2025-04-07 19:06:59');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `transaction_id` varchar(100) NOT NULL,
  `sender_number` varchar(20) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `status` enum('pending','verified','rejected') NOT NULL DEFAULT 'pending',
  `payment_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `booking_id`, `payment_method`, `transaction_id`, `sender_number`, `amount`, `status`, `payment_date`) VALUES
(9, 19, 'bkash', 'Tf123456a', '01966885577', 182400.00, 'pending', '2025-04-07 20:23:42'),
(10, 20, 'nagad', 'R778895G', '01534961422', 15500.00, 'pending', '2025-04-07 20:59:06');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `package_id` int(11) DEFAULT NULL,
  `destination_id` int(11) DEFAULT NULL,
  `rating` int(11) NOT NULL CHECK (`rating` between 1 and 5),
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `user_id`, `package_id`, `destination_id`, `rating`, `comment`, `created_at`) VALUES
(3, 12, NULL, 19, 5, 'I recently booked the Malaysia Tour Package (5 Nights, 6 Days) and it was an absolutely amazing experience! From start to finish, everything was perfectly organized.', '2025-04-07 20:28:50'),
(4, 11, 26, NULL, 5, 'An Unforgettable Experience with Trexo – Highly Recommended. I recently booked the Kolkata Tour Package with Trexo Travel Company, and it exceeded all my expectations! From start to finish, everything was perfectly organized, making my trip smooth, enjoyable, and truly memorable.', '2025-04-07 21:01:20'),
(5, 10, 24, NULL, 5, 'A Magical Journey Through India’s Golden Triangle – Flawless Execution by Trexo. I recently embarked on the Golden Triangle Tour (Delhi-Agra-Jaipur) with Trexo Travels, and it was nothing short of spectacular! From the grandeur of the Taj Mahal to the vibrant bazaars of Jaipur, every moment was meticulously planned and unforgettable.', '2025-04-07 21:05:35');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `user_type` enum('admin','customer') DEFAULT 'customer',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `otp` varchar(6) DEFAULT NULL,
  `otp_expiry` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `email`, `full_name`, `phone`, `address`, `user_type`, `created_at`, `otp`, `otp_expiry`) VALUES
(1, 'admin', '$2y$10$sST5PGvahK7ncAZlDjSMw.tGG50VlbHEk/PfdnHVFjmNko49OG716', 'trexoinfo@gmail.com', 'Admin', '01939424320', 'Rainkhola, Mirpur 1, Dhaka, Bangladesh', 'admin', '2025-03-13 18:33:18', NULL, NULL),
(7, 'arnab9961', '$2y$10$OsRhGPCJ.8BAbYiRnH6dou828aVDRt6YpLP.36.dHvkoiGkiAKy6u', 'dmrafiun@gmail.com', 'D.M. Rafiun Bin Bin Masud', '+8801670373934', 'notunbagh,khilgaon', 'customer', '2025-03-13 18:51:52', '', '2025-05-27 20:51:22'),
(10, 'Showrab', '$2y$10$ZBUFwSa95R2bZ8Z53T0oxO3WmBk.bbj0Z2xiO2dUCctmtUdQVgzS6', 'showrab11@gmail.com', 'Showrab Bijoy', '01534961422', 'Pallabi,Mirpur,Dhaka', 'customer', '2025-04-07 18:51:08', NULL, NULL),
(11, 'Tanbir', '$2y$10$ds5DjSQL8gturdR9Nwwn6.PVjG2GgjWvSAh3yT5CCKZyCt33.9REa', 'Tanbir25@gmail.com', 'Tanbir Uthsho', '01532383678', 'Pallabi,Mirpur,Dhaka', 'customer', '2025-04-07 18:52:41', NULL, NULL),
(12, 'Rabeya', '$2y$10$Ry8aB6htAhPwbeGK3iFlLO6efrz5T3ZdIPF8rF4hPfiui782IZqw.', 'rabeya88@gmail.com', 'Rabeya Akter', '01925223366', 'Islampur, Dhaka', 'customer', '2025-04-07 18:54:49', NULL, NULL),
(14, 'Mohammad Arif', '$2y$10$tOtIb6.Gmppbz6EP3FtgO.4Y8yUf1borLvrvMrmR3ZyDxC4.NxX5O', 'mdarifalamin4@gmail.com', 'Mohammad Arif', '01939424320', 'dhaka', 'customer', '2025-05-27 18:23:40', NULL, NULL),
(16, 'Zafir Khan', '$2y$10$nfer30A6wmzNZQ4FF42AwumVOa/D5MXFLfLXibCVWk69ZgJ0V4FgS', 'zafirfiroz44@gmail.com', 'Zafir Firoz', '01939424320', 'Mirpur', 'customer', '2025-05-29 06:27:14', NULL, NULL),
(17, 'Bappy', '$2y$10$DLKyezd0VnUJXZgoE.UnnOKtbHBnUSI900WagJ87V7D.7MB1Ya5.O', 'bappybd2114@gmail.com', 'Bappy', '01533373707', 'Dhaka', 'customer', '2025-05-29 06:29:56', NULL, NULL),
(18, 'faiyaz', '$2y$10$NuDiaoygg3bxnpT338BIaeLqJOSAjxTedVrHGHuBj7pDKRXhEfVHm', 'faiyazahnaf19@gmail.com', 'Faiyaz', '01674013604', 'Narayanganj', 'customer', '2025-05-29 06:34:01', NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `package_id` (`package_id`),
  ADD KEY `destination_id` (`destination_id`);

--
-- Indexes for table `destinations`
--
ALTER TABLE `destinations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `destination_images`
--
ALTER TABLE `destination_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `destination_id` (`destination_id`);

--
-- Indexes for table `packages`
--
ALTER TABLE `packages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `package_destinations`
--
ALTER TABLE `package_destinations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `package_id` (`package_id`),
  ADD KEY `destination_id` (`destination_id`);

--
-- Indexes for table `package_images`
--
ALTER TABLE `package_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `package_id` (`package_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `booking_id` (`booking_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `package_id` (`package_id`),
  ADD KEY `destination_id` (`destination_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `destinations`
--
ALTER TABLE `destinations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `destination_images`
--
ALTER TABLE `destination_images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `packages`
--
ALTER TABLE `packages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `package_destinations`
--
ALTER TABLE `package_destinations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `package_images`
--
ALTER TABLE `package_images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `bookings_ibfk_3` FOREIGN KEY (`destination_id`) REFERENCES `destinations` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `destination_images`
--
ALTER TABLE `destination_images`
  ADD CONSTRAINT `destination_images_ibfk_1` FOREIGN KEY (`destination_id`) REFERENCES `destinations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `package_destinations`
--
ALTER TABLE `package_destinations`
  ADD CONSTRAINT `package_destinations_ibfk_1` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `package_destinations_ibfk_2` FOREIGN KEY (`destination_id`) REFERENCES `destinations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `package_images`
--
ALTER TABLE `package_images`
  ADD CONSTRAINT `package_images_ibfk_1` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `reviews_ibfk_3` FOREIGN KEY (`destination_id`) REFERENCES `destinations` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

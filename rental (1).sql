-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 08, 2026 at 08:29 PM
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
-- Database: `rental`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_panel`
--

CREATE TABLE `admin_panel` (
  `admin_id` int(11) NOT NULL,
  `admin_name` varchar(20) NOT NULL,
  `admin_pass` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_panel`
--

INSERT INTO `admin_panel` (`admin_id`, `admin_name`, `admin_pass`) VALUES
(1, 'admin', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `booking`
--

CREATE TABLE `booking` (
  `book_id` int(11) NOT NULL,
  `book_villa` int(11) NOT NULL,
  `book_vname` varchar(25) NOT NULL,
  `book_in` date NOT NULL,
  `book_out` date NOT NULL,
  `book_guests` int(11) NOT NULL,
  `book_name` varchar(35) NOT NULL,
  `book_phone` varchar(20) NOT NULL,
  `book_email` varchar(50) NOT NULL,
  `book_loginemail` varchar(50) NOT NULL,
  `book_amt` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contact`
--

CREATE TABLE `contact` (
  `cp_id` int(11) NOT NULL,
  `cp_phone` varchar(20) NOT NULL,
  `cp_mobile` varchar(20) NOT NULL,
  `cp_email` varchar(50) NOT NULL,
  `cp_website` varchar(50) NOT NULL,
  `cp_address` text NOT NULL,
  `cp_map` text NOT NULL,
  `cp_face` varchar(30) NOT NULL,
  `cp_insta` varchar(30) NOT NULL,
  `cp_link` varchar(30) NOT NULL,
  `cp_twit` varchar(30) NOT NULL,
  `cp_status` tinyint(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact`
--

INSERT INTO `contact` (`cp_id`, `cp_phone`, `cp_mobile`, `cp_email`, `cp_website`, `cp_address`, `cp_map`, `cp_face`, `cp_insta`, `cp_link`, `cp_twit`, `cp_status`) VALUES
(1, '0141-2468585', '+91-9269655447', 'theescapebay.travel@gmail.com', 'www.escapeBaytravel.com', 'Ground Floor, Laxmi Tower, C-Scheme , Jaipur(Raj.)', 'demo', 'escapebay', 'escapesbay_travel', 'escapebay_ld', 'escapebay_tw', 0);

-- --------------------------------------------------------

--
-- Table structure for table `enquiry`
--

CREATE TABLE `enquiry` (
  `e_id` int(11) NOT NULL,
  `e_name` varchar(30) NOT NULL,
  `e_phone` varchar(15) NOT NULL,
  `e_email` varchar(50) NOT NULL,
  `e_message` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faq`
--

CREATE TABLE `faq` (
  `faq_id` int(11) NOT NULL,
  `faq_question` text NOT NULL,
  `faq_answer` text NOT NULL,
  `faq_status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `faq`
--

INSERT INTO `faq` (`faq_id`, `faq_question`, `faq_answer`, `faq_status`) VALUES
(1, 'What amenities are included in the villa?', 'Our villas include a private pool, high-speed Wi-Fi, daily housekeeping, premium toiletries, and fully equipped kitchens.', 1),
(2, 'Is there an option for early check-in?', 'Yes, early check-in is available based on availability. Please contact us 24 hours prior to your arrival to request it.', 1),
(3, 'Are pets allowed in the property?', 'Select villas are pet friendly. Let us know in advance if you are traveling with a pet so we can find a suitable property for you.', 1),
(5, 'How do I modify or cancel my booking?', 'You can manage your booking through your account or contact our support team. Free cancellation is available up to 7 days before check-in.', 1);

-- --------------------------------------------------------

--
-- Table structure for table `gallery`
--

CREATE TABLE `gallery` (
  `gallery_id` int(11) NOT NULL,
  `gallery_title` varchar(15) NOT NULL,
  `gallery_image` text NOT NULL,
  `gallery_status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reg`
--

CREATE TABLE `reg` (
  `reg _id` int(11) NOT NULL,
  `reg_user` varchar(50) NOT NULL,
  `reg_pass` varchar(50) NOT NULL,
  `reg_fname` varchar(15) NOT NULL,
  `reg_lname` varchar(10) NOT NULL,
  `reg_address` text NOT NULL,
  `reg_birth` date NOT NULL,
  `reg_gender` varchar(10) NOT NULL,
  `reg_mstatus` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reg`
--

INSERT INTO `reg` (`reg _id`, `reg_user`, `reg_pass`, `reg_fname`, `reg_lname`, `reg_address`, `reg_birth`, `reg_gender`, `reg_mstatus`) VALUES
(1, 'demo@gmail.com', 'demo123', 'fdemo', 'ldemo', 'jodhpur , Rajasthan', '0000-00-00', 'Male', 'Single'),
(3, 'ma@gmail.com', 'm123', 'mayank', 'jh', '', '0000-00-00', '', ''),
(4, 'rahul@gmail.com', 'r123', 'rahul', 'g', '', '0000-00-00', '', ''),
(5, 'new@gmail.com', 'new123', 'new', 'new', '', '0000-00-00', '', ''),
(8, 'sdjahgfjgdjsfj@gmail', 'jkhgjfgdsjgfhg', 'madusudan', 'varma', '', '0000-00-00', '', ''),
(9, 'yashraj@112', '11223344', 'yash', 'raj', '', '0000-00-00', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `review`
--

CREATE TABLE `review` (
  `review_id` int(11) NOT NULL,
  `review_name` varchar(20) NOT NULL,
  `review_villaname` varchar(25) NOT NULL,
  `review_date` date NOT NULL,
  `review_star` int(11) NOT NULL,
  `review_message` text NOT NULL,
  `review_email` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `review`
--

INSERT INTO `review` (`review_id`, `review_name`, `review_villaname`, `review_date`, `review_star`, `review_message`, `review_email`) VALUES
(1, 'Karan Batra', 'IGloo Homes', '2025-06-06', 5, 'Absolutely stunning experience! The villa was luxurious, spotless, and had a breathtaking view. The staff were courteous', ''),
(2, 'Priya Mehta', 'Glambirds Stay', '2025-07-08', 5, 'The location was amazing and peaceful. Villa was clean and well-furnished. Just wish the Wi-Fi was faster.', ''),
(3, 'Keshav Gangwani', 'Valley Views', '2025-05-23', 3, 'Decent stay. Rooms were spacious but some maintenance was needed. Good for a short trip.', ''),
(4, 'Ayesha Sheikh', 'Valley Views', '2025-06-01', 4, 'Really enjoyed the stay! Beautiful ambiance and helpful staff. Just a few mosquitoes in the evening — maybe consider mor', ''),
(5, 'Rahul Jain', 'Glambirds Stay', '2025-04-08', 3, 'Expected more. The photos online were better than the actual villa. Hot water didn’t work properly.', ''),
(6, 'Sandeep Singh', 'IGloo Homes', '2025-04-23', 5, 'It felt like a dream vacation. Loved the private pool and the interior design. Everything was perfect, from booking to check-out.', ''),
(7, 'Mayank', 'Glambirds Stay', '2025-07-10', 5, 'the villa was nice', '');

-- --------------------------------------------------------

--
-- Table structure for table `villa`
--

CREATE TABLE `villa` (
  `villa_id` int(11) NOT NULL,
  `villa_name` varchar(25) NOT NULL,
  `villa_price` bigint(20) NOT NULL,
  `villa_discount` bigint(20) NOT NULL,
  `villa_imagem` text NOT NULL,
  `villa_image1` text NOT NULL,
  `villa_image2` text NOT NULL,
  `villa_image3` text NOT NULL,
  `villa_status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `villa`
--

INSERT INTO `villa` (`villa_id`, `villa_name`, `villa_price`, `villa_discount`, `villa_imagem`, `villa_image1`, `villa_image2`, `villa_image3`, `villa_status`) VALUES
(1, 'Glambirds Stay', 6000, 1100, 'v1.jpg', 'v111.jpg', 'v112.jpg', 'v113.jpg', 1),
(2, 'Valley Views', 9600, 500, 'v2.jpg', 'v21.jpg', 'v22.jpg', 'v23.jpg', 1),
(3, 'IGloo Homes', 11000, 1100, 'v3.jpg', 'v31.jpg', 'v32.jpg', 'v33.jpg', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_panel`
--
ALTER TABLE `admin_panel`
  ADD PRIMARY KEY (`admin_id`);

--
-- Indexes for table `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`book_id`);

--
-- Indexes for table `contact`
--
ALTER TABLE `contact`
  ADD PRIMARY KEY (`cp_id`);

--
-- Indexes for table `enquiry`
--
ALTER TABLE `enquiry`
  ADD PRIMARY KEY (`e_id`);

--
-- Indexes for table `faq`
--
ALTER TABLE `faq`
  ADD PRIMARY KEY (`faq_id`);

--
-- Indexes for table `gallery`
--
ALTER TABLE `gallery`
  ADD PRIMARY KEY (`gallery_id`);

--
-- Indexes for table `reg`
--
ALTER TABLE `reg`
  ADD PRIMARY KEY (`reg _id`);

--
-- Indexes for table `review`
--
ALTER TABLE `review`
  ADD PRIMARY KEY (`review_id`);

--
-- Indexes for table `villa`
--
ALTER TABLE `villa`
  ADD PRIMARY KEY (`villa_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_panel`
--
ALTER TABLE `admin_panel`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `booking`
--
ALTER TABLE `booking`
  MODIFY `book_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `contact`
--
ALTER TABLE `contact`
  MODIFY `cp_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `enquiry`
--
ALTER TABLE `enquiry`
  MODIFY `e_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `faq`
--
ALTER TABLE `faq`
  MODIFY `faq_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `gallery`
--
ALTER TABLE `gallery`
  MODIFY `gallery_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `reg`
--
ALTER TABLE `reg`
  MODIFY `reg _id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `review`
--
ALTER TABLE `review`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `villa`
--
ALTER TABLE `villa`
  MODIFY `villa_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

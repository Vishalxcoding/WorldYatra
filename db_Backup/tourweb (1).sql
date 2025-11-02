-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 07, 2025 at 11:46 AM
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
-- Database: `tourweb`
--

-- --------------------------------------------------------

--
-- Table structure for table `registration`
--

CREATE TABLE `registration` (
  `name` varchar(50) NOT NULL,
  `emailid` varchar(80) NOT NULL,
  `gender` varchar(20) NOT NULL,
  `mobno` varchar(50) NOT NULL,
  `address` varchar(100) NOT NULL,
  `state` varchar(50) NOT NULL,
  `pin` int(20) NOT NULL,
  `frequency` varchar(50) NOT NULL,
  `location` varchar(50) NOT NULL,
  `picfilename` varchar(50) NOT NULL,
  `registeredon` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `registration`
--

INSERT INTO `registration` (`name`, `emailid`, `gender`, `mobno`, `address`, `state`, `pin`, `frequency`, `location`, `picfilename`, `registeredon`) VALUES
('Aanchal', 'aanchaldubey7@gmail.com', 'Female', '8765432109', 'farrukhabad ', 'Uttar Pradesh', 209745, 'Bihar', 'Andhra Pradesh', 'fXk26P_@PhotoFixerBot_06-36-41_UTC.jpg', '2025-07-28 15:31:42'),
('Avi Dubey', 'aanchaldubey961@gmail.com', 'Female', '8317073954', 'Farrukhabad', 'Himachal Pradesh', 209745, 'More than 10', 'Valley', 'ydcWf8_dubai22.jpg', '2025-08-07 06:44:27'),
('Ankit', 'aka@gmail.com', 'Male', '8787878787', 'Delhi West', 'Gujarat', 90909, '1 to 2 Tour', 'Waterfalls', 'iUltEJ_@PhotoFixerBot_15-08-28_UTC.jpg', '2025-07-31 06:19:31'),
('Akash', 'akashuser@gmail.com', 'Male', '9898989843', 'Naglanan Farrukhabad', 'Uttar Pradesh', 209745, '2 to 3 Tour', 'Waterfalls', 'ES9uuS_reset.jpg', '2025-08-05 19:16:47'),
('vishal', 'asdfhg@gmail.com', 'Male', '917546918364', 'yudtiuagd g', 'Assam', 938276, '2 to 3 Tour', 'Waterfalls', 'XKdmgc_@PhotoFixerBot_06-36-41_UTC.jpg', '2025-07-30 03:46:42'),
('vishal', 'Avixtrading@gmail.com', 'Male', '9898989890', 'Lalour', 'Uttar Pradesh', 209745, '4 to 5 Tour', 'Historical Places', 'qaymdG_ragini-babu.jpg', '2025-08-05 19:24:50'),
('Deepak', 'Deepak@gmail.com', 'Male', '9982765437', 'Faridabad Haryana', 'Haryana', 209765, '2 to 3 Tour', 'Historical Places', 'C8N6ue_deepak.jpg', '2025-07-31 06:03:18'),
('FF Master', 'ff@gmail.com', 'Male', '9456789098', 'Delhi West', 'Gujarat', 90909, '1 to 2 Tour', 'Waterfalls', 'BLx2yw_deepak.jpg', '2025-07-31 07:38:39'),
('vishal', 'njdg@gmail.com', 'Male', '9873631323', 'fatehgarh farrukhabad', 'Jharkhand', 209786, 'Assam', 'Bihar', 'q4plui_@PhotoFixerBot_06-36-41_UTC.jpg', '2025-07-28 15:23:45'),
('Vishal', 'programmersatyam@gmail.com', 'Male', '7865522211', 'Farrukhabad', 'Himachal Pradesh', 209745, '1 to 2 Tour', 'Valley', 'OJMrAX_devl.jpg', '2025-08-07 09:29:14'),
('Rkumar', 'rt13115@gmail.com', 'Male', '8765498987', 'Naglanan Farrukhabad', 'Uttar Pradesh', 209745, '2 to 3 Tour', 'Waterfalls', 'G6e9vN_ragini-babu.jpg', '2025-08-05 19:19:03'),
('Vishal', 'testfeed@gmail.com', 'Male', '9738469387', 'Naglanan Farrukhabad', 'Uttar Pradesh', 209745, 'More than 10', 'Waterfalls', 'dEAw4G_@PhotoFixerBot_15-08-28_UTC.jpg', '2025-08-02 12:23:29'),
('BotSala', 'testmail@gmail.com', 'Male', '1234567890', 'Naglanan Farrukhabad', 'Uttar Pradesh', 209745, '1 Tour', 'Waterfalls', 'AVwFzp_@PhotoFixerBot_06-36-41_UTC.jpg', '2025-07-31 07:24:05'),
('vishalx', 'vishaliitm0@gmail.com', 'Male', '97384693', 'Naglanan Farrukhabad', 'Uttar Pradesh', 209745, '2 to 3 Tour', 'Historical Places', 'h6iXvB_vishal_vijya_sales.jpg', '2025-07-30 07:50:30');

-- --------------------------------------------------------

--
-- Table structure for table `rtbl_complain`
--

CREATE TABLE `rtbl_complain` (
  `c_id` int(11) NOT NULL,
  `userid` varchar(100) NOT NULL,
  `subject` varchar(100) NOT NULL,
  `comp_msg` varchar(300) NOT NULL,
  `c_dt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rtbl_complain`
--

INSERT INTO `rtbl_complain` (`c_id`, `userid`, `subject`, `comp_msg`, `c_dt`) VALUES
(1, 'testfeed@gmail.com', 'wedding destination', 'hii my name is vishal', '2025-08-02 17:32:26'),
(2, 'testfeed@gmail.com', 'wedding destination', 'hii my name is vishal', '2025-08-02 17:32:26'),
(3, 'aanchaldubey961@gmail.com', ' Kedarnath ', 'yfgbeuryhfirjfe', '2025-08-07 06:48:17'),
(4, 'aanchaldubey961@gmail.com', ' Kedarnath ', 'yfgbeuryhfirjfe', '2025-08-07 06:48:17'),
(5, 'aanchaldubey961@gmail.com', ' Kedarnath ', 'yfgbeuryhfirjfe', '2025-08-07 06:48:17'),
(6, 'aanchaldubey961@gmail.com', ' Kedarnath ', 'yfgbeuryhfirjfe', '2025-08-07 06:48:17'),
(7, 'aanchaldubey961@gmail.com', ' Kedarnath ', 'yfgbeuryhfirjfe', '2025-08-07 06:48:18'),
(8, 'aanchaldubey961@gmail.com', ' Kedarnath ', 'yfgbeuryhfirjfe', '2025-08-07 06:48:18'),
(9, 'aanchaldubey961@gmail.com', ' Kedarnath ', 'yfgbeuryhfirjfe', '2025-08-07 06:48:18'),
(10, 'aanchaldubey961@gmail.com', ' Kedarnath ', 'yfgbeuryhfirjfe', '2025-08-07 06:48:18');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_addpkg`
--

CREATE TABLE `tbl_addpkg` (
  `Sno_` int(11) NOT NULL,
  `pkg_id` varchar(20) DEFAULT NULL,
  `destination` varchar(100) DEFAULT NULL,
  `pkg_price` varchar(20) DEFAULT NULL,
  `duration` varchar(30) DEFAULT NULL,
  `pkg_desc` varchar(1000) DEFAULT NULL,
  `pkg_photo` varchar(100) DEFAULT NULL,
  `add_on` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_addpkg`
--

INSERT INTO `tbl_addpkg` (`Sno_`, `pkg_id`, `destination`, `pkg_price`, `duration`, `pkg_desc`, `pkg_photo`, `add_on`) VALUES
(4, 'Family Trip', 'Manali', '3599', '5D & 4N', 'hii there is my first package to add in worldyatra.com hii there is my first package to add in worldyatra.com hii there is my first package to add in worldyatra.com hii there is my first package to add in worldyatra.com', 'holistic.avif', '2025-08-06 12:18:55'),
(5, 'HOLY101', 'Kedarnath', '4999', '4D & 3N', 'Embark on a spiritual journey to Kedarnath, one of the most sacred Jyotirlingas nestled in the lap of the Himalayas. This package offers a perfect blend of divine experience and natural beauty.\n', 'kedarnath.jpeg', '2025-08-06 10:22:44'),
(6, 'HOLY102', 'Chitrakoot', '2999', '5D & 4N', 'Divine journey to Chitrakoot, the land of Lord Ramas exile. Surrounded by lush forests, sacred rivers, and ancient temples, this holy town offers a perfect blend of spirituality and natural beauty.', 'main.jpeg', '2025-08-06 10:23:18'),
(8, 'HOLY201', 'Mathura', '2999', '4D & 3N', 'Explore Mathura, the sacred birthplace of Lord Krishna. Dive into its spiritual charm with ancient temples, vibrant ghats, and rich cultural heritage that offer a peaceful yet captivating travel experience.\r\n', 'download.jpeg', '2025-08-06 10:38:26'),
(9, 'HONY101', 'Maldives', '9999', '5D & 4N', 'Experience the stunning beauty of the Maldives with our exclusive package. Enjoy crystal-clear waters, luxury resorts, white sandy beaches, and unforgettable sunsetsâperfect for honeymoons, romantic getaways, or peaceful retreats.\r\n', 'sld2.jpg', '2025-08-06 12:21:27'),
(10, 'HONY101', 'Dubai', '39999', '6D|5N', 'Discover the magic of Dubai with our special honeymoon package. Enjoy luxury, desert safaris, romantic dinners, and iconic landmarksâcreating unforgettable memories in the city where modern glamour meets Arabian charm.\r\n', 'dubai22.jpg', '2025-08-06 12:37:26');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_blog`
--

CREATE TABLE `tbl_blog` (
  `blogid` int(11) NOT NULL,
  `userid` varchar(100) DEFAULT NULL,
  `location` varchar(100) NOT NULL,
  `travel_date` varchar(30) NOT NULL,
  `title` varchar(300) NOT NULL,
  `content` varchar(1000) NOT NULL,
  `photo_file` varchar(100) NOT NULL,
  `wrtten_on` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_blog`
--

INSERT INTO `tbl_blog` (`blogid`, `userid`, `location`, `travel_date`, `title`, `content`, `photo_file`, `wrtten_on`) VALUES
(2, 'Deepak@gmail.com', 'Kedarnath', '2025-08-02', 'Journey to Kedarnath', 'I had never thought that I would embark on this journey so young in life. The truth is, I am still finding faith and I am not even sure what to feel when I go to most religious places in India. But I will be there someday. I planned the trip to Kedarnath Dham for my parents and extended family and I took the opportunity to accompany them. So I learned a lot.', 'holistic.avif', '2025-08-04 17:22:23'),
(5, 'testfeed@gmail.com', 'Delhi ', '2025-08-03', 'Visit to Delhi', 'awefyjfwej ghwe djfydge wyd awefyjfwej ghwe djfydge wydawefyjfwej ghwe djfydge wydvawefyjfwej ghwe djfydge wyd awefyjfwej ghwe djfydge wyd awefyjfwej ghwe djfydge wydawefyjfwej ghwe djfydge wydvv awefyjfwej ghwe djfydge wyd awefyjfwej ghwe djfydge wydvawefyjfwej ghwe djfydge wydawefyjfwej ghwe djfydge wydawefyjfwej ghwe djfydge wydawefyjfwej ghwe djfydge wyd', 'honeymoon.avif', '2025-08-04 16:28:21'),
(7, 'testmail@gmail.com', 'Uttrakhand', '2025-08-05', 'Chardham Yatra', 'Embarking on the Char Dham Yatra was a deeply spiritual and unforgettable journey. Visiting Yamunotri, Gangotri, Kedarnath, and Badrinath filled me with peace and devotion. The scenic beauty of the Himalayas, the sound of sacred rivers, and the chants of pilgrims created a divine atmosphere. Trekking to Kedarnath was challenging yet soul-stirring. Each temple had its unique charm and energy that touched my heart. This yatra not only strengthened my faith but also gave me inner strength and clarity. It was truly a life-changing pilgrimage that I would recommend to every seeker of peace and spirituality.', 'kedarnath.jpeg', '2025-08-06 06:40:10');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_enq`
--

CREATE TABLE `tbl_enq` (
  `enq_Id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `emailid` varchar(100) NOT NULL,
  `mobno` varchar(50) NOT NULL,
  `query_msg` varchar(1000) NOT NULL,
  `enq_dt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_enq`
--

INSERT INTO `tbl_enq` (`enq_Id`, `name`, `emailid`, `mobno`, `query_msg`, `enq_dt`) VALUES
(1, 'vishal', 'avixbuisness@gmail.com', '9876543211', 'vishal bhaii', '2025-08-01 15:16:47'),
(6, 'Ankit', 'testmail@gmail.com', '2345768934', 'hello , i regarding to this conse', '2025-08-01 15:16:47'),
(7, 'sharad', 'youi@gmail.com', '9898989898', 'i am a good student', '2025-08-01 15:16:47'),
(8, 'FF Master', 'ff@gmail.com', '09456789098', 'hello this is my first enquiry', '2025-08-01 15:16:47'),
(9, 'FF Master', 'ff@gmail.com', '09456789098', 'hello this is my first enquiry', '2025-08-01 15:16:47'),
(10, 'BotSala', 'testmail@gmail.com', '01234567890', 'hii bro', '2025-08-01 15:16:47'),
(11, 'akshay', 'testmail@gmail.com', '234567890', 'hello , i regarding to this conse', '2025-08-01 15:16:47'),
(12, 'Aditya', 'vishaliitm0@gmail.com', '7275110516', 'hello ! my enquiry is regarding to your website', '2025-08-03 11:41:41');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_events`
--

CREATE TABLE `tbl_events` (
  `eventid` int(11) NOT NULL,
  `notification` varchar(500) NOT NULL,
  `saved_on` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_events`
--

INSERT INTO `tbl_events` (`eventid`, `notification`, `saved_on`) VALUES
(6, 'All The Tourist Inform that this website launch on 7th August 2025 So Ready Your backpack for Your First Trip With WorldYatra.com', '2025-08-04 22:49:36'),
(7, '', '2025-08-05 19:11:27');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_feedback`
--

CREATE TABLE `tbl_feedback` (
  `fid` int(11) NOT NULL,
  `userid` varchar(100) NOT NULL,
  `title` varchar(100) NOT NULL,
  `f_msg` varchar(300) NOT NULL,
  `f_dt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_feedback`
--

INSERT INTO `tbl_feedback` (`fid`, `userid`, `title`, `f_msg`, `f_dt`) VALUES
(1, 'testfeed@gmail.com', 'Holistic Tour ', 'gfg ygfag afac', '2025-08-02 12:27:45'),
(2, 'testfeed@gmail.com', 'Holistic Tour ', 'gfg ygfag afac', '2025-08-02 12:28:21'),
(3, 'testfeed@gmail.com', 'Holistic Tour ', 'gfg ygfag afac', '2025-08-02 12:28:41'),
(4, 'testfeed@gmail.com', 'Travel To Manali ', 'wah here jejhaf  uisv', '2025-08-02 14:19:33'),
(5, 'testfeed@gmail.com', 'Travel To Manali ', '23tuwd gaweilykhfilsd,kf', '2025-08-02 17:08:57'),
(6, 'testmail@gmail.com', 'Kedarnath Journey', 'This Journey is become so excited and adventure with Worldyatra.com ', '2025-08-06 12:58:19'),
(7, 'aanchaldubey961@gmail.com', 'Kedarnath Journey', 'wetyhdgckdjfyhdfiuyeywyxehdhfbuhupoi', '2025-08-07 06:46:19');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_login`
--

CREATE TABLE `tbl_login` (
  `userId` varchar(100) NOT NULL,
  `pass` varchar(100) DEFAULT NULL,
  `user_type` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_login`
--

INSERT INTO `tbl_login` (`userId`, `pass`, `user_type`) VALUES
('aanchaldubey961@gmail.com', '345', 'USER'),
('akashuser@gmail.com', '345', 'USER'),
('Avixtrading@gmail.com', '345', 'USER'),
('Deepak@gmail.com', '345543', 'USER'),
('ff@gmail.com', '3456', 'USER'),
('programmersatyam@gmail.com', '3456', 'USER'),
('rt13115@gmail.com', '345', 'USER'),
('testfeed@gmail.com', '345', 'USER'),
('testmail@gmail.com', '543', 'USER'),
('useranarkali@gmail.com', '345', 'USER'),
('Vishal@admin.com', '345', 'ADMIN'),
('vishal@test.com', '345', 'USER');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_userbooking`
--

CREATE TABLE `tbl_userbooking` (
  `userbookingid` int(11) NOT NULL,
  `pkg_id` varchar(20) DEFAULT NULL,
  `userid` varchar(100) NOT NULL,
  `start_date` varchar(20) NOT NULL,
  `adults` int(199) NOT NULL,
  `remark` varchar(500) NOT NULL,
  `book_on` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_userbooking`
--

INSERT INTO `tbl_userbooking` (`userbookingid`, `pkg_id`, `userid`, `start_date`, `adults`, `remark`, `book_on`) VALUES
(1, 'HOLY101', 'testmail@gmail.com', '2025-08-22', 2, 'We need luxury Hotel to stay and also need a helicopter ride', '2025-08-06 04:17:17'),
(2, 'Family Trip', 'testmail@gmail.com', '2025-08-09', 5, 'we want 2 rooms for stay', '2025-08-06 06:34:27'),
(3, 'HOLY101', 'aanchaldubey961@gmail.com', '2025-08-08', 1, 'tent', '2025-08-07 06:45:57'),
(4, 'HOLY102', 'programmersatyam@gmail.com', '2025-08-15', 4, 'dfafsd', '2025-08-07 09:30:19');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `registration`
--
ALTER TABLE `registration`
  ADD PRIMARY KEY (`emailid`);

--
-- Indexes for table `rtbl_complain`
--
ALTER TABLE `rtbl_complain`
  ADD PRIMARY KEY (`c_id`);

--
-- Indexes for table `tbl_addpkg`
--
ALTER TABLE `tbl_addpkg`
  ADD PRIMARY KEY (`Sno_`);

--
-- Indexes for table `tbl_blog`
--
ALTER TABLE `tbl_blog`
  ADD PRIMARY KEY (`blogid`);

--
-- Indexes for table `tbl_enq`
--
ALTER TABLE `tbl_enq`
  ADD PRIMARY KEY (`enq_Id`);

--
-- Indexes for table `tbl_events`
--
ALTER TABLE `tbl_events`
  ADD PRIMARY KEY (`eventid`);

--
-- Indexes for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  ADD PRIMARY KEY (`fid`);

--
-- Indexes for table `tbl_login`
--
ALTER TABLE `tbl_login`
  ADD PRIMARY KEY (`userId`);

--
-- Indexes for table `tbl_userbooking`
--
ALTER TABLE `tbl_userbooking`
  ADD PRIMARY KEY (`userbookingid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `rtbl_complain`
--
ALTER TABLE `rtbl_complain`
  MODIFY `c_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tbl_addpkg`
--
ALTER TABLE `tbl_addpkg`
  MODIFY `Sno_` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tbl_blog`
--
ALTER TABLE `tbl_blog`
  MODIFY `blogid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tbl_enq`
--
ALTER TABLE `tbl_enq`
  MODIFY `enq_Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `tbl_events`
--
ALTER TABLE `tbl_events`
  MODIFY `eventid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  MODIFY `fid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tbl_userbooking`
--
ALTER TABLE `tbl_userbooking`
  MODIFY `userbookingid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

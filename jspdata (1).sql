-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 27, 2026 at 11:25 AM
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
-- Database: `jspdata`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `pname` varchar(212) DEFAULT NULL,
  `email` varchar(123) NOT NULL,
  `password` varchar(123) NOT NULL,
  `cate` varchar(200) NOT NULL,
  `pprice` varchar(200) NOT NULL,
  `Name` varchar(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`id`, `pname`, `email`, `password`, `cate`, `pprice`, `Name`) VALUES
(1, 'laptop', 'yashvasoya420@gmail.com', '123', 'laptop', '200000', 'yash'),
(2, 'laptop', 'yashvasoya420@gmail.com', '123', 'laptop', '200000', 'yash');

-- --------------------------------------------------------

--
-- Table structure for table `cont`
--

CREATE TABLE `cont` (
  `id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `mobile` varchar(255) NOT NULL,
  `username` varchar(233) NOT NULL,
  `email` varchar(211) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cont`
--

INSERT INTO `cont` (`id`, `name`, `mobile`, `username`, `email`) VALUES
(1, 'yash vasoya', '9510224393', 'yash', 'yashvasoya420@gmail.com'),
(2, 'yash vasoya', '9510224393', 'yash', 'yashvasoya420@gmail.com'),
(3, 'yash vasoya', '9510224393', 'yash', 'yashvasoya420@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(233) NOT NULL,
  `mobile` varchar(211) NOT NULL,
  `sugg` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id`, `name`, `email`, `mobile`, `sugg`) VALUES
(1, 'yash vasoya', 'yashvasoya420@gmail.com', '9510224393', 'Nice'),
(2, 'harsh', 'harsh123@gmail.com', '9510224392', 'Nice'),
(3, 'jatin', 'jatin420@gmail.com', '9510224391', 'good'),
(4, 'Ridham', 'Ridham123@gmail.com', '9510224390', 'good');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `prod_id` int(11) NOT NULL,
  `prod_name` varchar(255) NOT NULL,
  `price` varchar(233) NOT NULL,
  `address` varchar(211) NOT NULL,
  `status` varchar(122) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`prod_id`, `prod_name`, `price`, `address`, `status`) VALUES
(2, 'mobile', '200000', 'Nice', 'Pending'),
(3, 'mobile', '200000', 'Nice\r\n', 'Pending'),
(4, 'laptop', '200000', 'NIce', 'Pending');

-- --------------------------------------------------------

--
-- Table structure for table `prod`
--

CREATE TABLE `prod` (
  `id` int(11) NOT NULL,
  `pname` varchar(200) NOT NULL,
  `cate` varchar(255) NOT NULL,
  `pprice` varchar(233) NOT NULL,
  `pdesc` varchar(200) NOT NULL,
  `pimg` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `prod`
--

INSERT INTO `prod` (`id`, `pname`, `cate`, `pprice`, `pdesc`, `pimg`) VALUES
(1, 'phone', 'smartphone', '200000', 'Nice', '1.jpg'),
(2, 'mobile', 'laptop', '200000', 'Nice', '1.jpg'),
(3, 'mobile', 'laptop', '200000', 'Nice', '1.jpg'),
(4, 'laptop', 'laptop', '200000', 'NIce', '2.jpg'),
(5, 'mobile', 'smartphone', '20000', 'Nice', '1.jpg');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cont`
--
ALTER TABLE `cont`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`prod_id`);

--
-- Indexes for table `prod`
--
ALTER TABLE `prod`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `cont`
--
ALTER TABLE `cont`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `prod_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `prod`
--
ALTER TABLE `prod`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

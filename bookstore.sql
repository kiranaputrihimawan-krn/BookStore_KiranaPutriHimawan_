-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 10, 2026 at 09:00 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bookstore`
--

-- --------------------------------------------------------

--
-- Table structure for table `buku`
--

CREATE TABLE `buku` (
  `id` int(11) NOT NULL,
  `judul` varchar(100) DEFAULT NULL,
  `penulis` varchar(100) DEFAULT NULL,
  `harga` int(11) DEFAULT NULL,
  `stok` int(11) DEFAULT 0,
  `cover` varchar(255) DEFAULT NULL,
  `kategori_id` int(11) DEFAULT NULL,
  `gambar` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `buku`
--

INSERT INTO `buku` (`id`, `judul`, `penulis`, `harga`, `stok`, `cover`, `kategori_id`, `gambar`) VALUES
(15, 'Eccedentesiast', 'itakrn', 99000, 55, NULL, 2, '1775781451_eccedentesiast.jpg'),
(16, 'Bumi', 'Tere Liye', 89000, 15, NULL, 2, '1775789931_BumiBookReview.jpg'),
(17, 'The Midnight Library', 'Matt Haig', 120000, 20, NULL, 2, '1775789990_TheMidnightLibrary_MattHaig.jpg'),
(18, 'Laskar Pelangi', 'Andrea Hirata', 80000, 30, NULL, 2, '1775790032_LaskarPelangiDesign_AndreasKusumahadi.jpg'),
(19, 'Home Sweet Loan', 'Almira Bastari', 100000, 0, NULL, 2, '1775790090_HomeSweetLoan-AlmiraBastari.jpg'),
(20, 'Soekarno Sang Guru Bangsa', 'Whani Wicaksana', 100000, 10, NULL, 3, '1775794158_Soekarno-Sang-Guru-Bangsa.jpg'),
(21, 'Tjokroaminoto: Sebuah Biografi', 'Sayyidah Mawani', 99000, 5, NULL, 3, '1775794251_Tjokroaminoto-Sebuah-Biografi.jpg'),
(22, 'What`S So Wrong About Your Life', 'Ardhi Mohamad ', 125000, 10, NULL, 3, '1775794417_WhatS_So_Wrong_About_Your_Life.jpg'),
(23, 'National Geographic Yunani Kuno', 'Marni Mcgee', 100000, 5, NULL, 3, '1775794561_Yunani-KUno-New.jpg'),
(24, 'Kamus Inggris - Indonesia', 'John M. Echols', 145000, 0, NULL, 3, '1775794733_Kamus-Inggris.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `buku_id` int(11) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`id`, `user_id`, `buku_id`, `qty`) VALUES
(23, 11, 9, 2),
(29, 17, 10, 1),
(36, 23, 23, 1);

-- --------------------------------------------------------

--
-- Table structure for table `contact`
--

CREATE TABLE `contact` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `pesan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `detail_pesanan`
--

CREATE TABLE `detail_pesanan` (
  `id` int(11) NOT NULL,
  `pesanan_id` int(11) DEFAULT NULL,
  `buku_id` int(11) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `detail_pesanan`
--

INSERT INTO `detail_pesanan` (`id`, `pesanan_id`, `buku_id`, `qty`) VALUES
(1, 16, 9, 2);

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id` int(11) NOT NULL,
  `nama_kategori` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id`, `nama_kategori`) VALUES
(2, 'Fiksi'),
(3, 'Nonfiksi');

-- --------------------------------------------------------

--
-- Table structure for table `pesan`
--

CREATE TABLE `pesan` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `subjek` varchar(200) NOT NULL,
  `pesan` text NOT NULL,
  `status` enum('belum_dibaca','sudah_dibaca','dibalas') DEFAULT 'belum_dibaca',
  `balasan` text DEFAULT NULL,
  `dibalas_oleh` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_read_admin` tinyint(1) DEFAULT 0,
  `is_read_user` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pesan`
--

INSERT INTO `pesan` (`id`, `user_id`, `nama`, `email`, `subjek`, `pesan`, `status`, `balasan`, `dibalas_oleh`, `created_at`, `updated_at`, `is_read_admin`, `is_read_user`) VALUES
(1, 14, 'reva', 'reva@gmail.com', 'Saran', 'buat lebih bnyak stokk', 'dibalas', 'siap ka', NULL, '2026-04-10 02:52:57', '2026-04-10 03:46:59', 0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `pesanan`
--

CREATE TABLE `pesanan` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `total` int(11) DEFAULT NULL,
  `bukti` varchar(255) DEFAULT NULL,
  `status` enum('Belum Bayar','Menunggu Konfirmasi','Sudah Dibayar','Ditolak') DEFAULT 'Belum Bayar',
  `nama_penerima` varchar(100) DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `catatan_kurir` text DEFAULT NULL,
  `metode` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pesanan`
--

INSERT INTO `pesanan` (`id`, `user_id`, `total`, `bukti`, `status`, `nama_penerima`, `no_hp`, `alamat`, `catatan_kurir`, `metode`, `created_at`) VALUES
(1, 3, 0, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL, '2026-04-08 00:57:07'),
(19, 14, 200000, 'bukti_1775711486_14.webp', 'Sudah Dibayar', NULL, NULL, NULL, NULL, 'Transfer', '2026-04-09 05:11:26'),
(21, 22, 198000, '', 'Belum Bayar', NULL, NULL, NULL, NULL, 'COD', '2026-04-10 00:46:58'),
(22, 14, 198000, '', 'Belum Bayar', NULL, NULL, NULL, NULL, 'COD', '2026-04-10 02:35:52'),
(23, 14, 198000, 'bukti_1775788848_14.webp', 'Menunggu Konfirmasi', NULL, NULL, NULL, NULL, 'Transfer', '2026-04-10 02:40:48'),
(24, 14, 245000, '', 'Belum Bayar', 'Reva', '0895402693393', 'Jl. Pancawarga 22', 'Masjid Al-Hidayah', 'COD', '2026-04-10 06:03:53'),
(25, 24, 370000, 'bukti_1775803541_24.jpg', 'Menunggu Konfirmasi', 'Kirana', '089540258937', 'jl. pancawarga 5 Rt.012 Rw.003 no.005', 'Pasar Ciplak', 'Transfer', '2026-04-10 06:45:41');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `role` enum('admin','user') DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nama`, `email`, `password`, `role`) VALUES
(3, 'Admin', 'admin@gmail.com', '$2y$10$lLY5NRElai6rvRV4iK.xrubqELVs3zhqgw7eMapo5HmDP6oqq8Cky', 'admin'),
(11, 'nana', 'nana@gmail.com', 'a41be09b278dce3a6008468eca0aa2bf', 'user'),
(12, 'jidan', 'jidan@gmail.com', 'c7adf40892c93d1484077147c11300ed', 'user'),
(13, 'saskia', 'saskia@gmail.com', '$2y$10$lLY5NRElai6rvRV4iK.xrubqELVs3zhqgw7eMapo5HmDP6oqq8Cky', 'user'),
(14, 'reva', 'reva@gmail.com', '$2y$10$76MJB4RCD4qGtrxOkL3M9.9X8YhJQcDarhmcM1p4g2rliPl5WPXSi', 'user'),
(15, 'Hoirun Nisa', 'anisa@gmail.com', '$2y$10$HgnGbecPNmAsw12m.u7JgONgk4Lm.mxi0I3hFK9Cq2TfO.JMNfK3C', 'user'),
(16, 'nadin', 'nadin@gmail.com', '$2y$10$XeActC6yOA7YJMcT3YrBK.my9DjwOVhcqCtaizu6DTqhw0p52yE9q', 'user'),
(17, 'rani', 'rani@gmail.com', '$2y$10$rzgw.QeNTccprF76NfD3jusDznwvcY3GphzjBH6IopRVWGRfEBPjC', 'user'),
(18, 'kuro', 'kuro@gmail.com', '$2y$10$VcVk/4IPOXp1sUmAv6nJDueLCRbyCABSEVlm1KlaeDGnoMY2JhH2y', 'user'),
(19, 'rara', 'rara@gmail.com', '$2y$10$nGLwlK5kexIB4p1yzGz.4e3y1vHa0xzDwAPxfSDxiU6q52qZLhJPG', 'user'),
(20, 'naya', 'naya@gmail.com', '$2y$10$UQupprOLUJy9ze4AwUxc/eU7YKMhwL8a7XqU9yiGUeJe3H6geY7Sy', 'user'),
(21, 'juna', 'juna@gmail.com', '$2y$10$cWYvFJVHxrBTnID8FjA.4OAvFDeMvNMYYsdNTfxfCwMpQ42.bzDs6', 'user'),
(22, 'arjuna', 'arjuna@gmail.com', '$2y$10$CRonp2AQP/kove8VoyfGH.wtCgRkQ4fA4Xz911wwsG8MmVxUqSQCq', 'user'),
(23, 'raina', 'raina@gmail.com', '$2y$10$0/ETgeFjoj5WNJpUW3FJLedu9QhwP7XFj5SpawqUHMxYC/hDN3PTO', 'user'),
(24, 'Kirana', 'kirana@gmail.com', '$2y$10$Hl7ekaYm.Qqmx3gW42f4kO9TMVYIwE3w1tbNpSrNbjN.EAlmt5ZPq', 'user');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kategori_id` (`kategori_id`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact`
--
ALTER TABLE `contact`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pesan`
--
ALTER TABLE `pesan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `dibalas_oleh` (`dibalas_oleh`);

--
-- Indexes for table `pesanan`
--
ALTER TABLE `pesanan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `buku`
--
ALTER TABLE `buku`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `contact`
--
ALTER TABLE `contact`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `pesan`
--
ALTER TABLE `pesan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pesanan`
--
ALTER TABLE `pesanan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `buku`
--
ALTER TABLE `buku`
  ADD CONSTRAINT `buku_ibfk_1` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`);

--
-- Constraints for table `pesan`
--
ALTER TABLE `pesan`
  ADD CONSTRAINT `pesan_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `pesan_ibfk_2` FOREIGN KEY (`dibalas_oleh`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

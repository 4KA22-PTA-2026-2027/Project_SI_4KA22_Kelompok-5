-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 27, 2026 at 03:31 AM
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
-- Database: `kedaiku`
--

-- --------------------------------------------------------

--
-- Table structure for table `detail_pesanan`
--

CREATE TABLE `detail_pesanan` (
  `id` int(11) NOT NULL,
  `pesanan_id` int(11) NOT NULL,
  `menu_id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `harga` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id` int(11) NOT NULL,
  `kode` varchar(30) NOT NULL,
  `nama` varchar(60) NOT NULL,
  `foto` varchar(100) DEFAULT NULL,
  `urutan` tinyint(4) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id`, `kode`, `nama`, `foto`, `urutan`) VALUES
(1, 'makanan', 'Makanan', 'kat-utama.jpg', 1),
(2, 'minuman', 'Minuman', 'kat-minuman.jpg', 2);

-- --------------------------------------------------------

--
-- Table structure for table `menu`
--

CREATE TABLE `menu` (
  `id` int(11) NOT NULL,
  `kategori_id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `harga` int(11) NOT NULL,
  `deskripsi` varchar(255) DEFAULT '',
  `foto` varchar(100) DEFAULT NULL,
  `stok` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menu`
--

INSERT INTO `menu` (`id`, `kategori_id`, `nama`, `harga`, `deskripsi`, `foto`, `stok`) VALUES
(1, 1, 'Nasi Putih', 4000, '', NULL, 99),
(2, 1, 'Ayam Goreng', 10000, '', NULL, 30),
(3, 1, 'Ayam Balado', 11000, '', NULL, 30),
(4, 1, 'Ayam Kecap', 11000, '', NULL, 30),
(5, 1, 'Ayam Goreng Kecap', 12000, '', NULL, 30),
(6, 1, 'Telor Balado', 6000, '', NULL, 40),
(7, 1, 'Ati Ampela Balado', 6000, '', NULL, 30),
(8, 1, 'Tahu Goreng', 2000, '', NULL, 50),
(9, 1, 'Tahu Balado', 3000, '', NULL, 40),
(10, 1, 'Tempe Goreng', 2000, '', NULL, 50),
(11, 1, 'Tempe Bacem', 3000, '', NULL, 40),
(12, 1, 'Tempe Orek Pedes', 3000, '', NULL, 40),
(13, 1, 'Tempe Orek Kacang Panjang', 4000, '', NULL, 40),
(14, 1, 'Sayur Sop', 4000, '', NULL, 30),
(15, 1, 'Sayur Lodeh', 4000, '', NULL, 30),
(16, 1, 'Sayur Asem', 4000, '', NULL, 30),
(17, 1, 'Capcay', 5000, '', NULL, 30),
(18, 1, 'Kerupuk', 1000, '', NULL, 100),
(19, 1, 'Sambal Balado', 1000, '', NULL, 100),
(20, 1, 'Sambal Goreng', 3000, '', NULL, 50),
(21, 2, 'Air Teh Manis', 3000, '', NULL, 50),
(22, 2, 'Air Mineral', 3000, '', NULL, 60),
(23, 2, 'Teh Manis', 3000, '', NULL, 50),
(24, 2, 'Teh Tawar', 2000, '', NULL, 50);

-- --------------------------------------------------------

--
-- Table structure for table `pesanan`
--

CREATE TABLE `pesanan` (
  `id` int(11) NOT NULL,
  `nama_pelanggan` varchar(60) NOT NULL,
  `kontak` varchar(50) DEFAULT '',
  `catatan` varchar(255) DEFAULT '',
  `total` int(11) NOT NULL,
  `status` enum('Baru','Diproses','Selesai') NOT NULL DEFAULT 'Baru',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(40) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `created_at`) VALUES
(1, 'admin', '$2b$12$6acrn7GO.twko/au3d2tNe5tn2beqmHXOS.WCADC3JWFLPAdgjUS6', '2026-11-27 02:17:04'),
(2, 'adminkedaiku', '$2b$12$EPtrBA2ai1P6vKejjZ3j9.B8T4bL8LJlpHx3pdVc4ED5/G/xwmFcG', '2026-11-27 02:23:22'),
(3, 'kelompok5', '$2b$12$KBPDAf/x8wzh7DFNjAk37OuMJL8wxjGTfoum1aUbbSi3KeUXxgrfC', '2026-11-27 02:23:22');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pesanan_id` (`pesanan_id`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode` (`kode`);

--
-- Indexes for table `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kategori_id` (`kategori_id`);

--
-- Indexes for table `pesanan`
--
ALTER TABLE `pesanan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `menu`
--
ALTER TABLE `menu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `pesanan`
--
ALTER TABLE `pesanan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  ADD CONSTRAINT `detail_pesanan_ibfk_1` FOREIGN KEY (`pesanan_id`) REFERENCES `pesanan` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `menu`
--
ALTER TABLE `menu`
  ADD CONSTRAINT `menu_ibfk_1` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Aug 19, 2025 at 03:48 AM
-- Server version: 8.0.41-0ubuntu0.22.04.1
-- PHP Version: 8.2.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `pinjam_alat`
--

-- --------------------------------------------------------

--
-- Table structure for table `alat`
--

CREATE TABLE `alat` (
  `id` int NOT NULL,
  `nama_alat` varchar(50) NOT NULL,
  `quantity` int NOT NULL,
  `gambar` varchar(50) DEFAULT NULL,
  `kondisi` varchar(10) NOT NULL,
  `deskripsi` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `alat`
--

INSERT INTO `alat` (`id`, `nama_alat`, `quantity`, `gambar`, `kondisi`, `deskripsi`) VALUES
(1, 'RouterBoard RB931', 35, 'gambar_rb931.jpg', 'baik', 'RB931-2nD (hAP-Mini) adalah varian terkecil dari seri hAP. Memiliki 3 port ethernet, 1 buah access point embedded 2,4 GHz, antenna embedded 2x1,5 dbi. Sudah termasuk power adaptor.'),
(2, 'Board Arduino UNO', 68, 'gambar_arduinouno.jpg', 'baik', 'Arduino UNO adalah papan mikrokontroler yang berbasiskanATmega328P. Ia memiliki 14 pin input/output digital, 6 input analog, resonator keramik 16 MHz, koneksi USB, colokan listrik, header ICSP, dan tombol reset.'),
(3, 'Converter HDMI-VGA', 8, 'gambar_converterhdmivga.jpg', 'baik', ''),
(4, 'Laptop HP Pavillion 14', 8, 'gambar_laptop_hp.jpg', 'baik', 'Processor :Intel® Core™ i3-1215U - Display: 35.6 cm (14\") diagonal, FHD (1920 x 1080) - Memory: 8 GB DDR4-3200 - Storage : 512 GB PCIe® NVMe™ M.2 SSD'),
(5, 'Lan Tester', 25, 'gambar_lan_tester.jpg', 'rusak 3', 'Cable Tester for UTP STP RJ45 RJ11');

--
-- Triggers `alat`
--
DELIMITER $$
CREATE TRIGGER `log_insert_alat` AFTER INSERT ON `alat` FOR EACH ROW INSERT INTO log (pesan) values ("Insert pada tabel Alat")
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `juru_bengkel`
--

CREATE TABLE `juru_bengkel` (
  `id` int NOT NULL,
  `username` varchar(10) NOT NULL,
  `password` varchar(10) NOT NULL,
  `nama` varchar(25) NOT NULL,
  `last_login` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `juru_bengkel`
--

INSERT INTO `juru_bengkel` (`id`, `username`, `password`, `nama`, `last_login`) VALUES
(1, 'jubeng', '123455', 'Juru Bengkel SIJA', '2023-09-15 12:11:30');

-- --------------------------------------------------------

--
-- Table structure for table `pinjam_alat`
--

CREATE TABLE `pinjam_alat` (
  `id` int NOT NULL,
  `alat_id` int NOT NULL,
  `user_id` int NOT NULL,
  `tanggal_pinjam` datetime NOT NULL,
  `tanggal_kembali` datetime DEFAULT NULL,
  `jumlah` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pinjam_alat`
--

INSERT INTO `pinjam_alat` (`id`, `alat_id`, `user_id`, `tanggal_pinjam`, `tanggal_kembali`, `jumlah`) VALUES
(1, 3, 4, '2023-09-21 09:00:10', '2023-09-21 12:01:55', 1),
(2, 2, 3, '2023-09-11 07:20:10', '2023-09-11 11:31:55', 12),
(3, 4, 3, '2023-09-11 07:20:10', '2023-09-11 11:31:55', 1),
(4, 1, 1, '2023-09-11 10:03:24', '2023-09-11 13:18:55', 9),
(5, 1, 5, '2023-09-11 10:03:24', NULL, 1),
(6, 4, 3, '2023-09-12 07:05:39', '2023-09-12 11:35:39', 1),
(7, 4, 5, '2023-09-12 07:15:03', '2023-09-12 10:04:42', 1),
(8, 2, 1, '2023-09-12 07:15:03', '2023-09-12 10:04:42', 4),
(9, 4, 4, '2023-09-12 07:10:31', '2023-09-12 10:02:15', 1),
(10, 3, 3, '2023-09-13 07:05:07', '2023-09-13 10:02:15', 2);

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int NOT NULL,
  `nama_lengkap` varchar(30) NOT NULL,
  `kelas` varchar(10) NOT NULL,
  `tipe_user` varchar(5) NOT NULL,
  `username` varchar(10) NOT NULL,
  `password` varchar(10) NOT NULL,
  `last_login` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `nama_lengkap`, `kelas`, `tipe_user`, `username`, `password`, `last_login`) VALUES
(1, 'Jovanka Arya', '12 SIJA B', 'siswa', 'jovanka', '12345', '2023-09-15 15:10:30'),
(2, 'ABU BAKAR TSABIT', '11 SIJA A', 'siswa', 'abu', '12345', '2023-09-13 14:51:03'),
(3, 'ADE RAFIF', '11 SIJA A', 'siswa', 'ade', '12345', '2023-09-12 10:15:22'),
(4, 'RADEN SATRIA AJI PAMUNGKAS', '11 SIJA B', 'siswa', 'raden', '12345', '2023-09-12 13:11:30'),
(5, 'NAFISYA RHEA PRAYASTI', '11 SIJA B', 'siswa', 'nafisya', '12345', '2023-09-12 09:54:17'),
(6, 'Donita Cesare Hudi', '11 sija C', 'siswa', 'donita', '123456', NULL),
(7, 'Donita Cesare Hudi', '11 sija C', 'siswa', 'admin', '123', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `alat`
--
ALTER TABLE `alat`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `juru_bengkel`
--
ALTER TABLE `juru_bengkel`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pinjam_alat`
--
ALTER TABLE `pinjam_alat`
  ADD PRIMARY KEY (`id`),
  ADD KEY `alat_id` (`alat_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `pinjam_alat`
--
ALTER TABLE `pinjam_alat`
  ADD CONSTRAINT `pinjam_alat_ibfk_1` FOREIGN KEY (`alat_id`) REFERENCES `alat` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

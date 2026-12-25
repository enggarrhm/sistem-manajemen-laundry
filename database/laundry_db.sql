-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 25, 2026 at 12:02 PM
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
-- Database: `laundry_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `kasir`
--

CREATE TABLE `kasir` (
  `id_kasir` varchar(50) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kasir`
--

INSERT INTO `kasir` (`id_kasir`, `username`, `password`) VALUES
('K001', 'kasir', 'kasir123');

-- --------------------------------------------------------

--
-- Table structure for table `paket_laundry`
--

CREATE TABLE `paket_laundry` (
  `id_paket` int(11) NOT NULL,
  `id_pesanan` varchar(50) NOT NULL,
  `tipe` varchar(20) NOT NULL,
  `nama_paket` varchar(50) NOT NULL,
  `jumlah_berat` double DEFAULT NULL,
  `jenis_barang` varchar(50) DEFAULT NULL,
  `jumlah` int(11) DEFAULT NULL,
  `total_harga` double NOT NULL DEFAULT 0,
  `harga_satuan` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `paket_laundry`
--

INSERT INTO `paket_laundry` (`id_paket`, `id_pesanan`, `tipe`, `nama_paket`, `jumlah_berat`, `jenis_barang`, `jumlah`, `total_harga`, `harga_satuan`) VALUES
(32, 'INV-20261224-0001', 'kiloan', 'Kiloan', 1, NULL, NULL, 7000, 7000),
(33, 'INV-20261224-0001', 'satuan', 'Satuan', NULL, 'Sprei', 1, 15000, 15000),
(34, 'INV-20261224-0002', 'kiloan', 'Kiloan', 3, NULL, NULL, 21000, 7000),
(35, 'INV-20261224-0003', 'satuan', 'Satuan', NULL, 'Bed Cover', 1, 25000, 25000),
(36, 'INV-20261224-0003', 'kiloan', 'Kiloan', 1, NULL, NULL, 7000, 7000),
(37, 'INV-20261224-0003', 'satuan', 'Satuan', NULL, 'boneka', 3, 45000, 15000),
(38, 'INV-20261224-0004', 'kiloan', 'Kiloan', 1, NULL, NULL, 7000, 7000),
(39, 'INV-20261224-0005', 'kiloan', 'Kiloan', 2, NULL, NULL, 14000, 7000),
(40, 'INV-20261224-0006', 'kiloan', 'Kiloan', 1, NULL, NULL, 7000, 7000),
(42, 'INV-20261224-0008', 'satuan', 'Satuan', NULL, 'Sprei', 2, 30000, 15000),
(43, 'INV-20261224-0009', 'kiloan', 'Kiloan', 1, NULL, NULL, 7000, 7000),
(44, 'INV-20261224-0010', 'kiloan', 'Kiloan', 1, NULL, NULL, 7000, 7000),
(45, 'INV-20261224-0011', 'kiloan', 'Kiloan', 1, NULL, NULL, 7000, 7000),
(46, 'INV-20261224-0012', 'kiloan', 'Kiloan', 1, NULL, NULL, 7000, 7000),
(47, 'INV-20261224-0013', 'kiloan', 'Kiloan', 1, NULL, NULL, 7000, 7000),
(48, 'INV-20261225-0001', 'kiloan', 'Kiloan', 1, NULL, NULL, 7000, 7000),
(49, 'INV-20261225-0002', 'kiloan', 'Kiloan', 1, NULL, NULL, 7000, 7000),
(50, 'INV-20261225-0003', 'satuan', 'Satuan', NULL, 'Sprei', 2, 30000, 15000),
(51, 'INV-20261225-0003', 'satuan', 'Satuan', NULL, 'Kasur', 1, 25000, 25000),
(52, 'INV-20261225-0003', 'kiloan', 'Kiloan', 1, NULL, NULL, 7000, 7000),
(53, 'INV-20261225-0004', 'kiloan', 'Kiloan', 2, NULL, NULL, 14000, 7000),
(54, 'INV-20261225-0005', 'satuan', 'Satuan', NULL, 'Sprei', 2, 30000, 15000),
(55, 'INV-20261225-0006', 'kiloan', 'Kiloan', 1, NULL, NULL, 7000, 7000),
(56, 'INV-20261225-0007', 'kiloan', 'Kiloan', 5, NULL, NULL, 35000, 7000);

-- --------------------------------------------------------

--
-- Table structure for table `pelanggan`
--

CREATE TABLE `pelanggan` (
  `id_pelanggan` varchar(50) NOT NULL,
  `nama_pelanggan` varchar(100) NOT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `alamat` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pelanggan`
--

INSERT INTO `pelanggan` (`id_pelanggan`, `nama_pelanggan`, `no_hp`, `alamat`) VALUES
('PL001', 'yoon dowoon', '087781600837', 'Jl. Sumampir '),
('PL002', 'Rimbhi', '087781600845', 'Jl. Pramuka'),
('PL003', 'Bilqis', '081310884379', 'Jl. Margono'),
('PL004', 'Rebeca', '087781600846', 'Jl. Andhang'),
('PL005', 'young k', '0854679118743', 'Jl. HR. Boeyamin');

-- --------------------------------------------------------

--
-- Table structure for table `pembayaran`
--

CREATE TABLE `pembayaran` (
  `id_pembayaran` varchar(50) NOT NULL,
  `id_pesanan` varchar(50) NOT NULL,
  `jumlah_bayar` double NOT NULL,
  `metode` varchar(20) NOT NULL,
  `status_pembayaran` varchar(20) NOT NULL,
  `tanggal_bayar` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pembayaran`
--

INSERT INTO `pembayaran` (`id_pembayaran`, `id_pesanan`, `jumlah_bayar`, `metode`, `status_pembayaran`, `tanggal_bayar`) VALUES
('BY001', 'INV-20261224-0002', 22000, 'Tunai', 'sudah_lunas', '2026-12-24'),
('BY002', 'INV-20261224-0001', 23000, 'Tunai', 'sudah_lunas', '2026-12-24'),
('BY003', 'INV-20261224-0003', 100000, 'Tunai', 'sudah_lunas', '2026-12-24'),
('BY004', 'INV-20261224-0004', 10000, 'Tunai', 'sudah_lunas', '2026-12-24'),
('BY005', 'INV-20261224-0005', 15000, 'Tunai', 'sudah_lunas', '2026-12-24'),
('BY006', 'INV-20261224-0006', 23000, 'Tunai', 'sudah_lunas', '2026-12-24'),
('BY007', 'INV-20261224-0008', 50000, 'Tunai', 'sudah_lunas', '2026-12-24'),
('BY008', 'INV-20261224-0009', 10000, 'Tunai', 'sudah_lunas', '2026-12-24'),
('BY009', 'INV-20261224-0010', 10000, 'Tunai', 'sudah_lunas', '2026-12-24'),
('BY010', 'INV-20261224-0011', 100000, 'Tunai', 'sudah_lunas', '2026-12-24'),
('BY011', 'INV-20261224-0012', 100000, 'Tunai', 'sudah_lunas', '2026-12-24'),
('BY012', 'INV-20261224-0013', 10000, 'Tunai', 'sudah_lunas', '2026-12-24'),
('BY013', 'INV-20261225-0001', 7000, 'Non Tunai', 'sudah_lunas', '2026-12-25'),
('BY014', 'INV-20261225-0002', 7000, 'Non Tunai', 'sudah_lunas', '2026-12-25'),
('BY015', 'INV-20261225-0003', 62000, 'Non Tunai', 'sudah_lunas', '2026-12-25'),
('BY016', 'INV-20261225-0006', 7000, 'Non Tunai', 'sudah_lunas', '2026-12-25'),
('BY017', 'INV-20261225-0004', 15000, 'Tunai', 'sudah_lunas', '2026-12-25'),
('BY018', 'INV-20261225-0005', 50000, 'Tunai', 'sudah_lunas', '2026-12-25');

-- --------------------------------------------------------

--
-- Table structure for table `pesanan_laundry`
--

CREATE TABLE `pesanan_laundry` (
  `id_pesanan` varchar(50) NOT NULL,
  `id_pelanggan` varchar(50) DEFAULT NULL,
  `tanggal_masuk` date NOT NULL,
  `estimasi_selesai` date DEFAULT NULL,
  `tanggal_keluar` date DEFAULT NULL,
  `total_biaya` double NOT NULL DEFAULT 0,
  `status_laundry` varchar(20) NOT NULL DEFAULT 'diterima',
  `status_pembayaran` varchar(20) NOT NULL DEFAULT 'belum_bayar'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pesanan_laundry`
--

INSERT INTO `pesanan_laundry` (`id_pesanan`, `id_pelanggan`, `tanggal_masuk`, `estimasi_selesai`, `tanggal_keluar`, `total_biaya`, `status_laundry`, `status_pembayaran`) VALUES
('INV-20261224-0001', 'PL003', '2026-12-24', '2026-12-29', '2026-12-24', 22000, 'diambil', 'sudah_lunas'),
('INV-20261224-0002', 'PL002', '2026-12-24', '2026-12-31', '2026-12-24', 21000, 'diambil', 'sudah_lunas'),
('INV-20261224-0003', 'PL001', '2026-12-24', '2026-12-31', '2026-12-24', 77000, 'diambil', 'sudah_lunas'),
('INV-20261224-0004', 'PL001', '2026-12-24', '2026-12-31', '2026-12-24', 7000, 'diambil', 'sudah_lunas'),
('INV-20261224-0005', 'PL004', '2026-12-24', '2027-01-09', '2026-12-24', 14000, 'diambil', 'sudah_lunas'),
('INV-20261224-0006', 'PL002', '2026-12-24', '2026-12-26', '2026-12-24', 7000, 'diambil', 'sudah_lunas'),
('INV-20261224-0008', 'PL001', '2026-12-24', '2026-12-26', '2026-12-24', 30000, 'diambil', 'sudah_lunas'),
('INV-20261224-0009', 'PL002', '2026-12-24', '2026-12-26', '2026-12-24', 7000, 'diambil', 'sudah_lunas'),
('INV-20261224-0010', 'PL004', '2026-12-24', '2027-01-01', '2026-12-24', 7000, 'diambil', 'sudah_lunas'),
('INV-20261224-0011', 'PL003', '2026-12-24', '2026-12-31', '2026-12-24', 7000, 'diambil', 'sudah_lunas'),
('INV-20261224-0012', 'PL003', '2026-12-24', '2026-12-31', '2026-12-24', 7000, 'diambil', 'sudah_lunas'),
('INV-20261224-0013', 'PL003', '2026-12-24', '2027-01-02', '2026-12-24', 7000, 'diambil', 'sudah_lunas'),
('INV-20261225-0001', 'PL003', '2026-12-25', '2026-12-31', '2026-12-25', 7000, 'diambil', 'sudah_lunas'),
('INV-20261225-0002', 'PL001', '2026-12-25', '2026-12-30', '2026-12-25', 7000, 'diambil', 'sudah_lunas'),
('INV-20261225-0003', 'PL002', '2026-12-25', '2026-12-31', '2026-12-25', 62000, 'diambil', 'sudah_lunas'),
('INV-20261225-0004', 'PL003', '2026-12-25', '2026-12-31', '2026-12-25', 14000, 'diambil', 'sudah_lunas'),
('INV-20261225-0005', 'PL002', '2026-12-25', '2026-12-29', '2026-12-25', 30000, 'diambil', 'sudah_lunas'),
('INV-20261225-0006', 'PL001', '2026-12-25', '2026-12-26', '2026-12-25', 7000, 'diambil', 'sudah_lunas'),
('INV-20261225-0007', 'PL005', '2026-12-25', '2026-12-26', NULL, 35000, 'proses', 'belum_bayar');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `kasir`
--
ALTER TABLE `kasir`
  ADD PRIMARY KEY (`id_kasir`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `paket_laundry`
--
ALTER TABLE `paket_laundry`
  ADD PRIMARY KEY (`id_paket`),
  ADD KEY `fk_paket_pesanan` (`id_pesanan`);

--
-- Indexes for table `pelanggan`
--
ALTER TABLE `pelanggan`
  ADD PRIMARY KEY (`id_pelanggan`);

--
-- Indexes for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`id_pembayaran`),
  ADD KEY `fk_pembayaran_pesanan` (`id_pesanan`);

--
-- Indexes for table `pesanan_laundry`
--
ALTER TABLE `pesanan_laundry`
  ADD PRIMARY KEY (`id_pesanan`),
  ADD KEY `fk_pesanan_pelanggan` (`id_pelanggan`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `paket_laundry`
--
ALTER TABLE `paket_laundry`
  MODIFY `id_paket` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `paket_laundry`
--
ALTER TABLE `paket_laundry`
  ADD CONSTRAINT `fk_paket_pesanan` FOREIGN KEY (`id_pesanan`) REFERENCES `pesanan_laundry` (`id_pesanan`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD CONSTRAINT `fk_pembayaran_pesanan` FOREIGN KEY (`id_pesanan`) REFERENCES `pesanan_laundry` (`id_pesanan`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pesanan_laundry`
--
ALTER TABLE `pesanan_laundry`
  ADD CONSTRAINT `fk_pesanan_pelanggan` FOREIGN KEY (`id_pelanggan`) REFERENCES `pelanggan` (`id_pelanggan`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

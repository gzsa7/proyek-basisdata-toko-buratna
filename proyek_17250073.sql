-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 01, 2026 at 07:22 AM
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
-- Database: `proyek_17250073`
--

-- --------------------------------------------------------

--
-- Table structure for table `detail_pesanan`
--

CREATE TABLE `detail_pesanan` (
  `id_detail` int(10) UNSIGNED NOT NULL,
  `id_pesanan` int(10) UNSIGNED NOT NULL,
  `id_produk` int(10) UNSIGNED NOT NULL,
  `id_harga` int(10) UNSIGNED NOT NULL,
  `jumlah` decimal(10,2) NOT NULL,
  `harga_satuan` decimal(12,2) NOT NULL,
  `diskon` decimal(12,2) NOT NULL DEFAULT 0.00,
  `subtotal` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `detail_pesanan`
--

INSERT INTO `detail_pesanan` (`id_detail`, `id_pesanan`, `id_produk`, `id_harga`, `jumlah`, `harga_satuan`, `diskon`, `subtotal`) VALUES
(1, 1, 1, 1, 2.00, 62000.00, 0.00, 124000.00),
(2, 1, 2, 4, 1.00, 17000.00, 0.00, 17000.00),
(3, 1, 4, 9, 5.00, 3500.00, 0.00, 17500.00),
(4, 2, 5, 10, 2.00, 27000.00, 0.00, 54000.00),
(5, 2, 3, 7, 2.00, 15000.00, 0.00, 30000.00),
(6, 2, 8, 16, 8.00, 3000.00, 0.00, 24000.00),
(7, 3, 1, 2, 3.00, 65000.00, 0.00, 195000.00),
(8, 3, 2, 4, 2.00, 17000.00, 0.00, 34000.00),
(9, 3, 7, 14, 4.00, 4500.00, 0.00, 18000.00),
(10, 3, 10, 19, 8.00, 9500.00, 0.00, 76000.00),
(11, 4, 2, 5, 3.00, 18500.00, 0.00, 55500.00),
(12, 4, 5, 10, 2.00, 27000.00, 0.00, 54000.00),
(13, 4, 6, 12, 10.00, 2000.00, 0.00, 20000.00),
(14, 4, 9, 17, 1.00, 12000.00, 0.00, 12000.00),
(15, 5, 5, 11, 1.00, 29000.00, 0.00, 29000.00),
(16, 5, 6, 12, 5.00, 2000.00, 0.00, 10000.00),
(17, 5, 7, 14, 2.00, 4500.00, 0.00, 9000.00),
(18, 5, 8, 16, 5.00, 3000.00, 0.00, 15000.00),
(19, 6, 1, 2, 2.00, 65000.00, 0.00, 130000.00),
(20, 6, 6, 13, 8.00, 2500.00, 0.00, 20000.00),
(21, 6, 9, 17, 3.00, 12000.00, 0.00, 36000.00),
(22, 6, 10, 19, 2.00, 9500.00, 0.00, 19000.00),
(23, 7, 1, 2, 1.00, 65000.00, 0.00, 65000.00),
(24, 7, 3, 7, 2.00, 15000.00, 0.00, 30000.00),
(25, 7, 9, 18, 1.00, 13500.00, 0.00, 13500.00),
(26, 7, 4, 9, 4.00, 3500.00, 0.00, 14000.00),
(27, 8, 1, 3, 1.00, 68000.00, 0.00, 68000.00),
(28, 8, 3, 8, 2.00, 16000.00, 0.00, 32000.00),
(29, 8, 7, 14, 2.00, 4500.00, 0.00, 9000.00),
(30, 8, 10, 19, 1.00, 9500.00, 0.00, 9500.00),
(31, 9, 2, 6, 4.00, 19500.00, 0.00, 78000.00),
(32, 9, 5, 11, 2.00, 29000.00, 0.00, 58000.00),
(33, 9, 7, 14, 3.00, 4500.00, 0.00, 13500.00),
(34, 9, 8, 16, 10.00, 3000.00, 0.00, 30000.00),
(35, 10, 1, 3, 1.00, 68000.00, 0.00, 68000.00),
(36, 10, 3, 8, 1.00, 16000.00, 0.00, 16000.00),
(37, 10, 6, 13, 4.00, 2500.00, 0.00, 10000.00),
(38, 10, 7, 15, 2.00, 5000.00, 0.00, 10000.00),
(39, 10, 10, 20, 1.00, 10500.00, 0.00, 10500.00);

-- --------------------------------------------------------

--
-- Table structure for table `harga_produk`
--

CREATE TABLE `harga_produk` (
  `id_harga` int(10) UNSIGNED NOT NULL,
  `id_produk` int(10) UNSIGNED NOT NULL,
  `harga` decimal(12,2) NOT NULL,
  `tanggal_mulai` date NOT NULL,
  `tanggal_berakhir` date DEFAULT NULL,
  `status` enum('aktif','arsip') NOT NULL DEFAULT 'aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `harga_produk`
--

INSERT INTO `harga_produk` (`id_harga`, `id_produk`, `harga`, `tanggal_mulai`, `tanggal_berakhir`, `status`) VALUES
(1, 1, 62000.00, '2025-01-01', '2025-06-30', 'arsip'),
(2, 1, 65000.00, '2025-07-01', '2025-12-31', 'arsip'),
(3, 1, 68000.00, '2026-01-01', NULL, 'aktif'),
(4, 2, 17000.00, '2025-01-01', '2025-08-31', 'arsip'),
(5, 2, 18500.00, '2025-09-01', '2026-02-28', 'arsip'),
(6, 2, 19500.00, '2026-03-01', NULL, 'aktif'),
(7, 3, 15000.00, '2025-01-01', '2025-12-31', 'arsip'),
(8, 3, 16000.00, '2026-01-01', NULL, 'aktif'),
(9, 4, 3500.00, '2025-01-01', NULL, 'aktif'),
(10, 5, 27000.00, '2025-01-01', '2025-09-30', 'arsip'),
(11, 5, 29000.00, '2025-10-01', NULL, 'aktif'),
(12, 6, 2000.00, '2025-01-01', '2025-10-31', 'arsip'),
(13, 6, 2500.00, '2025-11-01', NULL, 'aktif'),
(14, 7, 4500.00, '2025-01-01', '2026-03-31', 'arsip'),
(15, 7, 5000.00, '2026-04-01', NULL, 'aktif'),
(16, 8, 3000.00, '2025-01-01', NULL, 'aktif'),
(17, 9, 12000.00, '2025-01-01', '2025-11-30', 'arsip'),
(18, 9, 13500.00, '2025-12-01', NULL, 'aktif'),
(19, 10, 9500.00, '2025-01-01', '2026-01-31', 'arsip'),
(20, 10, 10500.00, '2026-02-01', NULL, 'aktif');

-- --------------------------------------------------------

--
-- Table structure for table `pegawai`
--

CREATE TABLE `pegawai` (
  `id_pegawai` int(10) UNSIGNED NOT NULL,
  `nama` varchar(80) NOT NULL,
  `peran` enum('pemilik','kasir') NOT NULL,
  `tanggal_masuk` date NOT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pegawai`
--

INSERT INTO `pegawai` (`id_pegawai`, `nama`, `peran`, `tanggal_masuk`, `status`) VALUES
(1, 'Ratna Sari', 'pemilik', '2019-03-01', 'aktif'),
(2, 'Siti Aminah', 'kasir', '2020-06-15', 'aktif'),
(3, 'Dewi Lestari', 'kasir', '2021-01-10', 'aktif'),
(4, 'Andi Pratama', 'kasir', '2021-08-01', 'aktif'),
(5, 'Rina Marlina', 'kasir', '2022-02-14', 'aktif'),
(6, 'Budi Santoso', 'kasir', '2022-09-05', 'aktif'),
(7, 'Wulan Puspita', 'kasir', '2023-04-11', 'aktif'),
(8, 'Joko Susilo', 'kasir', '2023-11-20', 'nonaktif'),
(9, 'Maya Anggraini', 'kasir', '2024-05-06', 'aktif'),
(10, 'Fitri Handayani', 'kasir', '2025-01-13', 'aktif');

-- --------------------------------------------------------

--
-- Table structure for table `pelanggan`
--

CREATE TABLE `pelanggan` (
  `id_pelanggan` int(10) UNSIGNED NOT NULL,
  `nama` varchar(80) NOT NULL,
  `telepon` varchar(20) DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `dibuat_pada` datetime NOT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pelanggan`
--

INSERT INTO `pelanggan` (`id_pelanggan`, `nama`, `telepon`, `alamat`, `dibuat_pada`, `status`) VALUES
(1, 'Ani Yuliana', '081234567801', 'Jl. Melati No. 5', '2025-01-05 08:30:00', 'aktif'),
(2, 'Rahmat Hidayat', '081234567802', 'Jl. Kenanga No. 12', '2025-01-18 10:15:00', 'aktif'),
(3, 'Sari Wulandari', '081234567803', 'Jl. Mawar No. 8', '2025-02-02 09:00:00', 'aktif'),
(4, 'Dedi Kurniawan', '081234567804', 'Jl. Anggrek No. 21', '2025-03-11 13:45:00', 'aktif'),
(5, 'Nia Ramadhani', '081234567805', 'Jl. Dahlia No. 3', '2025-04-07 16:20:00', 'aktif'),
(6, 'Hendra Gunawan', '081234567806', 'Jl. Cempaka No. 17', '2025-05-19 11:10:00', 'aktif'),
(7, 'Lina Kartika', '081234567807', 'Jl. Kamboja No. 9', '2025-07-23 14:35:00', 'aktif'),
(8, 'Tia Permatasari', '081234567808', 'Jl. Teratai No. 6', '2025-09-14 08:55:00', 'aktif'),
(9, 'Yusuf Maulana', '081234567809', 'Jl. Flamboyan No. 14', '2025-12-03 10:40:00', 'aktif'),
(10, 'Wati Suryani', '081234567810', 'Jl. Bougenville No. 2', '2026-02-16 15:05:00', 'nonaktif');

-- --------------------------------------------------------

--
-- Table structure for table `pemasok`
--

CREATE TABLE `pemasok` (
  `id_pemasok` int(10) UNSIGNED NOT NULL,
  `nama` varchar(80) NOT NULL,
  `telepon` varchar(20) DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pemasok`
--

INSERT INTO `pemasok` (`id_pemasok`, `nama`, `telepon`, `alamat`, `status`) VALUES
(1, 'PT Sumber Makmur', '0215550101', 'Jl. Industri Raya No. 10', 'aktif'),
(2, 'CV Aneka Jaya', '0215550102', 'Jl. Perdagangan No. 22', 'aktif'),
(3, 'UD Berkah Abadi', '0215550103', 'Jl. Pasar Baru No. 7', 'aktif'),
(4, 'PT Pangan Sejahtera', '0215550104', 'Jl. Raya Bogor KM 15', 'aktif'),
(5, 'CV Sinar Harapan', '0215550105', 'Jl. Gatot Subroto No. 31', 'aktif'),
(6, 'UD Makmur Sentosa', '0215550106', 'Jl. Kramat Jaya No. 4', 'aktif'),
(7, 'PT Sari Bumi', '0215550107', 'Jl. Lingkar Timur No. 18', 'aktif'),
(8, 'CV Rasa Nusantara', '0215550108', 'Jl. Niaga Raya No. 26', 'aktif'),
(9, 'UD Sumber Rejeki', '0215550109', 'Jl. Pasar Induk No. 11', 'aktif'),
(10, 'PT Mitra Dagang', '0215550110', 'Jl. Logistik No. 9', 'nonaktif');

-- --------------------------------------------------------

--
-- Table structure for table `pembayaran`
--

CREATE TABLE `pembayaran` (
  `id_pembayaran` int(10) UNSIGNED NOT NULL,
  `id_pesanan` int(10) UNSIGNED NOT NULL,
  `tanggal_bayar` datetime NOT NULL,
  `jumlah_bayar` decimal(12,2) NOT NULL,
  `metode` enum('tunai','transfer','qris') NOT NULL,
  `jenis_bayar` enum('uang_muka','cicilan','pelunasan') NOT NULL,
  `status_bayar` enum('tercatat','dibatalkan') NOT NULL DEFAULT 'tercatat',
  `nomor_referensi` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pembayaran`
--

INSERT INTO `pembayaran` (`id_pembayaran`, `id_pesanan`, `tanggal_bayar`, `jumlah_bayar`, `metode`, `jenis_bayar`, `status_bayar`, `nomor_referensi`) VALUES
(1, 1, '2025-02-10 09:20:00', 158500.00, 'tunai', 'pelunasan', 'tercatat', NULL),
(2, 2, '2025-03-15 10:10:00', 108000.00, 'tunai', 'pelunasan', 'tercatat', NULL),
(3, 3, '2025-08-20 13:45:00', 100000.00, 'transfer', 'uang_muka', 'tercatat', 'TRF-0820-001'),
(4, 3, '2025-09-05 09:30:00', 50000.00, 'transfer', 'cicilan', 'tercatat', 'TRF-0905-002'),
(5, 4, '2025-09-10 08:55:00', 50000.00, 'tunai', 'uang_muka', 'tercatat', NULL),
(6, 5, '2025-10-05 16:25:00', 63000.00, 'tunai', 'pelunasan', 'tercatat', NULL),
(7, 6, '2025-11-20 11:35:00', 100000.00, 'qris', 'uang_muka', 'tercatat', 'QR-1120-006'),
(8, 6, '2025-12-01 10:15:00', 40000.00, 'transfer', 'cicilan', 'tercatat', 'TRF-1201-008'),
(9, 7, '2025-12-15 14:15:00', 122500.00, 'tunai', 'pelunasan', 'tercatat', NULL),
(10, 8, '2026-01-10 09:50:00', 30000.00, 'transfer', 'uang_muka', 'tercatat', 'TRF-0110-010'),
(11, 9, '2026-03-10 15:30:00', 50000.00, 'qris', 'uang_muka', 'tercatat', 'QR-0310-011'),
(12, 9, '2026-04-10 14:00:00', 50000.00, 'transfer', 'cicilan', 'tercatat', 'TRF-0410-012'),
(13, 9, '2026-05-10 13:20:00', 50000.00, 'tunai', 'cicilan', 'tercatat', NULL),
(14, 10, '2026-05-15 10:05:00', 114500.00, 'qris', 'pelunasan', 'tercatat', 'QR-0515-014');

-- --------------------------------------------------------

--
-- Table structure for table `pesanan`
--

CREATE TABLE `pesanan` (
  `id_pesanan` int(10) UNSIGNED NOT NULL,
  `nomor_pesanan` varchar(25) NOT NULL,
  `id_pelanggan` int(10) UNSIGNED NOT NULL,
  `id_pegawai` int(10) UNSIGNED NOT NULL,
  `tanggal_pesanan` datetime NOT NULL,
  `tanggal_jatuh_tempo` date DEFAULT NULL,
  `status_pesanan` enum('baru','diproses','selesai','dibatalkan') NOT NULL DEFAULT 'baru',
  `status_pembayaran` enum('belum_bayar','uang_muka','dicicil','lunas') NOT NULL DEFAULT 'belum_bayar',
  `total_pesanan` decimal(12,2) NOT NULL DEFAULT 0.00,
  `catatan` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pesanan`
--

INSERT INTO `pesanan` (`id_pesanan`, `nomor_pesanan`, `id_pelanggan`, `id_pegawai`, `tanggal_pesanan`, `tanggal_jatuh_tempo`, `status_pesanan`, `status_pembayaran`, `total_pesanan`, `catatan`) VALUES
(1, 'TRX-20250210-001', 1, 2, '2025-02-10 09:15:00', NULL, 'selesai', 'lunas', 158500.00, 'Pembayaran tunai di muka'),
(2, 'TRX-20250315-002', 2, 3, '2025-03-15 10:05:00', NULL, 'selesai', 'lunas', 108000.00, 'Pembayaran tunai'),
(3, 'TRX-20250820-003', 3, 4, '2025-08-20 13:40:00', NULL, 'selesai', 'dicicil', 323000.00, 'Sisa pembayaran dicicil'),
(4, 'TRX-20250910-004', 4, 2, '2025-09-10 08:50:00', NULL, 'selesai', 'uang_muka', 141500.00, 'Uang muka untuk pesanan bulanan'),
(5, 'TRX-20251005-005', 5, 5, '2025-10-05 16:20:00', NULL, 'selesai', 'lunas', 63000.00, NULL),
(6, 'TRX-20251120-006', 6, 6, '2025-11-20 11:30:00', NULL, 'selesai', 'dicicil', 205000.00, 'Cicilan pertama dan kedua'),
(7, 'TRX-20251215-007', 7, 3, '2025-12-15 14:10:00', NULL, 'selesai', 'lunas', 122500.00, NULL),
(8, 'TRX-20260110-008', 8, 7, '2026-01-10 09:45:00', NULL, 'selesai', 'uang_muka', 118500.00, 'Pesanan diambil bertahap'),
(9, 'TRX-20260310-009', 9, 9, '2026-03-10 15:25:00', NULL, 'selesai', 'dicicil', 179500.00, 'Cicilan tiga kali'),
(10, 'TRX-20260515-010', 10, 10, '2026-05-15 10:00:00', NULL, 'selesai', 'lunas', 114500.00, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `produk`
--

CREATE TABLE `produk` (
  `id_produk` int(10) UNSIGNED NOT NULL,
  `kode_produk` varchar(15) NOT NULL,
  `nama_produk` varchar(100) NOT NULL,
  `satuan` enum('pcs','bungkus','botol','sachet','karung','kg','liter','pack','dus') NOT NULL,
  `stok` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `dibuat_pada` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `produk`
--

INSERT INTO `produk` (`id_produk`, `kode_produk`, `nama_produk`, `satuan`, `stok`, `status`, `dibuat_pada`) VALUES
(1, 'P001', 'Beras Premium 5 kg', 'karung', 18.00, 'aktif', '2025-01-02 07:00:00'),
(2, 'P002', 'Minyak Goreng 1 L', 'botol', 24.00, 'aktif', '2025-01-02 07:05:00'),
(3, 'P003', 'Gula Pasir 1 kg', 'kg', 35.50, 'aktif', '2025-01-02 07:10:00'),
(4, 'P004', 'Mi Instan Goreng', 'bungkus', 120.00, 'aktif', '2025-01-02 07:15:00'),
(5, 'P005', 'Telur Ayam', 'kg', 15.00, 'aktif', '2025-01-02 07:20:00'),
(6, 'P006', 'Kopi Bubuk Sachet', 'sachet', 90.00, 'aktif', '2025-01-02 07:25:00'),
(7, 'P007', 'Sabun Mandi', 'pcs', 48.00, 'aktif', '2025-01-02 07:30:00'),
(8, 'P008', 'Air Mineral 600 ml', 'botol', 72.00, 'aktif', '2025-01-02 07:35:00'),
(9, 'P009', 'Tepung Terigu 1 kg', 'kg', 28.00, 'aktif', '2025-01-02 07:40:00'),
(10, 'P010', 'Kecap Manis 275 ml', 'botol', 30.00, 'aktif', '2025-01-02 07:45:00');

-- --------------------------------------------------------

--
-- Table structure for table `produk_pemasok`
--

CREATE TABLE `produk_pemasok` (
  `id_produk` int(10) UNSIGNED NOT NULL,
  `id_pemasok` int(10) UNSIGNED NOT NULL,
  `harga_beli` decimal(12,2) NOT NULL,
  `tanggal_mulai` date NOT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `produk_pemasok`
--

INSERT INTO `produk_pemasok` (`id_produk`, `id_pemasok`, `harga_beli`, `tanggal_mulai`, `status`) VALUES
(1, 1, 60000.00, '2025-01-01', 'aktif'),
(1, 2, 61000.00, '2025-02-01', 'aktif'),
(2, 1, 16000.00, '2025-01-01', 'aktif'),
(2, 10, 16500.00, '2025-03-01', 'nonaktif'),
(3, 2, 14000.00, '2025-01-01', 'aktif'),
(4, 3, 3000.00, '2025-01-01', 'aktif'),
(5, 1, 26000.00, '2025-04-01', 'aktif'),
(5, 4, 25000.00, '2025-01-01', 'aktif'),
(6, 5, 1800.00, '2025-01-01', 'aktif'),
(7, 3, 3600.00, '2025-05-01', 'aktif'),
(7, 6, 3500.00, '2025-01-01', 'aktif'),
(8, 7, 2500.00, '2025-01-01', 'aktif'),
(9, 8, 11000.00, '2025-01-01', 'aktif'),
(10, 9, 8500.00, '2025-01-01', 'aktif');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `idx_detail_pesanan` (`id_pesanan`),
  ADD KEY `idx_detail_produk` (`id_produk`),
  ADD KEY `idx_detail_harga` (`id_harga`);

--
-- Indexes for table `harga_produk`
--
ALTER TABLE `harga_produk`
  ADD PRIMARY KEY (`id_harga`),
  ADD UNIQUE KEY `uq_harga_produk_mulai` (`id_produk`,`tanggal_mulai`),
  ADD KEY `idx_harga_produk_periode` (`id_produk`,`tanggal_berakhir`);

--
-- Indexes for table `pegawai`
--
ALTER TABLE `pegawai`
  ADD PRIMARY KEY (`id_pegawai`);

--
-- Indexes for table `pelanggan`
--
ALTER TABLE `pelanggan`
  ADD PRIMARY KEY (`id_pelanggan`);

--
-- Indexes for table `pemasok`
--
ALTER TABLE `pemasok`
  ADD PRIMARY KEY (`id_pemasok`);

--
-- Indexes for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`id_pembayaran`),
  ADD KEY `idx_pembayaran_pesanan` (`id_pesanan`),
  ADD KEY `idx_pembayaran_tanggal` (`tanggal_bayar`);

--
-- Indexes for table `pesanan`
--
ALTER TABLE `pesanan`
  ADD PRIMARY KEY (`id_pesanan`),
  ADD UNIQUE KEY `uq_pesanan_nomor` (`nomor_pesanan`),
  ADD KEY `idx_pesanan_pelanggan` (`id_pelanggan`),
  ADD KEY `idx_pesanan_pegawai` (`id_pegawai`),
  ADD KEY `idx_pesanan_tanggal` (`tanggal_pesanan`);

--
-- Indexes for table `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`id_produk`),
  ADD UNIQUE KEY `uq_produk_kode` (`kode_produk`);

--
-- Indexes for table `produk_pemasok`
--
ALTER TABLE `produk_pemasok`
  ADD PRIMARY KEY (`id_produk`,`id_pemasok`),
  ADD KEY `fk_produk_pemasok_pemasok` (`id_pemasok`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  MODIFY `id_detail` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `harga_produk`
--
ALTER TABLE `harga_produk`
  MODIFY `id_harga` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `pegawai`
--
ALTER TABLE `pegawai`
  MODIFY `id_pegawai` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `pelanggan`
--
ALTER TABLE `pelanggan`
  MODIFY `id_pelanggan` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `pemasok`
--
ALTER TABLE `pemasok`
  MODIFY `id_pemasok` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `pembayaran`
--
ALTER TABLE `pembayaran`
  MODIFY `id_pembayaran` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `pesanan`
--
ALTER TABLE `pesanan`
  MODIFY `id_pesanan` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `produk`
--
ALTER TABLE `produk`
  MODIFY `id_produk` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  ADD CONSTRAINT `fk_detail_pesanan_harga` FOREIGN KEY (`id_harga`) REFERENCES `harga_produk` (`id_harga`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_pesanan_pesanan` FOREIGN KEY (`id_pesanan`) REFERENCES `pesanan` (`id_pesanan`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_pesanan_produk` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id_produk`) ON UPDATE CASCADE;

--
-- Constraints for table `harga_produk`
--
ALTER TABLE `harga_produk`
  ADD CONSTRAINT `fk_harga_produk_produk` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id_produk`) ON UPDATE CASCADE;

--
-- Constraints for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD CONSTRAINT `fk_pembayaran_pesanan` FOREIGN KEY (`id_pesanan`) REFERENCES `pesanan` (`id_pesanan`) ON UPDATE CASCADE;

--
-- Constraints for table `pesanan`
--
ALTER TABLE `pesanan`
  ADD CONSTRAINT `fk_pesanan_pegawai` FOREIGN KEY (`id_pegawai`) REFERENCES `pegawai` (`id_pegawai`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pesanan_pelanggan` FOREIGN KEY (`id_pelanggan`) REFERENCES `pelanggan` (`id_pelanggan`) ON UPDATE CASCADE;

--
-- Constraints for table `produk_pemasok`
--
ALTER TABLE `produk_pemasok`
  ADD CONSTRAINT `fk_produk_pemasok_pemasok` FOREIGN KEY (`id_pemasok`) REFERENCES `pemasok` (`id_pemasok`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_produk_pemasok_produk` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id_produk`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

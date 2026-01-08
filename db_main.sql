-- phpMyAdmin SQL Dump
-- version 5.2.2deb1+deb13u1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 08, 2026 at 02:26 AM
-- Server version: 11.8.3-MariaDB-0+deb13u1 from Debian
-- PHP Version: 8.4.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_main`
--

-- --------------------------------------------------------

--
-- Table structure for table `ms_cabang`
--

CREATE TABLE `ms_cabang` (
  `kode_cabang` varchar(10) NOT NULL,
  `nama_cabang` varchar(100) DEFAULT NULL,
  `kode_kota` varchar(8) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ms_harga_harian`
--

CREATE TABLE `ms_harga_harian` (
  `kode_produk` varchar(12) NOT NULL,
  `tgl_berlaku` datetime NOT NULL,
  `kode_cabang` varchar(10) NOT NULL,
  `harga_berlaku_cabang` int(11) DEFAULT NULL,
  `modal_cabang` int(11) DEFAULT NULL,
  `biaya_cabang` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ms_karyawan`
--

CREATE TABLE `ms_karyawan` (
  `kode_cabang` varchar(10) DEFAULT NULL,
  `kode_karyawan` varchar(10) NOT NULL,
  `nama_depan` varchar(8) DEFAULT NULL,
  `nama_belakang` varchar(9) DEFAULT NULL,
  `jenis_kelamin` varchar(1) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ms_kategori`
--

CREATE TABLE `ms_kategori` (
  `kode_kategori` varchar(7) NOT NULL,
  `nama_kategori` varchar(17) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ms_kota`
--

CREATE TABLE `ms_kota` (
  `kode_kota` varchar(8) NOT NULL,
  `nama_kota` varchar(16) DEFAULT NULL,
  `kode_propinsi` varchar(3) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ms_produk`
--

CREATE TABLE `ms_produk` (
  `kode_item` varchar(7) DEFAULT NULL,
  `kode_produk` varchar(12) NOT NULL,
  `kode_kategori` varchar(7) DEFAULT NULL,
  `nama_produk` varchar(100) DEFAULT NULL,
  `unit` int(11) DEFAULT NULL,
  `kode_satuan` varchar(4) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ms_propinsi`
--

CREATE TABLE `ms_propinsi` (
  `kode_propinsi` varchar(3) NOT NULL,
  `nama_propinsi` varchar(25) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tr_penjualan`
--

CREATE TABLE `tr_penjualan` (
  `tgl_transaksi` datetime DEFAULT NULL,
  `kode_cabang` varchar(10) DEFAULT NULL,
  `kode_kasir` varchar(10) DEFAULT NULL,
  `kode_item` varchar(7) DEFAULT NULL,
  `kode_produk` varchar(12) DEFAULT NULL,
  `jumlah_pembelian` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ms_cabang`
--
ALTER TABLE `ms_cabang`
  ADD PRIMARY KEY (`kode_cabang`);

--
-- Indexes for table `ms_harga_harian`
--
ALTER TABLE `ms_harga_harian`
  ADD PRIMARY KEY (`kode_produk`,`tgl_berlaku`,`kode_cabang`);

--
-- Indexes for table `ms_karyawan`
--
ALTER TABLE `ms_karyawan`
  ADD PRIMARY KEY (`kode_karyawan`),
  ADD KEY `kode_cabang` (`kode_cabang`,`kode_karyawan`);

--
-- Indexes for table `ms_kategori`
--
ALTER TABLE `ms_kategori`
  ADD PRIMARY KEY (`kode_kategori`);

--
-- Indexes for table `ms_kota`
--
ALTER TABLE `ms_kota`
  ADD PRIMARY KEY (`kode_kota`);

--
-- Indexes for table `ms_produk`
--
ALTER TABLE `ms_produk`
  ADD PRIMARY KEY (`kode_produk`);

--
-- Indexes for table `ms_propinsi`
--
ALTER TABLE `ms_propinsi`
  ADD PRIMARY KEY (`kode_propinsi`);

--
-- Indexes for table `tr_penjualan`
--
ALTER TABLE `tr_penjualan`
  ADD KEY `tgl_transaksi` (`tgl_transaksi`,`kode_cabang`,`kode_produk`),
  ADD KEY `tgl_transaksi_idx` (`tgl_transaksi`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

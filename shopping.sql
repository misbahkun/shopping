-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Waktu pembuatan: 09 Okt 2023 pada 16.40
-- Versi server: 8.0.30
-- Versi PHP: 8.2.9

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `shopping`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbmeal`
--

CREATE TABLE `tbmeal` (
  `idmeal` int NOT NULL,
  `fnama` varchar(100) NOT NULL DEFAULT '',
  `fharga` decimal(19,4) DEFAULT '0.0000',
  `fcreatetime` datetime DEFAULT CURRENT_TIMESTAMP,
  `fmodiftime` datetime DEFAULT CURRENT_TIMESTAMP,
  `fcategory` varchar(45) DEFAULT '',
  `fdescription` varchar(255) DEFAULT '',
  `fmodal` decimal(19,4) DEFAULT '0.0000',
  `faktif` int DEFAULT '0',
  `fpic` mediumtext
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tbmeal`
--

INSERT INTO `tbmeal` (`idmeal`, `fnama`, `fharga`, `fcreatetime`, `fmodiftime`, `fcategory`, `fdescription`, `fmodal`, `faktif`, `fpic`) VALUES
(2, 'NASI GORENG', 17500.0000, '2023-10-04 15:15:59', '2023-10-04 15:15:59', 'NASI GORENG', 'NASI GORENG REMPAH', 0.0000, 1, 'laura-z32XV0TGSzc-unsplash.jpg'),
(3, 'ES TEH', 5000.0000, '2023-10-04 15:20:07', '2023-10-04 15:20:07', 'MINUMAN', 'ES TEH', 0.0000, 1, 'chi-chen-oBoELXgJR1w-unsplash.jpg'),
(4, 'ES TEH MANIS', 5000.0000, '2023-10-05 09:47:48', '2023-10-05 09:47:48', 'MINUMAN', 'TEH MANIS DINGIN DENGAN ES', 0.0000, 1, 'chi-chen-oBoELXgJR1w-unsplash.jpg');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbmeja`
--

CREATE TABLE `tbmeja` (
  `idmeja` int NOT NULL,
  `fnama` varchar(45) NOT NULL DEFAULT '',
  `faktif` int DEFAULT '0',
  `fcreatetime` datetime DEFAULT CURRENT_TIMESTAMP,
  `fmodiftime` datetime DEFAULT CURRENT_TIMESTAMP,
  `iduser` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tbmeja`
--

INSERT INTO `tbmeja` (`idmeja`, `fnama`, `faktif`, `fcreatetime`, `fmodiftime`, `iduser`) VALUES
(1, '01', 1, '2023-10-04 15:59:54', '2023-10-04 15:59:54', 0),
(2, '02', 1, '2023-10-04 16:00:08', '2023-10-04 16:00:08', 0),
(3, '03', 1, '2023-10-04 16:00:15', '2023-10-04 16:00:15', 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tborder`
--

CREATE TABLE `tborder` (
  `idorder` int NOT NULL,
  `fkodeorder` varchar(100) NOT NULL DEFAULT '',
  `ftgl` date DEFAULT NULL,
  `fnama` varchar(45) DEFAULT '',
  `idmeja` int DEFAULT '0',
  `iduser` int DEFAULT '0',
  `fcreatetime` datetime DEFAULT CURRENT_TIMESTAMP,
  `fmodiftime` datetime DEFAULT CURRENT_TIMESTAMP,
  `ftotal` decimal(19,4) DEFAULT '0.0000',
  `fdisc` decimal(19,4) DEFAULT '0.0000',
  `ftotbeforeppn` decimal(19,4) DEFAULT '0.0000',
  `fppn` decimal(19,4) DEFAULT '0.0000',
  `fpayment` decimal(19,4) DEFAULT '0.0000',
  `fsisa` decimal(19,4) DEFAULT '0.0000',
  `flunas` int DEFAULT '0',
  `fcarapay` varchar(100) DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tborder`
--

INSERT INTO `tborder` (`idorder`, `fkodeorder`, `ftgl`, `fnama`, `idmeja`, `iduser`, `fcreatetime`, `fmodiftime`, `ftotal`, `fdisc`, `ftotbeforeppn`, `fppn`, `fpayment`, `fsisa`, `flunas`, `fcarapay`) VALUES
(1, '2023MM04HHmmss', '2023-10-04', NULL, 3, NULL, '2023-10-04 16:25:40', '2023-10-04 16:25:40', 0.0000, 0.0000, 0.0000, 0.0000, 0.0000, 0.0000, 0, ''),
(2, '2023MM04HHmmss', '2023-10-04', 'AAB', 1, NULL, '2023-10-04 16:35:16', '2023-10-04 16:35:16', 0.0000, 0.0000, 0.0000, 0.0000, 0.0000, 0.0000, 0, ''),
(3, '2023mm04hhMMSS', '2023-10-04', '555', 3, NULL, '2023-10-04 16:42:50', '2023-10-04 16:42:50', 0.0000, 0.0000, 0.0000, 0.0000, 0.0000, 0.0000, 0, ''),
(4, '20231000164359', '2023-10-04', '555ee', 1, NULL, '2023-10-04 16:43:59', '2023-10-04 16:43:59', 0.0000, 0.0000, 0.0000, 0.0000, 0.0000, 0.0000, 0, ''),
(5, '20231005094804', '2023-10-05', 'GUN', 2, NULL, '2023-10-05 09:48:04', '2023-10-05 09:48:04', 0.0000, 0.0000, 0.0000, 0.0000, 0.0000, 0.0000, 0, '');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tborderdet`
--

CREATE TABLE `tborderdet` (
  `idorder` int NOT NULL DEFAULT '0',
  `idmeal` int DEFAULT '0',
  `fqty` int DEFAULT '0',
  `fharga` decimal(19,4) DEFAULT '0.0000',
  `fdisc` decimal(19,4) DEFAULT '0.0000',
  `fseq` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbuser`
--

CREATE TABLE `tbuser` (
  `iduser` int NOT NULL,
  `fnama` varchar(60) NOT NULL DEFAULT '',
  `fpass` varchar(100) DEFAULT '',
  `fjabatan` varchar(45) DEFAULT '',
  `fcreatetime` datetime DEFAULT CURRENT_TIMESTAMP,
  `fmodiftime` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `tbmeal`
--
ALTER TABLE `tbmeal`
  ADD PRIMARY KEY (`idmeal`);

--
-- Indeks untuk tabel `tbmeja`
--
ALTER TABLE `tbmeja`
  ADD PRIMARY KEY (`idmeja`);

--
-- Indeks untuk tabel `tborder`
--
ALTER TABLE `tborder`
  ADD PRIMARY KEY (`idorder`);

--
-- Indeks untuk tabel `tbuser`
--
ALTER TABLE `tbuser`
  ADD PRIMARY KEY (`iduser`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `tbmeal`
--
ALTER TABLE `tbmeal`
  MODIFY `idmeal` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `tbmeja`
--
ALTER TABLE `tbmeja`
  MODIFY `idmeja` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `tborder`
--
ALTER TABLE `tborder`
  MODIFY `idorder` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `tbuser`
--
ALTER TABLE `tbuser`
  MODIFY `iduser` int NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

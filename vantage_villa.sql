-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 05 Jan 2024 pada 15.14
-- Versi server: 10.4.22-MariaDB
-- Versi PHP: 8.1.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `vantage_villa`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_admin`
--

CREATE TABLE `tbl_admin` (
  `idAdmin` char(5) NOT NULL,
  `userName` varchar(10) DEFAULT NULL,
  `password` varchar(8) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `tbl_admin`
--

INSERT INTO `tbl_admin` (`idAdmin`, `userName`, `password`) VALUES
('1', 'admin', '12345'),
('2', 'admin', 'admin');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_cottage`
--

CREATE TABLE `tbl_cottage` (
  `idCottage` char(5) NOT NULL,
  `namaCottage` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `jumlahKamar` int(10) DEFAULT NULL,
  `deskripsi` varchar(200) CHARACTER SET latin1 DEFAULT NULL,
  `harga` int(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `tbl_cottage`
--

INSERT INTO `tbl_cottage` (`idCottage`, `namaCottage`, `jumlahKamar`, `deskripsi`, `harga`) VALUES
('CTG01', 'Wood Suite Room', 9, 'Fasilitas Wood Suite Room\r\n1. WiFi\r\n2. Coffee & Tea\r\n3. Water Heater, Shower, Shampoo & Soap\r\n4. Terrace\r\n5. Non Smoking Room\r\n6. TV, Full-Length Mirror, Bed-side Table, Bathroom', 650000),
('CTG02', 'Cluster Room Unit 1', 10, 'Fasilitas Cluster Room\r\n1. WiFi\r\n2. Coffee & Tea\r\n3. Water Heater, Shower, Shampoo & Soap\r\n4. Terrace\r\n5. Non Smoking Room\r\n6. TV, Full-Length Mirror, Bed-side Table, Bathroom', 550000),
('CTG03', 'Culture Suite Room', 9, 'Fasilitas Culture Suite Room\r\n1. WiFi\r\n2. Coffee & Tea\r\n3. Water Heater, Shower, Shampoo & Soap\r\n4. Terrace\r\n5. Non Smoking Room\r\n6. TV, Full-Length Mirror, Bed-side Table, Bathroom', 450000),
('CTG04', 'Matrix Room', 10, 'Fasilitas Matrix Room\r\n1. WiFi\r\n2. Coffee & Tea\r\n3. Water Heater, Shower, Shampoo & Soap\r\n4. Terrace\r\n5. Non Smoking Room\r\n6. TV, Full-Length Mirror, Bed-side Table, Bathroom', 350000),
('CTG05', 'Cluster Room Unit 2', 9, 'Fasilitas Cluster Room Unit 2\r\n1. WiFi\r\n2. Coffee & Tea\r\n3. Water Heater, Shower, Shampoo & Soap\r\n4. Terrace\r\n5. Non Smoking Room\r\n6. TV, Full-Length Mirror, Bed-side Table, Bathroom', 550000),
('CTG06', 'Country Suite Room', 10, 'Fasilitas Country Suite Room\r\n1. WiFi\r\n2. Coffee & Tea\r\n3. Water Heater, Shower, Shampoo & Soap\r\n4. Terrace\r\n5. Non Smoking Room\r\n6. TV, Full-Length Mirror, Bed-side Table, Bathroom', 650000);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_gambar`
--

CREATE TABLE `tbl_gambar` (
  `idGambar` char(5) NOT NULL,
  `gambar1` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `gambar2` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `gambar3` varchar(20) CHARACTER SET latin1 NOT NULL,
  `gambar4` varchar(20) CHARACTER SET latin1 NOT NULL,
  `idCottage` char(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `tbl_gambar`
--

INSERT INTO `tbl_gambar` (`idGambar`, `gambar1`, `gambar2`, `gambar3`, `gambar4`, `idCottage`) VALUES
('GB01', 'wood11.jpg', 'wood21.jpg', 'wood31.jpg', '', 'CTG01'),
('GB02', 'clust1.jpg', 'clust2.jpg', 'clust3.jpg', '', 'CTG02'),
('GB03', 'culture1.jpg', 'culture2.jpg', 'culture3.jpg', '', 'CTG03'),
('GB04', 'matrix1.jpg', 'matrix2.jpg', 'matrix3.jpg', '', 'CTG04'),
('GB05', 'cluster1.jpg', 'cluster2.jpg', 'cluster3.jpg', '', 'CTG05'),
('GB06', 'country1.jpg', 'country2.jpg', 'country3.jpg', '', 'CTG06');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_pembayaran`
--

CREATE TABLE `tbl_pembayaran` (
  `id_pembayaran` int(11) NOT NULL,
  `metode` varchar(255) NOT NULL,
  `pay_1` varchar(11) NOT NULL,
  `pay_2` varchar(11) NOT NULL,
  `pay_3` varchar(11) NOT NULL,
  `atas_nama` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `tbl_pembayaran`
--

INSERT INTO `tbl_pembayaran` (`id_pembayaran`, `metode`, `pay_1`, `pay_2`, `pay_3`, `atas_nama`) VALUES
(3, 'Transfer Bank', 'BNI', 'BCA', 'BRI', 'Cookiess'),
(4, 'Pembayaran Digital', 'Dana', 'OVO', 'ShopeePay', 'Cookiess');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_penyewa`
--

CREATE TABLE `tbl_penyewa` (
  `id_penyewa` int(11) NOT NULL,
  `NIK` char(16) NOT NULL,
  `namaPenyewa` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `alamat` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `email` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `no_telp` bigint(15) DEFAULT NULL,
  `tglCheckin` date DEFAULT NULL,
  `tglCheckout` date DEFAULT NULL,
  `idCottage` char(5) DEFAULT NULL,
  `status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `tbl_penyewa`
--

INSERT INTO `tbl_penyewa` (`id_penyewa`, `NIK`, `namaPenyewa`, `alamat`, `gender`, `email`, `no_telp`, `tglCheckin`, `tglCheckout`, `idCottage`, `status`) VALUES
(94, '3303015222230003', 'Rendy', 'Bandung', 'L', 'faizaaksara18@gmail.com', 8478878788, '2024-01-05', '2024-01-06', 'CTG03', 1),
(95, '3313018762030003', 'Selena', 'Jakarta', 'P', 'faizaaksara18@gmail.com', 89673603383, '2024-01-23', '2024-01-24', 'CTG05', 1),
(96, '3203015234230002', 'Zelina CIndy', 'Magelang', 'P', 'faizaaksara18@gmail.com', 81334678543, '2024-01-12', '2024-01-14', 'CTG01', 1),
(97, '3303015056730001', 'Dewi Novita', 'Yogyakarta', 'P', 'faizaaksara18@gmail.com', 82556765439, '2024-01-08', '2024-01-09', 'CTG02', 1),
(98, '3303018762030003', 'Guwon', 'Jakarta Selatan', 'L', 'faizaaksara18@gmail.com', 81429524154, '2024-01-12', '2024-01-14', 'CTG06', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_transaksi`
--

CREATE TABLE `tbl_transaksi` (
  `id_transaksi` int(11) NOT NULL,
  `metode` varchar(255) DEFAULT NULL,
  `bukti_pembayaran` varchar(255) DEFAULT NULL,
  `id_penyewa` int(11) DEFAULT NULL,
  `id_pembayaran` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `namaPenyewa` varchar(255) DEFAULT NULL,
  `tglCheckin` date DEFAULT NULL,
  `tglCheckout` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data untuk tabel `tbl_transaksi`
--

INSERT INTO `tbl_transaksi` (`id_transaksi`, `metode`, `bukti_pembayaran`, `id_penyewa`, `id_pembayaran`, `status`, `email`, `namaPenyewa`, `tglCheckin`, `tglCheckout`) VALUES
(56, 'Transfer Bank', 'signature.png', 46, 3, 2, 'zelinacindy40@gmail.com', 'kukis', '2023-12-27', '2023-12-29'),
(57, 'Transfer Bank', 'signature1.png', 47, 3, 2, 'zelinacindy40@gmail.com', 'kuki', '2023-12-27', '2023-12-28'),
(58, NULL, NULL, 48, NULL, NULL, NULL, NULL, NULL, NULL),
(59, 'Transfer Bank', 'signature2.png', 49, 3, 2, 'zelinacindy40@gmail.com', 'k', '2023-12-27', '2023-12-28'),
(60, 'Transfer Bank', 'signature3.png', 50, 3, 2, 'vantagevilla0@gmail.com', 'kuki', '2023-12-27', '2023-12-29'),
(61, 'Transfer Bank', 'signature4.png', 51, 3, 2, 'vantagevilla0@gmail.com', 'k', '2023-12-06', '2023-12-14'),
(62, NULL, NULL, 51, NULL, NULL, NULL, NULL, NULL, NULL),
(63, NULL, NULL, 51, NULL, NULL, NULL, NULL, NULL, NULL),
(64, NULL, NULL, 51, NULL, NULL, NULL, NULL, NULL, NULL),
(65, 'Transfer Bank', 'Ellipse_11.png', 68, 3, 2, 'nono@gmail.com', 'nnono', '2023-12-27', '2023-12-28'),
(66, NULL, NULL, 76, NULL, NULL, NULL, NULL, NULL, NULL),
(67, 'Transfer Bank', 'Ellipse_12.png', 77, 3, 2, 'moma@gmail.com', 'moma', '2023-12-26', '2023-12-27'),
(68, 'Transfer Bank', 'Ellipse_13.png', 80, 3, 2, 'norri@gmail.com', 'norri', '2023-12-26', '2023-12-27');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `tbl_admin`
--
ALTER TABLE `tbl_admin`
  ADD PRIMARY KEY (`idAdmin`);

--
-- Indeks untuk tabel `tbl_cottage`
--
ALTER TABLE `tbl_cottage`
  ADD PRIMARY KEY (`idCottage`);

--
-- Indeks untuk tabel `tbl_gambar`
--
ALTER TABLE `tbl_gambar`
  ADD PRIMARY KEY (`idGambar`),
  ADD KEY `idCottage` (`idCottage`);

--
-- Indeks untuk tabel `tbl_pembayaran`
--
ALTER TABLE `tbl_pembayaran`
  ADD PRIMARY KEY (`id_pembayaran`);

--
-- Indeks untuk tabel `tbl_penyewa`
--
ALTER TABLE `tbl_penyewa`
  ADD PRIMARY KEY (`id_penyewa`),
  ADD KEY `id_cottage` (`idCottage`);

--
-- Indeks untuk tabel `tbl_transaksi`
--
ALTER TABLE `tbl_transaksi`
  ADD PRIMARY KEY (`id_transaksi`),
  ADD KEY `id_penyewa` (`id_penyewa`),
  ADD KEY `id_pembayaran` (`id_pembayaran`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `tbl_pembayaran`
--
ALTER TABLE `tbl_pembayaran`
  MODIFY `id_pembayaran` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `tbl_penyewa`
--
ALTER TABLE `tbl_penyewa`
  MODIFY `id_penyewa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=99;

--
-- AUTO_INCREMENT untuk tabel `tbl_transaksi`
--
ALTER TABLE `tbl_transaksi`
  MODIFY `id_transaksi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `tbl_gambar`
--
ALTER TABLE `tbl_gambar`
  ADD CONSTRAINT `tbl_gambar_ibfk_1` FOREIGN KEY (`idCottage`) REFERENCES `tbl_cottage` (`idCottage`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tbl_penyewa`
--
ALTER TABLE `tbl_penyewa`
  ADD CONSTRAINT `tbl_penyewa_ibfk_1` FOREIGN KEY (`idCottage`) REFERENCES `tbl_cottage` (`idCottage`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

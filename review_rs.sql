-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 22 Okt 2025 pada 02.49
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `review_rs`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `rating` int(11) NOT NULL,
  `pesan` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `reviews`
--

INSERT INTO `reviews` (`id`, `nama`, `rating`, `pesan`, `created_at`) VALUES
(1, 'fajrin', 1, 'jelek', '2025-08-18 05:46:15'),
(2, 'fajrin', 5, 'bagus', '2025-08-18 05:46:25'),
(3, 'anu', 5, 'bagus', '2025-08-18 05:48:56'),
(4, 'fajrin', 5, 'mantap', '2025-08-18 05:52:13'),
(5, 'Amel', 3, 'Kurang ramah', '2025-08-18 05:54:21'),
(6, 'Amel', 3, 'Llll', '2025-08-18 05:57:04'),
(7, 'fajrin', 5, 'mantap', '2025-08-18 05:57:39'),
(8, 'Amel', 5, 'Lll', '2025-08-18 06:00:05'),
(9, 'Fajrin', 5, 'bagus', '2025-08-18 06:25:40'),
(10, 'bahaha', 5, 'kka', '2025-08-18 06:26:24'),
(11, 'Fajrin', 5, 'mantap', '2025-08-25 19:40:06'),
(12, 'aku', 5, 'aku', '2025-08-25 19:41:03'),
(13, 'fajr', 5, 'baik', '2025-08-25 19:42:29'),
(14, 'go', 5, 'anu', '2025-08-25 19:46:06'),
(15, 'Strawberry 250 Gram', 5, 'a', '2025-08-25 19:46:26'),
(16, 'gg', 1, 'asdf', '2025-08-25 19:47:49'),
(17, 'ahaha', 5, 'ow', '2025-08-25 19:49:43'),
(18, 'jkk', 5, 'wow', '2025-08-25 19:56:34'),
(19, 'it', 5, 'oy', '2025-08-25 19:56:58'),
(20, 'fajrin', 2, 'anu', '2025-10-22 00:43:05'),
(21, 'fajrin', 2, 'anu', '2025-10-22 00:43:05'),
(22, 'alexander', 5, 'bagus sekali', '2025-10-22 00:47:56');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','viewer') DEFAULT 'admin',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `created_at`) VALUES
(1, 'admin', '$2y$10$Jhx8k2Nkjf5Y2c8vh5sPBejI7SbuzZlH1zL8QwrfMwMTbJk7smZe.', 'admin', '2025-08-18 05:42:25');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Waktu pembuatan: 03 Des 2025 pada 03.38
-- Versi server: 8.4.3
-- Versi PHP: 8.3.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `obat_api`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `medicines`
--

CREATE TABLE `medicines` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` int DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `medicines`
--

INSERT INTO `medicines` (`id`, `name`, `description`, `price`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Paracetamol 500mg', 'Obat penurun demam dan pereda nyeri ringan.', 5000, 'http://10.0.2.2:8000/images/1764258695.jpg', '2025-11-27 02:19:54', '2025-11-27 08:51:36'),
(2, 'Amoxicillin', 'Antibiotik untuk infeksi bakteri.', 12000, 'https://via.placeholder.com/150', '2025-11-27 02:19:54', '2025-11-27 02:19:54'),
(3, 'Vitamin C IPI', 'Suplemen vitamin C harian.', 7500, 'https://via.placeholder.com/150', '2025-11-27 02:19:54', '2025-11-27 02:19:54'),
(4, 'Bodrex', 'Obat sakit kepala', 2000, NULL, '2025-11-27 07:02:43', '2025-11-27 07:02:43'),
(5, 'obat ganteng', 'buat obat kegantengan duniawi', 120000, 'http://10.0.2.2:8000/images/1764258664.jpg', '2025-11-27 08:51:04', '2025-11-27 08:51:04');

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_11_27_091217_create_medicines_table', 1),
(5, '2025_11_27_130149_create_personal_access_tokens_table', 2);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'auth_token', 'fac36ca5ea5bcdaa6a39620800f2097e74896d161d4487a5062d00feccd5b517', '[\"*\"]', '2025-11-27 07:02:42', NULL, '2025-11-27 06:17:32', '2025-11-27 07:02:42'),
(2, 'App\\Models\\User', 4, 'auth_token', 'a570a8fd145ef3c17310d854290bcb5cac715448fe8b2e6a4254f42887c270c6', '[\"*\"]', NULL, NULL, '2025-11-27 06:22:18', '2025-11-27 06:22:18'),
(3, 'App\\Models\\User', 1, 'auth_token', '2f344d7c79a250c36e1a358d270f861a22e376dd45e9ec09dc2f8779d6d299af', '[\"*\"]', NULL, NULL, '2025-11-27 07:31:49', '2025-11-27 07:31:49'),
(4, 'App\\Models\\User', 5, 'auth_token', '89f370708e1323499470110d4e3847f8dd24d0c00275f2e19f0a05c988fcb052', '[\"*\"]', NULL, NULL, '2025-11-27 08:02:06', '2025-11-27 08:02:06'),
(5, 'App\\Models\\User', 5, 'auth_token', 'f6fa589027fdd46ad7190c9454ffdf25c6f7c7811988ef731a171f35ed5fa29a', '[\"*\"]', NULL, NULL, '2025-11-27 08:03:28', '2025-11-27 08:03:28'),
(6, 'App\\Models\\User', 1, 'auth_token', '9c6eaa860e11a0dda5766a2d2b26aae384432dd709592ff2789f636807044021', '[\"*\"]', NULL, NULL, '2025-11-27 08:09:02', '2025-11-27 08:09:02'),
(7, 'App\\Models\\User', 4, 'auth_token', '54fcb650296d2958382d02f2377b820d3456de1a888843324e522dc823587baa', '[\"*\"]', NULL, NULL, '2025-11-27 08:33:26', '2025-11-27 08:33:26'),
(8, 'App\\Models\\User', 4, 'auth_token', 'bdb7d5d34b5ab6d3b30752817ce7f288353c8be873a803337c639910b88a725a', '[\"*\"]', NULL, NULL, '2025-11-27 08:47:21', '2025-11-27 08:47:21'),
(9, 'App\\Models\\User', 1, 'auth_token', '40d0663aa1644f9652edd2bd8b0abaf01678f5a01999bc29a45f145f4ace81b7', '[\"*\"]', '2025-11-27 08:51:35', NULL, '2025-11-27 08:47:54', '2025-11-27 08:51:35'),
(10, 'App\\Models\\User', 1, 'auth_token', 'cc1c7446bed3eb67db411f2dd7535d9976aa4303011e34e45d3aed37e4085372', '[\"*\"]', NULL, NULL, '2025-11-27 08:56:17', '2025-11-27 08:56:17'),
(11, 'App\\Models\\User', 1, 'auth_token', 'afa44290f0d952ef2507a7073e73697d0eb19a49acd79993446986bd95596823', '[\"*\"]', NULL, NULL, '2025-11-27 09:09:54', '2025-11-27 09:09:54'),
(12, 'App\\Models\\User', 1, 'auth_token', '91cae40e3dda08f57586c5d244e045a29f9fe1ba25909574a4c20ff9d15f413e', '[\"*\"]', NULL, NULL, '2025-11-27 09:21:51', '2025-11-27 09:21:51'),
(13, 'App\\Models\\User', 4, 'auth_token', 'f69b2badb89e538c735d17d6a86341d408ccee263bc99f01d7cada8b4813f0ae', '[\"*\"]', NULL, NULL, '2025-11-27 09:24:20', '2025-11-27 09:24:20'),
(14, 'App\\Models\\User', 4, 'auth_token', '9f96cd50fe3a991ebeba48881ad0e161481d502986b6ffa640ef1dfb76020711', '[\"*\"]', NULL, NULL, '2025-11-27 09:33:49', '2025-11-27 09:33:49'),
(15, 'App\\Models\\User', 4, 'auth_token', '1df08a54d87da202412d8082f7bd756ee8e42635cb13db6958a696870488df7f', '[\"*\"]', NULL, NULL, '2025-11-27 09:53:09', '2025-11-27 09:53:09');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('fwJGjMaggROx9SWI56V2bS6DTaDfKDTR3vcqgbK9', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1UwS3lHcUlJRWpkU2VXQm5oN0FIekVuSUtaYUlTRnpETTlJajNZYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1764253147);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','user') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin Apotek', 'admin@gmail.com', NULL, '$2y$12$UvWn1O7LFVKY9bKEFb/ao.d5uYqFfMIdUQS3wn/0Q.IX2CmPoqF/.', 'admin', NULL, '2025-11-27 02:19:54', '2025-11-27 02:19:54'),
(2, 'Budi Santoso', 'user@gmail.com', NULL, '$2y$12$VryHjkUKdEAyPH2WZUSCWeMplNr7LOg4BgG46FwEXNbhzDR6Hk5nq', 'user', NULL, '2025-11-27 02:19:54', '2025-11-27 02:19:54'),
(4, 'josep', 'josep@gmail.com', NULL, '$2y$12$yA6B/K7MnFn5J/d/G2.7HOw3dswIL2P1Xj.AHjVqCj1l5Rvrj3F.O', 'user', NULL, '2025-11-27 06:22:18', '2025-11-27 06:22:18'),
(5, 'Kumis', 'kumismenawan@gmail.com', NULL, '$2y$12$9msldxF.6yRN/9orNT7XS.PAUKuJE2ogHtrrojuEjHTokwynW1Q1m', 'user', NULL, '2025-11-27 08:02:06', '2025-11-27 08:02:06');

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `medicines`
--
ALTER TABLE `medicines`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `medicines`
--
ALTER TABLE `medicines`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

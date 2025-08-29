-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 10/06/2025 às 15:49
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `laravel_feiragreens`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel_cache_-122@a|127.0.0.1', 'i:5;', 1748385024),
('laravel_cache_-122@a|127.0.0.1:timer', 'i:1748385024;', 1748385024),
('laravel_cache_a@a.dropdatabase|127.0.0.1', 'i:1;', 1748385704),
('laravel_cache_a@a.dropdatabase|127.0.0.1:timer', 'i:1748385704;', 1748385704),
('laravel_cache_dcdsc@rg|127.0.0.1', 'i:1;', 1748473143),
('laravel_cache_dcdsc@rg|127.0.0.1:timer', 'i:1748473143;', 1748473143),
('laravel_cache_dfbfbfb@efef|127.0.0.1', 'i:1;', 1748385907),
('laravel_cache_dfbfbfb@efef|127.0.0.1:timer', 'i:1748385907;', 1748385907),
('laravel_cache_dvcdsvc@fdfd|127.0.0.1', 'i:1;', 1748473121),
('laravel_cache_dvcdsvc@fdfd|127.0.0.1:timer', 'i:1748473121;', 1748473121),
('laravel_cache_gabrielpenteado70@gmail.com|127.0.0.1', 'i:1;', 1748264195),
('laravel_cache_gabrielpenteado70@gmail.com|127.0.0.1:timer', 'i:1748264195;', 1748264195),
('laravel_cache_gabrielpenteadvddsvdsvds@gmail.com|127.0.0.1', 'i:5;', 1748489082),
('laravel_cache_gabrielpenteadvddsvdsvds@gmail.com|127.0.0.1:timer', 'i:1748489082;', 1748489082),
('laravel_cache_gdfgr@gvffd|127.0.0.1', 'i:1;', 1748473183),
('laravel_cache_gdfgr@gvffd|127.0.0.1:timer', 'i:1748473183;', 1748473183),
('laravel_cache_sdvdv@dssdc|127.0.0.1', 'i:1;', 1748473045),
('laravel_cache_sdvdv@dssdc|127.0.0.1:timer', 'i:1748473045;', 1748473045),
('laravel_cache_vdsvdv@ddwd|127.0.0.1', 'i:1;', 1748470785),
('laravel_cache_vdsvdv@ddwd|127.0.0.1:timer', 'i:1748470785;', 1748470785);

-- --------------------------------------------------------

--
-- Estrutura para tabela `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_05_10_024509_create_produtos_table', 1),
(5, '2025_05_11_083324_create_telescope_entries_table', 1),
(6, '2025_05_15_171301_add_image_to_users_table', 1),
(7, '2025_06_01_000000_add_user_id_to_produtos_table', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos`
--

CREATE TABLE `produtos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `nome` varchar(255) NOT NULL,
  `preco` decimal(8,2) NOT NULL,
  `categoria` varchar(255) NOT NULL,
  `imagem` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `produtos`
--

INSERT INTO `produtos` (`id`, `user_id`, `nome`, `preco`, `categoria`, `imagem`, `created_at`, `updated_at`) VALUES
(36, 1, 'Abacaxi', 12.99, 'Frutas', '1748306873_julien-pianetti-Cr9hZrpC1Oc-unsplash.jpg', '2025-05-27 02:46:52', '2025-05-27 03:47:53'),
(37, 1, 'Laranja', 0.50, 'Frutas', '1748306892_xiaolong-wong-nibgG33H0F8-unsplash.jpg', '2025-05-27 02:53:50', '2025-05-27 03:48:12'),
(39, 1, 'Figo', 5.00, 'Frutas', '1748310608_tijana-drndarski-HVmNcqo_P2A-unsplash.jpg', '2025-05-27 03:08:41', '2025-05-27 04:50:08'),
(40, 1, 'Banana', 4.00, 'Frutas', '1748308115_banana-nanica.png', '2025-05-27 03:09:07', '2025-05-27 04:08:35'),
(41, 1, 'Morango', 15.00, 'Frutas', '1748308184_morango-saiba-qual-e-a-sua-importancia-para-a-sua-saude-image (1).jpg', '2025-05-27 03:10:09', '2025-05-27 04:09:44'),
(42, 1, 'Alface', 1.99, 'Verduras', '1748307066_gabriel-mihalcea-5MU_4hPl67Y-unsplash.jpg', '2025-05-27 03:16:00', '2025-05-27 03:51:06'),
(46, 1, 'Tomate', 6.00, 'Hortaliças', '1748307125_leilani-angel-d2aZ2MJBSeU-unsplash.jpg', '2025-05-27 03:30:50', '2025-05-27 03:52:05'),
(48, 1, 'Pimentão', 6.99, 'Verduras', '1748311088_Acelga (1).webp', '2025-05-27 03:39:26', '2025-05-27 04:58:08'),
(49, 1, 'Batata', 6.00, 'Legumes', '1748307949_Batata-Especial-1kg.png', '2025-05-27 03:40:22', '2025-05-27 04:05:49'),
(50, 1, 'Pimentão verde', 5.00, 'Legumes', '1748307724_tiry-nelson-gono-3N_znw90QlU-unsplash.jpg', '2025-05-27 03:40:57', '2025-05-27 04:02:04'),
(51, 1, 'Abóbora', 3.50, 'Legumes', '1748307268_personalgraphic-com-CC6X_13kuFQ-unsplash.jpg', '2025-05-27 03:42:00', '2025-05-27 03:54:28'),
(52, 1, 'Beterraba', 2.99, 'Legumes', '1748307986_beterraba---caixa-de-20kg-pmg262fswo.webp', '2025-05-27 03:42:54', '2025-05-27 04:06:26'),
(53, 1, 'Rabanete', 7.99, 'Legumes', '1748307390_jo-lanta-_v8-VaFTWro-unsplash.jpg', '2025-05-27 03:44:14', '2025-05-27 03:56:30'),
(54, 1, 'Pão caseiro', 15.00, 'Outros', '1748306704_joanna-stolowicz-y7x_TQO5XP0-unsplash.jpg', '2025-05-27 03:45:04', '2025-05-27 03:45:04'),
(55, 1, 'Bolacha caseira', 23.00, 'Outros', '1748306746_glen-carrie-Xcn2Yztj0W8-unsplash.jpg', '2025-05-27 03:45:46', '2025-05-27 03:45:46'),
(56, 1, 'Queijo artesanal', 69.00, 'Outros', '1748307448_alexander-maasch-KaK2jp8ie8s-unsplash.jpg', '2025-05-27 03:57:28', '2025-05-27 03:57:28'),
(57, 1, 'Geleia artesanal', 21.00, 'Outros', '1748307491_loa-kon-txwBEnKG9oM-unsplash.jpg', '2025-05-27 03:58:11', '2025-05-27 03:58:11'),
(58, 1, 'Mel de abelha', 36.00, 'Outros', '1748307573_kateryna-hliznitsova-xkS7uc6TN3c-unsplash.jpg', '2025-05-27 03:59:33', '2025-05-27 03:59:33'),
(59, 1, 'Pimentão', 4.00, 'Hortaliças', '1748311041_1748307175_ekaterina-grosheva-m7bSlagiFLw-unsplash.jpg', '2025-05-27 04:34:45', '2025-05-27 04:58:25'),
(60, 1, 'Chicória', 5.99, 'Verduras', '1748309930_CHICORIA.webp', '2025-05-27 04:38:50', '2025-05-27 04:38:50');

-- --------------------------------------------------------

--
-- Estrutura para tabela `telescope_entries`
--

CREATE TABLE `telescope_entries` (
  `sequence` bigint(20) UNSIGNED NOT NULL,
  `uuid` char(36) NOT NULL,
  `batch_id` char(36) NOT NULL,
  `family_hash` varchar(255) DEFAULT NULL,
  `should_display_on_index` tinyint(1) NOT NULL DEFAULT 1,
  `type` varchar(20) NOT NULL,
  `content` longtext NOT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `telescope_entries_tags`
--

CREATE TABLE `telescope_entries_tags` (
  `entry_uuid` char(36) NOT NULL,
  `tag` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `telescope_monitoring`
--

CREATE TABLE `telescope_monitoring` (
  `tag` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `image`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Gabriel Penteado', 'gabrielpentead@gmail.com', '1749562996_WhatsApp Image 2025-05-29 at 11.33.40 (1).jpeg', NULL, '$2y$12$lYQgH2C5tnudjQoWAyuxf.4OMCU4uBIDIVmSnGi.eVoLECPTaQ81m', NULL, '2025-06-01 21:57:37', '2025-06-10 16:43:16');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Índices de tabela `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Índices de tabela `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Índices de tabela `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Índices de tabela `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `produtos`
--
ALTER TABLE `produtos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `produtos_user_id_foreign` (`user_id`);

--
-- Índices de tabela `telescope_entries`
--
ALTER TABLE `telescope_entries`
  ADD PRIMARY KEY (`sequence`),
  ADD UNIQUE KEY `telescope_entries_uuid_unique` (`uuid`),
  ADD KEY `telescope_entries_batch_id_index` (`batch_id`),
  ADD KEY `telescope_entries_family_hash_index` (`family_hash`),
  ADD KEY `telescope_entries_created_at_index` (`created_at`),
  ADD KEY `telescope_entries_type_should_display_on_index_index` (`type`,`should_display_on_index`);

--
-- Índices de tabela `telescope_entries_tags`
--
ALTER TABLE `telescope_entries_tags`
  ADD PRIMARY KEY (`entry_uuid`,`tag`),
  ADD KEY `telescope_entries_tags_tag_index` (`tag`);

--
-- Índices de tabela `telescope_monitoring`
--
ALTER TABLE `telescope_monitoring`
  ADD PRIMARY KEY (`tag`);

--
-- Índices de tabela `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `produtos`
--
ALTER TABLE `produtos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT de tabela `telescope_entries`
--
ALTER TABLE `telescope_entries`
  MODIFY `sequence` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `telescope_entries_tags`
--
ALTER TABLE `telescope_entries_tags`
  ADD CONSTRAINT `telescope_entries_tags_entry_uuid_foreign` FOREIGN KEY (`entry_uuid`) REFERENCES `telescope_entries` (`uuid`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

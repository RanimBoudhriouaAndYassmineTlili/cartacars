-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mar. 05 mai 2026 à 17:04
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `luxury_cars`
--

-- --------------------------------------------------------

--
-- Structure de la table `cars`
--

CREATE TABLE `cars` (
  `id` int(11) NOT NULL,
  `brand` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  `price` decimal(12,2) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `availability` enum('available','reserved','sold') NOT NULL DEFAULT 'available',
  `category` enum('standard','luxury') NOT NULL DEFAULT 'luxury',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `cars`
--

INSERT INTO `cars` (`id`, `brand`, `model`, `price`, `image`, `description`, `availability`, `category`, `created_at`) VALUES
(1, 'Ferrari', 'SF90 Stradale', 450000.00, 'assets/images/ferrari.jpg', 'Supercar hybride de luxe.', 'available', 'luxury', '2026-05-05 10:17:19'),
(2, 'Bugatti', 'Chiron', 3000000.00, 'assets/images/bugatti.jpg', 'Hypercar très puissante.', 'available', 'luxury', '2026-05-05 10:17:19'),
(3, 'Porsche', '911 Carrera 4S', 160000.00, 'assets/images/porsche.jpg', 'Sportive élégante.', 'available', 'standard', '2026-05-05 10:17:19');

-- --------------------------------------------------------

--
-- Structure de la table `contacts`
--

CREATE TABLE `contacts` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `showroom` varchar(100) DEFAULT NULL,
  `date_contact` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `contacts`
--

INSERT INTO `contacts` (`id`, `nom`, `email`, `showroom`, `date_contact`, `created_at`) VALUES
(1, '', '', '', '0000-00-00', '2026-05-05 12:28:03'),
(2, '', '', '', '0000-00-00', '2026-05-05 12:28:28');

-- --------------------------------------------------------

--
-- Structure de la table `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telephone` varchar(30) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `date_envoi` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `messages`
--

INSERT INTO `messages` (`id`, `nom`, `email`, `telephone`, `message`, `date_envoi`) VALUES
(2, 'Test Codex', 'codex@test.com', '+216 00 000 000', 'Message de test pour verifier que le formulaire contact arrive dans la base.', '2026-05-05 12:37:15'),
(3, 'Test Luxury', 'luxurycontact@test.com', '+216 22 222 222', 'Voiture souhaitee : Rolls-Royce Ghost\n\nJe veux avoir plus d informations sur cette voiture.', '2026-05-05 13:45:30'),
(4, 'nani boudhrioua', 'dsi@commune-tunis.tn', '25489478', 'Voiture souhaitee : Cupra Formentor\n\nje veux qu\'elle ait le meilleur moteur', '2026-05-05 13:49:42');

-- --------------------------------------------------------

--
-- Structure de la table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `order_type` enum('quote','purchase') NOT NULL DEFAULT 'purchase',
  `source` varchar(50) DEFAULT NULL,
  `car_name` varchar(150) NOT NULL,
  `base_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `color` varchar(100) DEFAULT NULL,
  `interior` varchar(100) DEFAULT NULL,
  `wheels` varchar(100) DEFAULT NULL,
  `audio` varchar(100) DEFAULT NULL,
  `options` text DEFAULT NULL,
  `nom` varchar(100) NOT NULL,
  `prenom` varchar(100) NOT NULL,
  `telephone` varchar(30) NOT NULL,
  `email` varchar(150) NOT NULL,
  `message` text DEFAULT NULL,
  `status` enum('pending','confirmed','cancelled') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `orders`
--

INSERT INTO `orders` (`id`, `order_type`, `source`, `car_name`, `base_price`, `total_price`, `color`, `interior`, `wheels`, `audio`, `options`, `nom`, `prenom`, `telephone`, `email`, `message`, `status`, `created_at`) VALUES
(1, 'purchase', 'supercars', 'Ferrari SF90 Stradale', 625000.00, 633000.00, 'Noir Onyx', 'Cuir Pleine Fleur', 'Standard', 'Audio Standard', '', 'Test', 'Achat', '+216 11 111 111', 'achat@test.com', 'Test achat en ligne', 'pending', '2026-05-05 12:52:09'),
(2, 'purchase', 'luxury', 'Aston Martin DB11', 5200000.00, 5219500.00, 'Rouge Sang', 'Alcantara', 'Standard', 'Bose Surround', 'Sièges massants', 'Bouazizi', 'Karim', '+21626198196', 'yassminet225@gmail.com', NULL, 'pending', '2026-05-05 12:56:33');

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('user','admin') NOT NULL DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `created_at`) VALUES
(1, 'yassmine ', 'test@test.com', '$2y$10$sxGGRFQEuQZBUJDoeOL4wu6tZnNNPTCnmIrjH3NyRJmQVWkO/UFoK', '', '2026-05-05 10:31:56');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `cars`
--
ALTER TABLE `cars`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `cars`
--
ALTER TABLE `cars`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

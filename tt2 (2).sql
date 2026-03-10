-- phpMyAdmin SQL Dump
-- version 5.0.2
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mar. 10 mars 2026 à 04:30
-- Version du serveur :  10.4.11-MariaDB
-- Version de PHP : 7.4.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `tt2`
--

-- --------------------------------------------------------

--
-- Structure de la table `reponses`
--

CREATE TABLE `reponses` (
  `id_reponse` int(11) NOT NULL,
  `contenu` varchar(250) DEFAULT NULL,
  `nom_question` varchar(250) NOT NULL,
  `id_user` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `reponses`
--

INSERT INTO `reponses` (`id_reponse`, `contenu`, `nom_question`, `id_user`) VALUES
(567, 'Je cherche à réparer', 'À la maison, si une chaise en bois est cassée, que fais-tu ?', 47),
(568, 'Fabriquer des jouets avec des boîtes de conserve ou du carton', 'Qu\'est-ce que tu préfères faire pendant ton temps libre ?', 47),
(569, 'Je préfère faire des problèmes de mathématiques difficiles sur mon cahier', 'Aimes-tu aider tes parents à calculer la monnaie du marché ?', 47),
(570, 'Je demande de l\'aide', 'Si on t\'offre un moteur de jouet qui ne marche plus, tu... ?', 47),
(571, 'Une règle graduée, une équerre et un compas', 'Quel objet aimerais-tu avoir dans ton sac ?', 47),
(572, 'Non, je préfère jouer dehors ou lire', 'Aimes-tu prendre soin des vêtements ou cuisiner ?', 47),
(573, 'Comment on a posé les briques et le ciment', 'Si tu vois un beau bâtiment, qu\'est-ce qui t\'intéresse ?', 47),
(574, 'Non, je préfère faire des schémas ou travailler avec mes mains', 'Est-ce que tu es patient pour recopier des longs textes ?', 47),
(575, 'Oui, j\'aimerais apprendre à saisir des documents', 'Aimes-tu manipuler les téléphones et les ordinateurs ?', 47),
(576, 'J\'aime dessiner les étapes de la croissance dans mon cahier', 'Quand tu plantes une graine, que fais-tu ?', 47);

-- --------------------------------------------------------

--
-- Structure de la table `resultats_orientation`
--

CREATE TABLE `resultats_orientation` (
  `id` int(11) NOT NULL,
  `id_user` int(11) DEFAULT NULL,
  `serie` varchar(255) DEFAULT NULL,
  `pourcentage` int(11) DEFAULT NULL,
  `debouches` text DEFAULT NULL,
  `date_generation` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Structure de la table `user`
--

CREATE TABLE `user` (
  `id_user` int(11) NOT NULL,
  `nom` varchar(200) NOT NULL,
  `prenom` varchar(200) DEFAULT NULL,
  `niveau` varchar(250) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `user`
--

INSERT INTO `user` (`id_user`, `nom`, `prenom`, `niveau`) VALUES
(38, 'Fouini Dev King', 'PRO', 'CAP'),
(43, 'gjjjjjjjjjj', 'gjgj', 'BEPC'),
(44, 'ezf', 'fd', 'CEP'),
(45, 'tryyyy', 'yt', 'CAP'),
(46, 'tr', 'y\'\'tre', 'CAP'),
(47, 'Le dev ', 'King', 'CEP');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `reponses`
--
ALTER TABLE `reponses`
  ADD PRIMARY KEY (`id_reponse`),
  ADD KEY `id_user` (`id_user`);

--
-- Index pour la table `resultats_orientation`
--
ALTER TABLE `resultats_orientation`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_user` (`id_user`);

--
-- Index pour la table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `reponses`
--
ALTER TABLE `reponses`
  MODIFY `id_reponse` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=577;

--
-- AUTO_INCREMENT pour la table `resultats_orientation`
--
ALTER TABLE `resultats_orientation`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT pour la table `user`
--
ALTER TABLE `user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `resultats_orientation`
--
ALTER TABLE `resultats_orientation`
  ADD CONSTRAINT `resultats_orientation_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

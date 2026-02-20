-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : ven. 04 avr. 2025 à 15:18
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `jumia_db`
--

-- --------------------------------------------------------

--
-- Structure de la table `produits`
--

CREATE TABLE `produits` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `prix` varchar(100) NOT NULL,
  `disponibilite` varchar(255) NOT NULL,
  `stock` varchar(100) NOT NULL,
  `date_scraping` datetime NOT NULL,
  `categorie` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `produits`
--

INSERT INTO `produits` (`id`, `nom`, `prix`, `disponibilite`, `stock`, `date_scraping`, `categorie`) VALUES
(1, 'GUEETON Clé USB - 128GB - 3D Embossé - Noir', '2,998 FCFA', 'En stock', '14', '2025-04-04 15:05:17', 'informatique'),
(2, 'GUEETON Clé USB - 128 GB + Adaptateur OTG 2 En 1 - Gris', '3,250 FCFA', 'En stock', '25', '2025-04-04 15:05:17', 'informatique'),
(3, 'GUEETON Mini Souris Sans Fil Rechargeable 2.4G - Argent', '1,600 FCFA', 'En stock', '4', '2025-04-04 15:05:17', 'informatique'),
(4, 'GUEETON Souris Sans Fil Rechargeable 2.4G', '1,780 FCFA', 'En stock', '12', '2025-04-04 15:05:17', 'informatique'),
(5, 'Jiyue Clé Usb 256 Go Micro Usb Type-C', '4,080 FCFA', 'En stock', '11', '2025-04-04 15:05:17', 'informatique'),
(6, 'GUEETON 128 Go OTG USB Flash Drive Adaptateur Type C 1 Set De 3 Unités', '4,386 FCFA', 'En stock', '22', '2025-04-04 15:05:17', 'informatique'),
(7, 'Support Téléphonique Portable Pour Ordinateur Portable Deux En Un 3 In 1 Noir', '2,650 FCFA', 'En stock', '50', '2025-04-04 15:05:17', 'informatique'),
(8, 'GUEETON Métal Support Pour Ordinateur Portable En', '2,120 FCFA', 'En stock', '47', '2025-04-04 15:05:17', 'informatique'),
(9, 'Canon PIXMA G3410 - Imprimante Jet D\'Encre Multifonction - Noir', '81,000 FCFA', 'En stock', '11', '2025-04-04 15:05:17', 'informatique'),
(10, 'Eaget Eaget-Clé USB Flash-3.0-Drive 128Go', '2,650 FCFA', 'En stock', '19', '2025-04-04 15:05:17', 'informatique'),
(11, 'Souris Sans Fil Rechargeable LED 2.4G', '1,690 FCFA', 'En stock', '11', '2025-04-04 15:05:17', 'informatique'),
(12, 'GUEETON Clé USB - OTG 128 Go - Micro USB Type C - Noir', '3,133 FCFA', 'En stock', '40', '2025-04-04 15:05:17', 'informatique'),
(13, 'Kaspersky Plus 2024 4 Postes - 4 PC - 1 An - (Anciennement Internet Security)', '14,100 FCFA', 'En stock', '44', '2025-04-04 15:05:17', 'informatique'),
(14, 'Souris Bluetooth Sans Fil Rechargeable - 2.4Ghz - Noir', '1,900 FCFA', 'En stock', '7', '2025-04-04 15:05:17', 'informatique'),
(15, 'Clé USB - 128GB - Argent', '3,090 FCFA', 'En stock', '30', '2025-04-04 15:05:17', 'informatique'),
(16, 'Casque Bluetooth P9 Sans Fil - Compatible Avec IOS Et Android - Noir', '3,350 FCFA', 'En stock', '26', '2025-04-04 15:05:17', 'informatique'),
(17, 'Répéteur WiFi Sans Fil - 300Mbps 2,4 GHz - Blanc', '7,200 FCFA', 'En stock', '50', '2025-04-04 15:05:17', 'informatique'),
(18, 'Clé USB OTG - 128GB - Violet', '2,960 FCFA', 'En stock', '40', '2025-04-04 15:05:17', 'informatique'),
(19, 'Lenovo - Ideapad 1 -Dualcore -   8 Go / 256 Go SSD - Windows 11 - Windows 11 - Garantie 12 Mois', '159,900 FCFA', 'En stock', '43', '2025-04-04 15:05:17', 'informatique'),
(20, 'Canon IMPRIMANTE JET D\'ENCRE CANON PIXMA G3410/3416 - WiFi -12000 PAGES En Noir Et 7000 PAGES En COU', '81,000 FCFA', 'En stock', '21', '2025-04-04 15:05:17', 'informatique'),
(21, 'Canon Imprimante Jet D\'encre Pixma G3410 - WiFi', '81,000 FCFA', 'En stock', '41', '2025-04-04 15:05:17', 'informatique'),
(22, 'Agapeon Plastique Support D\'ordinateur Réglable - 21,5 Pouces à 10 Vitesses', '748 FCFA', 'En stock', '9', '2025-04-04 15:05:17', 'informatique'),
(23, 'GUEETON Clé USB 64GB Metal étanche 3D Embossé', '2,190 FCFA', 'En stock', '22', '2025-04-04 15:05:17', 'informatique'),
(24, 'Lenovo PC V15 IGL- IGL - Dual Core - Ecran 15.6\" - 4 GB RAM / 1000 GB  - WINDOWS 10', '145,500 FCFA', 'En stock', '47', '2025-04-04 15:05:17', 'informatique'),
(25, 'Casque Bluetooth P9 Sans Fil - Compatible Avec IOS Et Android - Blanc', '3,180 FCFA', 'En stock', '33', '2025-04-04 15:05:17', 'informatique'),
(26, 'VIC Clés USB3.0 Métal 128GB Clé USB Portable Clé USB Étanche Mémoire USB Flash Disk', '2,950 FCFA', 'En stock', '9', '2025-04-04 15:05:17', 'informatique'),
(27, 'Agapeon Support D\'ordinateur En Plastique Réglable De 21,5 Pouces à 10 Vitesses', '808 FCFA', 'En stock', '30', '2025-04-04 15:05:17', 'informatique'),
(28, 'Agapeon Clé USB OTG 64 Go 2 En 1 Et Cadeaux', '2,295 FCFA', 'En stock', '28', '2025-04-04 15:05:17', 'informatique'),
(29, 'Jiyue Clé Usb 128 Go Micro Usb Type-C', '3,100 FCFA', 'En stock', '19', '2025-04-04 15:05:17', 'informatique'),
(30, 'Support Pour Ordinateur Portable En Métal Et Plastique - Noir', '2,190 FCFA', 'En stock', '29', '2025-04-04 15:05:17', 'informatique'),
(31, 'Kit Recharge D\'Encre 4 Couleurs 100ml - Noir/Rouge/Jaune/Bleu - Pour Canon G2410', '6,500 FCFA', 'En stock', '47', '2025-04-04 15:05:17', 'informatique'),
(32, 'Correcteur De Postures Ajustable - Noir', '1,980 FCFA', 'En stock', '16', '2025-04-04 15:05:17', 'informatique'),
(33, 'Canon Imprimante  -All In One - PIXMA -MG2540S - Copy - Scan - Imprime - Noir', '27,500 FCFA', 'En stock', '9', '2025-04-04 15:05:17', 'informatique'),
(34, 'GUEETON Support D\'ordinateur Portable - Noir', '1,545 FCFA', 'En stock', '28', '2025-04-04 15:05:17', 'informatique'),
(35, 'GUEETON Support Pour Ordinateur Portable En Métal - Argent', '2,250 FCFA', 'En stock', '42', '2025-04-04 15:05:17', 'informatique'),
(36, 'GUEETON Support Pour Ordinateur Portable - Gris', '1,910 FCFA', 'En stock', '2', '2025-04-04 15:05:17', 'informatique'),
(37, 'Toshiba Disque Dur Externe 500 GO USB 3.0', '12,500 FCFA', 'En stock', '39', '2025-04-04 15:05:17', 'informatique'),
(38, 'Eaget Eaget-Clé USB Flash-3.0-Drive 64Go', '2,499 FCFA', 'En stock', '32', '2025-04-04 15:05:17', 'informatique'),
(39, 'Mini Ventilateur Portatif Jaune', '1,990 FCFA', 'En stock', '30', '2025-04-04 15:05:17', 'informatique'),
(40, 'Disque Dur Mobile 500G', '10,500 FCFA', 'En stock', '14', '2025-04-04 15:05:17', 'informatique'),
(41, 'GUEETON Clé USB - 128GB - 3D Embossé - Noir', '2,998 FCFA', 'En stock', '30', '2025-04-04 15:05:17', 'informatique'),
(42, 'GUEETON Clé USB - 128 GB + Adaptateur OTG 2 En 1 - Gris', '3,250 FCFA', 'En stock', '45', '2025-04-04 15:05:17', 'informatique'),
(43, 'GUEETON Mini Souris Sans Fil Rechargeable 2.4G - Argent', '1,600 FCFA', 'En stock', '9', '2025-04-04 15:05:17', 'informatique'),
(44, 'GUEETON Souris Sans Fil Rechargeable 2.4G', '1,780 FCFA', 'En stock', '33', '2025-04-04 15:05:17', 'informatique'),
(45, 'Jiyue Clé Usb 256 Go Micro Usb Type-C', '4,080 FCFA', 'En stock', '42', '2025-04-04 15:05:17', 'informatique'),
(46, 'GUEETON 128 Go OTG USB Flash Drive Adaptateur Type C 1 Set De 3 Unités', '4,386 FCFA', 'En stock', '30', '2025-04-04 15:05:17', 'informatique'),
(47, 'Support Téléphonique Portable Pour Ordinateur Portable Deux En Un 3 In 1 Noir', '2,650 FCFA', 'En stock', '1', '2025-04-04 15:05:17', 'informatique'),
(48, 'GUEETON Métal Support Pour Ordinateur Portable En', '2,120 FCFA', 'En stock', '38', '2025-04-04 15:05:17', 'informatique'),
(49, 'Canon PIXMA G3410 - Imprimante Jet D\'Encre Multifonction - Noir', '81,000 FCFA', 'En stock', '18', '2025-04-04 15:05:17', 'informatique'),
(50, 'Eaget Eaget-Clé USB Flash-3.0-Drive 128Go', '2,650 FCFA', 'En stock', '7', '2025-04-04 15:05:17', 'informatique'),
(51, 'Souris Sans Fil Rechargeable LED 2.4G', '1,690 FCFA', 'En stock', '3', '2025-04-04 15:05:17', 'informatique'),
(52, 'GUEETON Clé USB - OTG 128 Go - Micro USB Type C - Noir', '3,133 FCFA', 'En stock', '37', '2025-04-04 15:05:17', 'informatique'),
(53, 'Kaspersky Plus 2024 4 Postes - 4 PC - 1 An - (Anciennement Internet Security)', '14,100 FCFA', 'En stock', '42', '2025-04-04 15:05:17', 'informatique'),
(54, 'Souris Bluetooth Sans Fil Rechargeable - 2.4Ghz - Noir', '1,900 FCFA', 'En stock', '29', '2025-04-04 15:05:17', 'informatique'),
(55, 'Clé USB - 128GB - Argent', '3,090 FCFA', 'En stock', '44', '2025-04-04 15:05:17', 'informatique'),
(56, 'Casque Bluetooth P9 Sans Fil - Compatible Avec IOS Et Android - Noir', '3,350 FCFA', 'En stock', '45', '2025-04-04 15:05:17', 'informatique'),
(57, 'Répéteur WiFi Sans Fil - 300Mbps 2,4 GHz - Blanc', '7,200 FCFA', 'En stock', '10', '2025-04-04 15:05:17', 'informatique'),
(58, 'Clé USB OTG - 128GB - Violet', '2,960 FCFA', 'En stock', '39', '2025-04-04 15:05:17', 'informatique'),
(59, 'Lenovo - Ideapad 1 -Dualcore -   8 Go / 256 Go SSD - Windows 11 - Windows 11 - Garantie 12 Mois', '159,900 FCFA', 'En stock', '38', '2025-04-04 15:05:17', 'informatique'),
(60, 'Canon IMPRIMANTE JET D\'ENCRE CANON PIXMA G3410/3416 - WiFi -12000 PAGES En Noir Et 7000 PAGES En COU', '81,000 FCFA', 'En stock', '27', '2025-04-04 15:05:17', 'informatique'),
(61, 'Canon Imprimante Jet D\'encre Pixma G3410 - WiFi', '81,000 FCFA', 'En stock', '14', '2025-04-04 15:05:17', 'informatique'),
(62, 'Agapeon Plastique Support D\'ordinateur Réglable - 21,5 Pouces à 10 Vitesses', '748 FCFA', 'En stock', '48', '2025-04-04 15:05:17', 'informatique'),
(63, 'GUEETON Clé USB 64GB Metal étanche 3D Embossé', '2,190 FCFA', 'En stock', '44', '2025-04-04 15:05:17', 'informatique'),
(64, 'Lenovo PC V15 IGL- IGL - Dual Core - Ecran 15.6\" - 4 GB RAM / 1000 GB  - WINDOWS 10', '145,500 FCFA', 'En stock', '47', '2025-04-04 15:05:17', 'informatique'),
(65, 'Casque Bluetooth P9 Sans Fil - Compatible Avec IOS Et Android - Blanc', '3,180 FCFA', 'En stock', '4', '2025-04-04 15:05:17', 'informatique'),
(66, 'VIC Clés USB3.0 Métal 128GB Clé USB Portable Clé USB Étanche Mémoire USB Flash Disk', '2,950 FCFA', 'En stock', '26', '2025-04-04 15:05:17', 'informatique'),
(67, 'Agapeon Support D\'ordinateur En Plastique Réglable De 21,5 Pouces à 10 Vitesses', '808 FCFA', 'En stock', '2', '2025-04-04 15:05:17', 'informatique'),
(68, 'Agapeon Clé USB OTG 64 Go 2 En 1 Et Cadeaux', '2,295 FCFA', 'En stock', '31', '2025-04-04 15:05:17', 'informatique'),
(69, 'Jiyue Clé Usb 128 Go Micro Usb Type-C', '3,100 FCFA', 'En stock', '38', '2025-04-04 15:05:17', 'informatique'),
(70, 'Support Pour Ordinateur Portable En Métal Et Plastique - Noir', '2,190 FCFA', 'En stock', '42', '2025-04-04 15:05:17', 'informatique'),
(71, 'Kit Recharge D\'Encre 4 Couleurs 100ml - Noir/Rouge/Jaune/Bleu - Pour Canon G2410', '6,500 FCFA', 'En stock', '45', '2025-04-04 15:05:17', 'informatique'),
(72, 'Correcteur De Postures Ajustable - Noir', '1,980 FCFA', 'En stock', '20', '2025-04-04 15:05:17', 'informatique'),
(73, 'Canon Imprimante  -All In One - PIXMA -MG2540S - Copy - Scan - Imprime - Noir', '27,500 FCFA', 'En stock', '21', '2025-04-04 15:05:17', 'informatique'),
(74, 'GUEETON Support D\'ordinateur Portable - Noir', '1,545 FCFA', 'En stock', '19', '2025-04-04 15:05:17', 'informatique'),
(75, 'GUEETON Support Pour Ordinateur Portable En Métal - Argent', '2,250 FCFA', 'En stock', '20', '2025-04-04 15:05:17', 'informatique'),
(76, 'GUEETON Support Pour Ordinateur Portable - Gris', '1,910 FCFA', 'En stock', '4', '2025-04-04 15:05:17', 'informatique'),
(77, 'Toshiba Disque Dur Externe 500 GO USB 3.0', '12,500 FCFA', 'En stock', '50', '2025-04-04 15:05:17', 'informatique'),
(78, 'Eaget Eaget-Clé USB Flash-3.0-Drive 64Go', '2,499 FCFA', 'En stock', '42', '2025-04-04 15:05:17', 'informatique'),
(79, 'Mini Ventilateur Portatif Jaune', '1,990 FCFA', 'En stock', '22', '2025-04-04 15:05:17', 'informatique'),
(80, 'Disque Dur Mobile 500G', '10,500 FCFA', 'En stock', '17', '2025-04-04 15:05:17', 'informatique'),
(81, 'GUEETON Clé USB - 128GB - 3D Embossé - Noir', '2,998 FCFA', 'En stock', '41', '2025-04-04 15:05:17', 'informatique'),
(82, 'GUEETON Clé USB - 128 GB + Adaptateur OTG 2 En 1 - Gris', '3,250 FCFA', 'En stock', '20', '2025-04-04 15:05:17', 'informatique'),
(83, 'GUEETON Mini Souris Sans Fil Rechargeable 2.4G - Argent', '1,600 FCFA', 'En stock', '25', '2025-04-04 15:05:17', 'informatique'),
(84, 'GUEETON Souris Sans Fil Rechargeable 2.4G', '1,780 FCFA', 'En stock', '20', '2025-04-04 15:05:17', 'informatique'),
(85, 'Jiyue Clé Usb 256 Go Micro Usb Type-C', '4,080 FCFA', 'En stock', '33', '2025-04-04 15:05:17', 'informatique'),
(86, 'GUEETON 128 Go OTG USB Flash Drive Adaptateur Type C 1 Set De 3 Unités', '4,386 FCFA', 'En stock', '2', '2025-04-04 15:05:17', 'informatique'),
(87, 'Support Téléphonique Portable Pour Ordinateur Portable Deux En Un 3 In 1 Noir', '2,650 FCFA', 'En stock', '31', '2025-04-04 15:05:17', 'informatique'),
(88, 'GUEETON Métal Support Pour Ordinateur Portable En', '2,120 FCFA', 'En stock', '3', '2025-04-04 15:05:17', 'informatique'),
(89, 'Canon PIXMA G3410 - Imprimante Jet D\'Encre Multifonction - Noir', '81,000 FCFA', 'En stock', '41', '2025-04-04 15:05:17', 'informatique'),
(90, 'Eaget Eaget-Clé USB Flash-3.0-Drive 128Go', '2,650 FCFA', 'En stock', '50', '2025-04-04 15:05:17', 'informatique'),
(91, 'Souris Sans Fil Rechargeable LED 2.4G', '1,690 FCFA', 'En stock', '4', '2025-04-04 15:05:17', 'informatique'),
(92, 'GUEETON Clé USB - OTG 128 Go - Micro USB Type C - Noir', '3,133 FCFA', 'En stock', '29', '2025-04-04 15:05:17', 'informatique'),
(93, 'Kaspersky Plus 2024 4 Postes - 4 PC - 1 An - (Anciennement Internet Security)', '14,100 FCFA', 'En stock', '20', '2025-04-04 15:05:17', 'informatique'),
(94, 'Souris Bluetooth Sans Fil Rechargeable - 2.4Ghz - Noir', '1,900 FCFA', 'En stock', '8', '2025-04-04 15:05:17', 'informatique'),
(95, 'Clé USB - 128GB - Argent', '3,090 FCFA', 'En stock', '21', '2025-04-04 15:05:17', 'informatique'),
(96, 'Casque Bluetooth P9 Sans Fil - Compatible Avec IOS Et Android - Noir', '3,350 FCFA', 'En stock', '25', '2025-04-04 15:05:17', 'informatique'),
(97, 'Répéteur WiFi Sans Fil - 300Mbps 2,4 GHz - Blanc', '7,200 FCFA', 'En stock', '20', '2025-04-04 15:05:17', 'informatique'),
(98, 'Clé USB OTG - 128GB - Violet', '2,960 FCFA', 'En stock', '14', '2025-04-04 15:05:17', 'informatique'),
(99, 'Lenovo - Ideapad 1 -Dualcore -   8 Go / 256 Go SSD - Windows 11 - Windows 11 - Garantie 12 Mois', '159,900 FCFA', 'En stock', '18', '2025-04-04 15:05:17', 'informatique'),
(100, 'Canon IMPRIMANTE JET D\'ENCRE CANON PIXMA G3410/3416 - WiFi -12000 PAGES En Noir Et 7000 PAGES En COU', '81,000 FCFA', 'En stock', '43', '2025-04-04 15:05:17', 'informatique'),
(101, 'Canon Imprimante Jet D\'encre Pixma G3410 - WiFi', '81,000 FCFA', 'En stock', '4', '2025-04-04 15:05:17', 'informatique'),
(102, 'Agapeon Plastique Support D\'ordinateur Réglable - 21,5 Pouces à 10 Vitesses', '748 FCFA', 'En stock', '34', '2025-04-04 15:05:17', 'informatique'),
(103, 'GUEETON Clé USB 64GB Metal étanche 3D Embossé', '2,190 FCFA', 'En stock', '30', '2025-04-04 15:05:17', 'informatique'),
(104, 'Lenovo PC V15 IGL- IGL - Dual Core - Ecran 15.6\" - 4 GB RAM / 1000 GB  - WINDOWS 10', '145,500 FCFA', 'En stock', '12', '2025-04-04 15:05:17', 'informatique'),
(105, 'Casque Bluetooth P9 Sans Fil - Compatible Avec IOS Et Android - Blanc', '3,180 FCFA', 'En stock', '29', '2025-04-04 15:05:17', 'informatique'),
(106, 'VIC Clés USB3.0 Métal 128GB Clé USB Portable Clé USB Étanche Mémoire USB Flash Disk', '2,950 FCFA', 'En stock', '28', '2025-04-04 15:05:17', 'informatique'),
(107, 'Agapeon Support D\'ordinateur En Plastique Réglable De 21,5 Pouces à 10 Vitesses', '808 FCFA', 'En stock', '35', '2025-04-04 15:05:17', 'informatique'),
(108, 'Agapeon Clé USB OTG 64 Go 2 En 1 Et Cadeaux', '2,295 FCFA', 'En stock', '12', '2025-04-04 15:05:17', 'informatique'),
(109, 'Jiyue Clé Usb 128 Go Micro Usb Type-C', '3,100 FCFA', 'En stock', '26', '2025-04-04 15:05:17', 'informatique'),
(110, 'Support Pour Ordinateur Portable En Métal Et Plastique - Noir', '2,190 FCFA', 'En stock', '16', '2025-04-04 15:05:17', 'informatique'),
(111, 'Kit Recharge D\'Encre 4 Couleurs 100ml - Noir/Rouge/Jaune/Bleu - Pour Canon G2410', '6,500 FCFA', 'En stock', '15', '2025-04-04 15:05:17', 'informatique'),
(112, 'Correcteur De Postures Ajustable - Noir', '1,980 FCFA', 'En stock', '26', '2025-04-04 15:05:17', 'informatique'),
(113, 'Canon Imprimante  -All In One - PIXMA -MG2540S - Copy - Scan - Imprime - Noir', '27,500 FCFA', 'En stock', '34', '2025-04-04 15:05:17', 'informatique'),
(114, 'GUEETON Support D\'ordinateur Portable - Noir', '1,545 FCFA', 'En stock', '47', '2025-04-04 15:05:17', 'informatique'),
(115, 'GUEETON Support Pour Ordinateur Portable En Métal - Argent', '2,250 FCFA', 'En stock', '47', '2025-04-04 15:05:17', 'informatique'),
(116, 'GUEETON Support Pour Ordinateur Portable - Gris', '1,910 FCFA', 'En stock', '20', '2025-04-04 15:05:17', 'informatique'),
(117, 'Toshiba Disque Dur Externe 500 GO USB 3.0', '12,500 FCFA', 'En stock', '8', '2025-04-04 15:05:17', 'informatique'),
(118, 'Eaget Eaget-Clé USB Flash-3.0-Drive 64Go', '2,499 FCFA', 'En stock', '36', '2025-04-04 15:05:17', 'informatique'),
(119, 'Mini Ventilateur Portatif Jaune', '1,990 FCFA', 'En stock', '47', '2025-04-04 15:05:17', 'informatique'),
(120, 'Disque Dur Mobile 500G', '10,500 FCFA', 'En stock', '5', '2025-04-04 15:05:17', 'informatique'),
(121, 'GUEETON Clé USB - 128GB - 3D Embossé - Noir', '2,998 FCFA', 'En stock', '34', '2025-04-04 15:05:17', 'informatique'),
(122, 'GUEETON Clé USB - 128 GB + Adaptateur OTG 2 En 1 - Gris', '3,250 FCFA', 'En stock', '16', '2025-04-04 15:05:17', 'informatique'),
(123, 'GUEETON Mini Souris Sans Fil Rechargeable 2.4G - Argent', '1,600 FCFA', 'En stock', '17', '2025-04-04 15:05:17', 'informatique'),
(124, 'GUEETON Souris Sans Fil Rechargeable 2.4G', '1,780 FCFA', 'En stock', '11', '2025-04-04 15:05:17', 'informatique'),
(125, 'Jiyue Clé Usb 256 Go Micro Usb Type-C', '4,080 FCFA', 'En stock', '38', '2025-04-04 15:05:17', 'informatique'),
(126, 'GUEETON 128 Go OTG USB Flash Drive Adaptateur Type C 1 Set De 3 Unités', '4,386 FCFA', 'En stock', '25', '2025-04-04 15:05:17', 'informatique'),
(127, 'Support Téléphonique Portable Pour Ordinateur Portable Deux En Un 3 In 1 Noir', '2,650 FCFA', 'En stock', '24', '2025-04-04 15:05:17', 'informatique'),
(128, 'GUEETON Métal Support Pour Ordinateur Portable En', '2,120 FCFA', 'En stock', '22', '2025-04-04 15:05:17', 'informatique'),
(129, 'Canon PIXMA G3410 - Imprimante Jet D\'Encre Multifonction - Noir', '81,000 FCFA', 'En stock', '50', '2025-04-04 15:05:17', 'informatique'),
(130, 'Eaget Eaget-Clé USB Flash-3.0-Drive 128Go', '2,650 FCFA', 'En stock', '48', '2025-04-04 15:05:17', 'informatique'),
(131, 'Souris Sans Fil Rechargeable LED 2.4G', '1,690 FCFA', 'En stock', '2', '2025-04-04 15:05:17', 'informatique'),
(132, 'GUEETON Clé USB - OTG 128 Go - Micro USB Type C - Noir', '3,133 FCFA', 'En stock', '2', '2025-04-04 15:05:17', 'informatique'),
(133, 'Kaspersky Plus 2024 4 Postes - 4 PC - 1 An - (Anciennement Internet Security)', '14,100 FCFA', 'En stock', '46', '2025-04-04 15:05:17', 'informatique'),
(134, 'Souris Bluetooth Sans Fil Rechargeable - 2.4Ghz - Noir', '1,900 FCFA', 'En stock', '48', '2025-04-04 15:05:17', 'informatique'),
(135, 'Clé USB - 128GB - Argent', '3,090 FCFA', 'En stock', '48', '2025-04-04 15:05:17', 'informatique'),
(136, 'Casque Bluetooth P9 Sans Fil - Compatible Avec IOS Et Android - Noir', '3,350 FCFA', 'En stock', '1', '2025-04-04 15:05:17', 'informatique'),
(137, 'Répéteur WiFi Sans Fil - 300Mbps 2,4 GHz - Blanc', '7,200 FCFA', 'En stock', '3', '2025-04-04 15:05:17', 'informatique'),
(138, 'Clé USB OTG - 128GB - Violet', '2,960 FCFA', 'En stock', '34', '2025-04-04 15:05:17', 'informatique'),
(139, 'Lenovo - Ideapad 1 -Dualcore -   8 Go / 256 Go SSD - Windows 11 - Windows 11 - Garantie 12 Mois', '159,900 FCFA', 'En stock', '31', '2025-04-04 15:05:17', 'informatique'),
(140, 'Canon IMPRIMANTE JET D\'ENCRE CANON PIXMA G3410/3416 - WiFi -12000 PAGES En Noir Et 7000 PAGES En COU', '81,000 FCFA', 'En stock', '25', '2025-04-04 15:05:17', 'informatique'),
(141, 'Canon Imprimante Jet D\'encre Pixma G3410 - WiFi', '81,000 FCFA', 'En stock', '41', '2025-04-04 15:05:17', 'informatique'),
(142, 'Agapeon Plastique Support D\'ordinateur Réglable - 21,5 Pouces à 10 Vitesses', '748 FCFA', 'En stock', '14', '2025-04-04 15:05:17', 'informatique'),
(143, 'GUEETON Clé USB 64GB Metal étanche 3D Embossé', '2,190 FCFA', 'En stock', '40', '2025-04-04 15:05:17', 'informatique'),
(144, 'Lenovo PC V15 IGL- IGL - Dual Core - Ecran 15.6\" - 4 GB RAM / 1000 GB  - WINDOWS 10', '145,500 FCFA', 'En stock', '37', '2025-04-04 15:05:17', 'informatique'),
(145, 'Casque Bluetooth P9 Sans Fil - Compatible Avec IOS Et Android - Blanc', '3,180 FCFA', 'En stock', '46', '2025-04-04 15:05:17', 'informatique'),
(146, 'VIC Clés USB3.0 Métal 128GB Clé USB Portable Clé USB Étanche Mémoire USB Flash Disk', '2,950 FCFA', 'En stock', '12', '2025-04-04 15:05:17', 'informatique'),
(147, 'Agapeon Support D\'ordinateur En Plastique Réglable De 21,5 Pouces à 10 Vitesses', '808 FCFA', 'En stock', '18', '2025-04-04 15:05:17', 'informatique'),
(148, 'Agapeon Clé USB OTG 64 Go 2 En 1 Et Cadeaux', '2,295 FCFA', 'En stock', '43', '2025-04-04 15:05:17', 'informatique'),
(149, 'Jiyue Clé Usb 128 Go Micro Usb Type-C', '3,100 FCFA', 'En stock', '33', '2025-04-04 15:05:17', 'informatique'),
(150, 'Support Pour Ordinateur Portable En Métal Et Plastique - Noir', '2,190 FCFA', 'En stock', '20', '2025-04-04 15:05:17', 'informatique'),
(151, 'Kit Recharge D\'Encre 4 Couleurs 100ml - Noir/Rouge/Jaune/Bleu - Pour Canon G2410', '6,500 FCFA', 'En stock', '9', '2025-04-04 15:05:17', 'informatique'),
(152, 'Correcteur De Postures Ajustable - Noir', '1,980 FCFA', 'En stock', '10', '2025-04-04 15:05:17', 'informatique'),
(153, 'Canon Imprimante  -All In One - PIXMA -MG2540S - Copy - Scan - Imprime - Noir', '27,500 FCFA', 'En stock', '24', '2025-04-04 15:05:17', 'informatique'),
(154, 'GUEETON Support D\'ordinateur Portable - Noir', '1,545 FCFA', 'En stock', '25', '2025-04-04 15:05:17', 'informatique'),
(155, 'GUEETON Support Pour Ordinateur Portable En Métal - Argent', '2,250 FCFA', 'En stock', '27', '2025-04-04 15:05:17', 'informatique'),
(156, 'GUEETON Support Pour Ordinateur Portable - Gris', '1,910 FCFA', 'En stock', '21', '2025-04-04 15:05:17', 'informatique'),
(157, 'Toshiba Disque Dur Externe 500 GO USB 3.0', '12,500 FCFA', 'En stock', '4', '2025-04-04 15:05:17', 'informatique'),
(158, 'Eaget Eaget-Clé USB Flash-3.0-Drive 64Go', '2,499 FCFA', 'En stock', '34', '2025-04-04 15:05:17', 'informatique'),
(159, 'Mini Ventilateur Portatif Jaune', '1,990 FCFA', 'En stock', '45', '2025-04-04 15:05:17', 'informatique'),
(160, 'Disque Dur Mobile 500G', '10,500 FCFA', 'En stock', '2', '2025-04-04 15:05:17', 'informatique'),
(161, 'GUEETON Clé USB - 128GB - 3D Embossé - Noir', '2,998 FCFA', 'En stock', '15', '2025-04-04 15:05:17', 'informatique'),
(162, 'GUEETON Clé USB - 128 GB + Adaptateur OTG 2 En 1 - Gris', '3,250 FCFA', 'En stock', '44', '2025-04-04 15:05:17', 'informatique'),
(163, 'GUEETON Mini Souris Sans Fil Rechargeable 2.4G - Argent', '1,600 FCFA', 'En stock', '21', '2025-04-04 15:05:17', 'informatique'),
(164, 'GUEETON Souris Sans Fil Rechargeable 2.4G', '1,780 FCFA', 'En stock', '45', '2025-04-04 15:05:17', 'informatique'),
(165, 'Jiyue Clé Usb 256 Go Micro Usb Type-C', '4,080 FCFA', 'En stock', '11', '2025-04-04 15:05:17', 'informatique'),
(166, 'GUEETON 128 Go OTG USB Flash Drive Adaptateur Type C 1 Set De 3 Unités', '4,386 FCFA', 'En stock', '7', '2025-04-04 15:05:17', 'informatique'),
(167, 'Support Téléphonique Portable Pour Ordinateur Portable Deux En Un 3 In 1 Noir', '2,650 FCFA', 'En stock', '47', '2025-04-04 15:05:17', 'informatique'),
(168, 'GUEETON Métal Support Pour Ordinateur Portable En', '2,120 FCFA', 'En stock', '7', '2025-04-04 15:05:17', 'informatique'),
(169, 'Canon PIXMA G3410 - Imprimante Jet D\'Encre Multifonction - Noir', '81,000 FCFA', 'En stock', '12', '2025-04-04 15:05:17', 'informatique'),
(170, 'Eaget Eaget-Clé USB Flash-3.0-Drive 128Go', '2,650 FCFA', 'En stock', '32', '2025-04-04 15:05:17', 'informatique'),
(171, 'Souris Sans Fil Rechargeable LED 2.4G', '1,690 FCFA', 'En stock', '33', '2025-04-04 15:05:17', 'informatique'),
(172, 'GUEETON Clé USB - OTG 128 Go - Micro USB Type C - Noir', '3,133 FCFA', 'En stock', '1', '2025-04-04 15:05:17', 'informatique'),
(173, 'Kaspersky Plus 2024 4 Postes - 4 PC - 1 An - (Anciennement Internet Security)', '14,100 FCFA', 'En stock', '13', '2025-04-04 15:05:17', 'informatique'),
(174, 'Souris Bluetooth Sans Fil Rechargeable - 2.4Ghz - Noir', '1,900 FCFA', 'En stock', '26', '2025-04-04 15:05:17', 'informatique'),
(175, 'Clé USB - 128GB - Argent', '3,090 FCFA', 'En stock', '5', '2025-04-04 15:05:17', 'informatique'),
(176, 'Casque Bluetooth P9 Sans Fil - Compatible Avec IOS Et Android - Noir', '3,350 FCFA', 'En stock', '41', '2025-04-04 15:05:17', 'informatique'),
(177, 'Répéteur WiFi Sans Fil - 300Mbps 2,4 GHz - Blanc', '7,200 FCFA', 'En stock', '31', '2025-04-04 15:05:17', 'informatique'),
(178, 'Clé USB OTG - 128GB - Violet', '2,960 FCFA', 'En stock', '35', '2025-04-04 15:05:17', 'informatique'),
(179, 'Lenovo - Ideapad 1 -Dualcore -   8 Go / 256 Go SSD - Windows 11 - Windows 11 - Garantie 12 Mois', '159,900 FCFA', 'En stock', '3', '2025-04-04 15:05:17', 'informatique'),
(180, 'Canon IMPRIMANTE JET D\'ENCRE CANON PIXMA G3410/3416 - WiFi -12000 PAGES En Noir Et 7000 PAGES En COU', '81,000 FCFA', 'En stock', '45', '2025-04-04 15:05:17', 'informatique'),
(181, 'Canon Imprimante Jet D\'encre Pixma G3410 - WiFi', '81,000 FCFA', 'En stock', '29', '2025-04-04 15:05:17', 'informatique'),
(182, 'Agapeon Plastique Support D\'ordinateur Réglable - 21,5 Pouces à 10 Vitesses', '748 FCFA', 'En stock', '49', '2025-04-04 15:05:17', 'informatique'),
(183, 'GUEETON Clé USB 64GB Metal étanche 3D Embossé', '2,190 FCFA', 'En stock', '49', '2025-04-04 15:05:17', 'informatique'),
(184, 'Lenovo PC V15 IGL- IGL - Dual Core - Ecran 15.6\" - 4 GB RAM / 1000 GB  - WINDOWS 10', '145,500 FCFA', 'En stock', '3', '2025-04-04 15:05:17', 'informatique'),
(185, 'Casque Bluetooth P9 Sans Fil - Compatible Avec IOS Et Android - Blanc', '3,180 FCFA', 'En stock', '35', '2025-04-04 15:05:17', 'informatique'),
(186, 'VIC Clés USB3.0 Métal 128GB Clé USB Portable Clé USB Étanche Mémoire USB Flash Disk', '2,950 FCFA', 'En stock', '43', '2025-04-04 15:05:17', 'informatique'),
(187, 'Agapeon Support D\'ordinateur En Plastique Réglable De 21,5 Pouces à 10 Vitesses', '808 FCFA', 'En stock', '10', '2025-04-04 15:05:17', 'informatique'),
(188, 'Agapeon Clé USB OTG 64 Go 2 En 1 Et Cadeaux', '2,295 FCFA', 'En stock', '9', '2025-04-04 15:05:17', 'informatique'),
(189, 'Jiyue Clé Usb 128 Go Micro Usb Type-C', '3,100 FCFA', 'En stock', '38', '2025-04-04 15:05:17', 'informatique'),
(190, 'Support Pour Ordinateur Portable En Métal Et Plastique - Noir', '2,190 FCFA', 'En stock', '18', '2025-04-04 15:05:17', 'informatique'),
(191, 'Kit Recharge D\'Encre 4 Couleurs 100ml - Noir/Rouge/Jaune/Bleu - Pour Canon G2410', '6,500 FCFA', 'En stock', '36', '2025-04-04 15:05:17', 'informatique'),
(192, 'Correcteur De Postures Ajustable - Noir', '1,980 FCFA', 'En stock', '31', '2025-04-04 15:05:17', 'informatique'),
(193, 'Canon Imprimante  -All In One - PIXMA -MG2540S - Copy - Scan - Imprime - Noir', '27,500 FCFA', 'En stock', '16', '2025-04-04 15:05:17', 'informatique'),
(194, 'GUEETON Support D\'ordinateur Portable - Noir', '1,545 FCFA', 'En stock', '47', '2025-04-04 15:05:17', 'informatique'),
(195, 'GUEETON Support Pour Ordinateur Portable En Métal - Argent', '2,250 FCFA', 'En stock', '41', '2025-04-04 15:05:17', 'informatique'),
(196, 'GUEETON Support Pour Ordinateur Portable - Gris', '1,910 FCFA', 'En stock', '35', '2025-04-04 15:05:17', 'informatique'),
(197, 'Toshiba Disque Dur Externe 500 GO USB 3.0', '12,500 FCFA', 'En stock', '25', '2025-04-04 15:05:17', 'informatique'),
(198, 'Eaget Eaget-Clé USB Flash-3.0-Drive 64Go', '2,499 FCFA', 'En stock', '16', '2025-04-04 15:05:17', 'informatique'),
(199, 'Mini Ventilateur Portatif Jaune', '1,990 FCFA', 'En stock', '47', '2025-04-04 15:05:17', 'informatique'),
(200, 'Disque Dur Mobile 500G', '10,500 FCFA', 'En stock', '30', '2025-04-04 15:05:17', 'informatique');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `produits`
--
ALTER TABLE `produits`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `produits`
--
ALTER TABLE `produits`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=201;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

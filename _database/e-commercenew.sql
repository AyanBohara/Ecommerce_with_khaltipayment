-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 05, 2024 at 03:44 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `e-commerce`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `admin_id` int(4) NOT NULL,
  `user_id` int(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`admin_id`, `user_id`) VALUES
(1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `article`
--

CREATE TABLE `article` (
  `article_id` int(4) NOT NULL,
  `article_name` varchar(155) NOT NULL,
  `stock` int(5) NOT NULL,
  `sold_count` int(6) NOT NULL DEFAULT 0,
  `price` varchar(25) NOT NULL,
  `brand` varchar(155) NOT NULL,
  `sub_category_id` int(4) NOT NULL,
  `rating_percentage` int(3) DEFAULT 0,
  `rating_number` int(5) DEFAULT 0,
  `discount` float DEFAULT NULL,
  `new` tinyint(1) NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL,
  `characteristics` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `article`
--

INSERT INTO `article` (`article_id`, `article_name`, `stock`, `sold_count`, `price`, `brand`, `sub_category_id`, `rating_percentage`, `rating_number`, `discount`, `new`, `description`, `characteristics`) VALUES
(1, ' Apple Earbuds Bluetooth - Blanch', 28, 41, '10', 'apple', 3, 20, 0, 0.1, 0, '<p><strong>More magical than ever.</strong><br /><span style=\"vertical-align: inherit;\"><span style=\"vertical-align: inherit;\">The new AirPods reinvent wireless headphones.&nbsp;</span><span style=\"vertical-align: inherit;\">Take them out of their charging case, and they work right away with your iPhone, Apple Watch, iPad or Mac.</span></span><br /><br /><span style=\"vertical-align: inherit;\"><span style=\"vertical-align: inherit;\">After a one-step setup, the magic of AirPods begins.&nbsp;</span><span style=\"vertical-align: inherit;\">They turn on automatically and always stay connected.&nbsp;</span><span style=\"vertical-align: inherit;\">They even detect when you place them in your ear and pause what you\'re listening to as soon as you remove them.</span></span><br /><br /><span style=\"vertical-align: inherit;\"><span style=\"vertical-align: inherit;\">To adjust the volume, change songs, make a call, or even get directions, just say &ldquo;Hey Siri&rdquo; and make your request.&nbsp;</span><span style=\"vertical-align: inherit;\">You can wear both AirPods or just one.&nbsp;</span><span style=\"vertical-align: inherit;\">And when you\'re listening to music or podcasts, just double-tap to start playback or skip to the next song.</span></span><br /><br /><span style=\"vertical-align: inherit;\"><span style=\"vertical-align: inherit;\">AirPods give you 5 hours of listening time and 3 hours of talk time on a single charge.&nbsp;</span><span style=\"vertical-align: inherit;\">And they can accompany you everywhere, thanks to their case which allows multiple recharges and delivers more than 24 hours of battery life.&nbsp;</span><span style=\"vertical-align: inherit;\">Need a quick recharge?&nbsp;</span><span style=\"vertical-align: inherit;\">By placing your AirPods in their case for 15 minutes, you will get 3 hours of listening time or 2 hours of talk time.</span></span><br /><br /><span style=\"vertical-align: inherit;\"><span style=\"vertical-align: inherit;\">Featuring the new H1 earbud chip designed by Apple, AirPods leverage optical sensors and motion accelerometers to detect when you\'re wearing them.&nbsp;</span><span style=\"vertical-align: inherit;\">Whether you\'re using both AirPods or just one, the H1 chip automatically routes audio and activates the mic.&nbsp;</span><span style=\"vertical-align: inherit;\">And when you\'re on the phone or talking to Siri, another voice-detecting accelerometer works in tandem with beamforming mics to filter out background noise and focus on your voice.</span></span><br /><br /><span style=\"vertical-align: inherit;\">- Designed by Apple</span><br /><span style=\"vertical-align: inherit;\">- Automatic activation and connection</span><br /><span style=\"vertical-align: inherit;\">- Easy setup for all your Apple devices</span><br /><span style=\"vertical-align: inherit;\">- Quickly access Siri by saying &ldquo;Hey Siri&rdquo; or setting up double-tap</span><br /><span style=\"vertical-align: inherit;\">- Double-tap to start playing or skip to the next song</span><br /><span style=\"vertical-align: inherit;\">- Quick recharge in the case</span><br /><span style=\"vertical-align: inherit;\">- Case can be charged using a Lightning connector</span><br /><span style=\"vertical-align: inherit;\">- Premium voice and sound</span><br /><span style=\"vertical-align: inherit;\">- Instantly switch between devices</span></p>', '<p><strong>Accelerometer:</strong><span style=\"vertical-align: inherit;\">&nbsp;Yes</span><br /><strong>Bluetooth:</strong><span style=\"vertical-align: inherit;\">&nbsp;Yes</span><br /><strong>Charging case:</strong><span style=\"vertical-align: inherit;\">&nbsp;Yes</span><br /><strong>Charging case:</strong><span style=\"vertical-align: inherit;\">&nbsp;38 g</span><br /><strong>Mac compatibility:</strong><span style=\"vertical-align: inherit;\">&nbsp;Yes</span><br /><strong>Brand compatibility:</strong><span style=\"vertical-align: inherit;\">&nbsp;Apple</span><br /><strong>2.5 mm connector:</strong><span style=\"vertical-align: inherit;\">&nbsp;No</span><br /><strong>3.5 mm connector:</strong><span style=\"vertical-align: inherit;\">&nbsp;No</span><br /><strong>USB connectivity:</strong><span style=\"vertical-align: inherit;\">&nbsp;No</span><br /><strong>Designed for sports activity:</strong><span style=\"vertical-align: inherit;\">&nbsp;No</span><br /><strong>Product color:</strong><span style=\"vertical-align: inherit;\">&nbsp;White</span><br /><strong>Ear pairing:</strong><span style=\"vertical-align: inherit;\">&nbsp;Intra-aural</span><br /><strong>Charging case dimensions (WxDxH):</strong><span style=\"vertical-align: inherit;\">&nbsp;44.3 x 21.3 x 53.5 mm</span><br /><strong>Battery operated:</strong><span style=\"vertical-align: inherit;\">&nbsp;Yes</span><br /><strong>Voice guidance:</strong><span style=\"vertical-align: inherit;\">&nbsp;Yes</span><br /><strong>Height:</strong><span style=\"vertical-align: inherit;\">&nbsp;40. 5mm</span><br /><strong>Width:</strong><span style=\"vertical-align: inherit;\">&nbsp;16.5mm</span><br /><strong>Right earphone weight:</strong><span style=\"vertical-align: inherit;\">&nbsp;4g</span><br /><strong>Left earphone weight:</strong><span style=\"vertical-align: inherit;\">&nbsp;4g</span><br /><strong>Depth:</strong><span style=\"vertical-align: inherit;\">&nbsp;18mm</span><br /><strong>Rechargeable:</strong><span style=\"vertical-align: inherit;\">&nbsp;Yes</span><br /><strong>Connectivity technology:</strong><span style=\"vertical-align: inherit;\">&nbsp;Wireless</span><br /><strong>Talk time:</strong><span style=\"vertical-align: inherit;\">&nbsp;3h</span><br /><strong>Battery type:</strong><span style=\"vertical-align: inherit;\">&nbsp;Battery Built-in</span><br /><strong>Headset Type:</strong><span style=\"vertical-align: inherit;\">&nbsp;Binaural</span><br /><strong>Control Type:</strong><span style=\"vertical-align: inherit;\">&nbsp;Tactil</span><br /><strong>Charging Indicator:</strong><span style=\"vertical-align: inherit;\">&nbsp;Yes</span></p>'),
(31, 'Ecran Asus VP248H 24', 2, 6, '25', 'asus', 30, 0, 0, NULL, 1, '  : elle permet d\'optimiser la luminosité et les contrastes. Avec sa fréquence de 75 Hz , votre écran <b>VP248H</b> peut générer jusqu\'à 75 images par secondes ce qui en résulte une meilleure fluidité pour une précision accrue lors de vos combats.\r\nVotre moniteur <b>VP248H</b> s\'daptera parfaitement à votre setup grâce à son design classique et élégant. Profitez aussi de deux speakers stereo de 1,5 watts chacun. De plus, pour un gain de place sur votre bureau, vous avez la possibilité de monter votre <b>écran Asus</b> sur un bras en montage VESA 100 x 100 mm.>>>>>>>>>>', '  Item Weight</td><td class=\"value\">3.6 Kg</td></tr>\r\n<tr class=\"size-weight\"><td class=\"label\">Product Dimensions</td><td class=\"value\">57.1 x 19.9 x 40.6 cm</td></tr>\r\n\r\n<tr class=\"item-model-number\"><td class=\"label\">Item model number</td><td class=\"value\">VP248H</td></tr>\r\n\r\n         <tr><td class=\"label\">Series</td><td class=\"value\">VP248H</td></tr>\r\n         <tr><td class=\"label\">Color</td><td class=\"value\">Black</td></tr>\r\n         <tr><td class=\"label\">Screen Size</td><td class=\"value\">61 centimetres</td></tr>\r\n         <tr><td class=\"label\">Screen Resolution</td><td class=\"value\">1920 x 1080 pixels</td></tr>\r\n         <tr><td class=\"label\">Maximum Display Resolution</td><td class=\"value\">1920 x 1080 pixels</td></tr>\r\n         <tr><td class=\"label\">Speaker Description</td><td class=\"value\">Loudspeakers</td></tr>\r\n         <tr><td class=\"label\">Number of HDMI Ports</td><td class=\"value\">1</td></tr>\r\n         <tr><td class=\"label\">Number of VGA Ports</td><td class=\"value\">1</td></tr>\r\n         <tr><td class=\"label\">Wattage</td><td class=\"value\">27 watts</td></tr>\r\n<tr><td class=\"lAttr\"> </td><td class=\"lAttr\"> </td></tr>\r\n     </tbody>\r\n     </table>>>>>>>>>>>'),
(32, 'Asus VivoBook 15 X540NA', 3, 2, '54', 'asus', 24, 0, 0, 0.2, 0, '  This laptop is a \'no frills\' offering from Asus.\r\nThere\'s no DVD drive, or ethernet socket, there is a micro sd slot however which is handy...\r\nThe case is a bit like a 60s Russian TV set, looks and feels a bit cheap...\r\nHowever it works, having 4 gig of ram and 1Tb main drive. I found the track pad a bit quirky, but a USB mouse works well.\r\nWiFi works well and Windows 10, with it\'s \'user friendly\' interface does everything it\'s supposed to.\r\nBattery life is huge at around 10 hours, but it is built in so when it no longer charges, you will need to either run all the time on it\'s power adapter, or replace the laptop.\r\nIf you need a machine for correspondence, email. browsing the internet etc', '  <table cellspacing=\"0\" cellpadding=\"0\" border=\"0\">\r\n     <tbody>\r\n         <tr><td class=\"label\">Brand name</td><td class=\"value\">ASUS</td></tr>\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n                                                                                \r\n\r\n\r\n<tr class=\"size-weight\"><td class=\"label\">Item Weight</td><td class=\"value\">2 Kg</td></tr>\r\n<tr class=\"size-weight\"><td class=\"label\">Product Dimensions</td><td class=\"value\">25 x 38 x 2.5 cm</td></tr>\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n<tr class=\"batteries\"><td class=\"label\">Batteries:</td><td class=\"value\">1 Lithium ion batteries required. (included)</td></tr>\r\n\r\n\r\n\r\n\r\n\r\n\r\n<tr class=\"item-model-number\"><td class=\"label\">Item model number</td><td class=\"value\">X540NA-GQ052T</td></tr>\r\n\r\n         <tr><td class=\"label\">Series</td><td class=\"value\">Vivobook X540NA-GQ052T</td></tr>\r\n         <tr><td class=\"label\">Color</td><td class=\"value\">Black</td></tr>\r\n         <tr><td class=\"label\">Form Factor</td><td class=\"value\">Notebook</td></tr>\r\n         <tr><td class=\"label\">Screen Size</td><td class=\"value\">39.6 centimetres</td></tr>\r\n         <tr><td class=\"label\">Screen Resolution</td><td class=\"value\">1366 x 768 pixels</td></tr>\r\n         <tr><td class=\"label\">Maximum Display Resolution</td><td class=\"value\">1366 x 768 pixels</td></tr>\r\n         <tr><td class=\"label\">Processor Brand</td><td class=\"value\">Intel</td></tr>\r\n         <tr><td class=\"label\">Processor Type</td><td class=\"value\">Pentium</td></tr>\r\n         <tr><td class=\"label\">Processor Speed</td><td class=\"value\">1.1 GHz</td></tr>\r\n         <tr><td class=\"label\">Processor Count</td><td class=\"value\">4</td></tr>\r\n         <tr><td class=\"label\">RAM Size</td><td class=\"value\">4 GB</td></tr>\r\n         <tr><td class=\"label\">Computer Memory Type</td><td class=\"value\">DDR3 SDRAM</td></tr>\r\n         <tr><td class=\"label\">Hard Drive Size</td><td class=\"value\">1024 GB</td></tr>\r\n         <tr><td class=\"label\">Hard Disk Technology</td><td class=\"value\">HDD</td></tr>\r\n         <tr><td class=\"label\">Graphics Coprocessor</td><td class=\"value\">NA</td></tr>\r\n         <tr><td class=\"label\">Graphics Card Description</td><td class=\"value\">HD GPU</td></tr>\r\n         <tr><td class=\"label\">Connectivity Type</td><td class=\"value\">NA</td></tr>\r\n         <tr><td class=\"label\">Wireless Type</td><td class=\"value\">802.11b, 802.11g</td></tr>\r\n         <tr><td class=\"label\">Number of USB 2.0 Ports</td><td class=\"value\">2</td></tr>\r\n         <tr><td class=\"label\">Number of USB 3.0 Ports</td><td class=\"value\">1</td></tr>\r\n         <tr><td class=\"label\">Number of HDMI Ports</td><td class=\"value\">1</td></tr>\r\n         <tr><td class=\"label\">Voltage</td><td class=\"value\">19 volts</td></tr>\r\n         <tr><td class=\"label\">Optical Drive Type</td><td class=\"value\">None</td></tr>\r\n         <tr><td class=\"label\">Operating System</td><td class=\"value\">Windows 10</td></tr>\r\n         <tr><td class=\"label\">Supported Software</td><td class=\"value\">Microsoft Office</td></tr>\r\n         <tr><td class=\"label\">Average Battery Life (in hours)</td><td class=\"value\">8 hours</td></tr>\r\n         <tr><td class=\"label\">Lithium Battery Energy Content</td><td class=\"value\">33 watt_hours</td></tr>\r\n         <tr><td class=\"label\">Lithium Battery Packaging</td><td class=\"value\">Batteries packed with equipment</td></tr>\r\n         <tr><td class=\"label\">Lithium Battery Weight</td><td class=\"value\">7 Grams</td></tr>\r\n<tr><td class=\"lAttr\"> </td><td class=\"lAttr\"> </td></tr>\r\n     </tbody>\r\n     </table>'),
(33, 'Sony Playstation 4 Slim - 500 GB PS4 - Noir', 18, 29, '20', 'playstation', 37, 70, 3, 0.15, 0, '  Le système PS4 a été conçu pour offrir aux joueurs PlayStation les meilleurs jeux et les expériences les plus immersives. La PS4 permet aussi aux plus grands développeurs de jeux du monde de laisser libre cours à leur créativité. Elle connecte également le joueur de manière fluide au vaste monde d\'expériences de PlayStation à travers le système et les espaces mobiles, ainsi qu\'au PlayStation Network (PSN).', '  <ul><li>Modèle : CUH-2000</li><li>Processeur principal : Processeur single-chip spécifique</li><li>Unité centrale : x86-64 AMD \"Jaguar\", 8 cœurs</li><li>Processeur graphique : 1,84 TFLOPS, moteur graphique AMD Radeon™</li><li>Mémoire	GDDR5 8 Go</li><li>Capacité de stockage*	500 Go, 1 To</li><li>Dimensions externes	Environ 265×39×288 mm (largeur × hauteur × longueur) </li><li>Poids	Environ 2,1 kg</li><li>Lecteur BD/ DVD : (lecture uniquement)	BD × 6 CAV /   DVD × 8 CAV</li><li>Entrée/ Sortie	2 ports USB très haut débit (USB 3.1 Gen1) /  1 port AUX</li><li>Réseau : 1 Ethernet (10BASE-T, 100BASE-TX, 1000BASE-T)   /   IEEE 802.11 a/b/g/n/ac    /     Bluetooth®v4.0</li><li>Alimentation	AC 100-240 V, 50/60 Hz</li><li>Consommation électrique	Max. 165 W</li><li>Température de fonctionnement	5ºC – 35ºC</li><li>Sortie AV	Port de sortie HDMI™ (sortie HDR prise en charge)</li></ul>'),
(34, 'Apple Iphone 15 pro Max(258gb)', 0, 13, '100', 'Apple', 3, 0, 0, NULL, 1, '<p style=\"box-sizing: border-box; margin: 0px 0px 20px; padding: 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; font-size: 15px; line-height: inherit; font-family: Verdana, Arial, sans-serif; font-optical-sizing: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; -webkit-font-smoothing: antialiased; vertical-align: baseline; color: #041427; background-color: #ffffff;\">The iPhone 15 Pro and iPhone 15 Pro Max are Apple\'s current high-end flagship iPhones, sold alongside the iPhone 15 and iPhone 15 Plus. The new models launched on Friday, September 22, which means now is&nbsp;<span style=\"box-sizing: border-box; margin: 0px; padding: 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: bold; font-stretch: inherit; font-size: inherit; line-height: inherit; font-family: inherit; font-optical-sizing: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; -webkit-font-smoothing: antialiased; vertical-align: baseline;\">the best time to buy an iPhone 15 Pro or iPhone 15 Pro Max</span>.</p>\r\n<p style=\"box-sizing: border-box; margin: 0px 0px 20px; padding: 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; font-size: 15px; line-height: inherit; font-family: Verdana, Arial, sans-serif; font-optical-sizing: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; -webkit-font-smoothing: antialiased; vertical-align: baseline; color: #041427; background-color: #ffffff;\">The 6.1-inch iPhone 15 Pro and 6.7-inch iPhone 15 Pro Max will&nbsp;<span style=\"box-sizing: border-box; margin: 0px; padding: 0px; border: 0px; font-style: inherit; font-variant: inherit; font-weight: bold; font-stretch: inherit; font-size: inherit; line-height: inherit; font-family: inherit; font-optical-sizing: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; -webkit-font-smoothing: antialiased; vertical-align: baseline;\">last for many years to come</span>&nbsp;and will remain part of Apple\'s flagship lineup for the next 12 months, so there\'s nothing better around the corner for much of the next year.</p>\r\n<p style=\"box-sizing: border-box; margin: 0px 0px 20px; padding: 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; font-size: 15px; line-height: inherit; font-family: Verdana, Arial, sans-serif; font-optical-sizing: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; -webkit-font-smoothing: antialiased; vertical-align: baseline; color: #041427; background-color: #ffffff;\">The iPhone 15 Pro is priced starting at $999, while the iPhone 15 Pro Max is priced at $1,199. It is Apple\'s most expensive iPhone, but comes with a higher-end 5x zoom camera, a bigger battery, and a larger 256GB storage capacity.</p>\r\n<div id=\"AdThrive_Content_1_desktop\" class=\"adthrive-ad adthrive-content adthrive-content-1 adthrive-ad-cls\" style=\"box-sizing: border-box; margin: 10px 0px; padding: 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; font-size: 15px; line-height: 0; font-family: Verdana, Arial, sans-serif; font-optical-sizing: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; -webkit-font-smoothing: antialiased; vertical-align: baseline; text-align: center; overflow-x: visible; align-items: center; display: flex; flex-wrap: wrap; justify-content: center; color: #041427; background-color: #ffffff; min-height: 250px; clear: none !important;\" data-google-query-id=\"CLCMuqyu-IIDFf9RnQkd_BoBxA\"></div>', '<table style=\"box-sizing: inherit; table-layout: fixed; font-size: 1.4rem; border-style: hidden; box-shadow: 0 0 0 .1rem rgba(var(--color-foreground),.2); color: rgba(18, 18, 18, 0.75); font-family: Oswald, sans-serif; letter-spacing: 0.72px; background-color: #ffffff;\" cellspacing=\"0\">\r\n<tbody style=\"box-sizing: inherit;\">\r\n<tr class=\"tr-hover\" style=\"box-sizing: inherit;\">\r\n<th style=\"box-sizing: inherit; padding: 1em; border: .1rem solid rgba(var(--color-foreground),.2);\" rowspan=\"15\" scope=\"row\">NETWORK</th>\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/network-bands.php3\">Technology</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a class=\"link-network-detail collapse\" style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/apple_iphone_15_pro_max-12548.php\" data-spec=\"nettech\">GSM / CDMA / HSPA / EVDO / LTE / 5G</a></td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<table style=\"box-sizing: inherit; table-layout: fixed; font-size: 1.4rem; border-style: hidden; box-shadow: 0 0 0 .1rem rgba(var(--color-foreground),.2); color: rgba(18, 18, 18, 0.75); font-family: Oswald, sans-serif; letter-spacing: 0.72px; background-color: #ffffff;\" cellspacing=\"0\">\r\n<tbody style=\"box-sizing: inherit;\">\r\n<tr style=\"box-sizing: inherit;\">\r\n<th style=\"box-sizing: inherit; padding: 1em; border: .1rem solid rgba(var(--color-foreground),.2);\" rowspan=\"2\" scope=\"row\">LAUNCH</th>\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=phone-life-cycle\">Announced</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"year\">2023, September 12</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=phone-life-cycle\">Status</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"status\">Coming soon. Exp. release 2023, September 22</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<table style=\"box-sizing: inherit; table-layout: fixed; font-size: 1.4rem; border-style: hidden; box-shadow: 0 0 0 .1rem rgba(var(--color-foreground),.2); color: rgba(18, 18, 18, 0.75); font-family: Oswald, sans-serif; letter-spacing: 0.72px; background-color: #ffffff;\" cellspacing=\"0\">\r\n<tbody style=\"box-sizing: inherit;\">\r\n<tr style=\"box-sizing: inherit;\">\r\n<th style=\"box-sizing: inherit; padding: 1em; border: .1rem solid rgba(var(--color-foreground),.2);\" rowspan=\"6\" scope=\"row\">BODY</th>\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/apple_iphone_15_pro_max-12548.php\">Dimensions</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"dimensions\">159.9 x 76.7 x 8.3 mm (6.30 x 3.02 x 0.33 in)</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/apple_iphone_15_pro_max-12548.php\">Weight</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"weight\">221 g (7.80 oz)</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=build\">Build</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"build\">Glass front (Corning-made glass), glass back (Corning-made glass), titanium frame (grade 5)</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=sim\">SIM</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"sim\">Nano-SIM and eSIM - International<br style=\"box-sizing: inherit;\" />Dual eSIM with multiple numbers - USA<br style=\"box-sizing: inherit;\" />Dual SIM (Nano-SIM, dual stand-by) - China</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\">&nbsp;</td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"bodyother\">IP68 dust/water resistant (up to 6m for 30 min)<br style=\"box-sizing: inherit;\" />Apple Pay (Visa, MasterCard, AMEX certified)</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<table style=\"box-sizing: inherit; table-layout: fixed; font-size: 1.4rem; border-style: hidden; box-shadow: 0 0 0 .1rem rgba(var(--color-foreground),.2); color: rgba(18, 18, 18, 0.75); font-family: Oswald, sans-serif; letter-spacing: 0.72px; background-color: #ffffff;\" cellspacing=\"0\">\r\n<tbody style=\"box-sizing: inherit;\">\r\n<tr style=\"box-sizing: inherit;\">\r\n<th style=\"box-sizing: inherit; padding: 1em; border: .1rem solid rgba(var(--color-foreground),.2);\" rowspan=\"5\" scope=\"row\">DISPLAY</th>\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=display-type\">Type</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"displaytype\">LTPO Super Retina XDR OLED, 120Hz, HDR10, Dolby Vision, 1000 nits (typ), 2000 nits (HBM)</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/apple_iphone_15_pro_max-12548.php\">Size</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"displaysize\">6.7 inches, 110.2 cm<sup style=\"box-sizing: inherit;\">2</sup><span style=\"box-sizing: inherit;\">&nbsp;</span>(~89.8% screen-to-body ratio)</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=resolution\">Resolution</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"displayresolution\">1290 x 2796 pixels, 19.5:9 ratio (~460 ppi density)</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=screen-protection\">Protection</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"displayprotection\">Ceramic Shield glass</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\">&nbsp;</td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"displayother\">Always-On display</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<table style=\"box-sizing: inherit; table-layout: fixed; font-size: 1.4rem; border-style: hidden; box-shadow: 0 0 0 .1rem rgba(var(--color-foreground),.2); color: rgba(18, 18, 18, 0.75); font-family: Oswald, sans-serif; letter-spacing: 0.72px; background-color: #ffffff;\" cellspacing=\"0\">\r\n<tbody style=\"box-sizing: inherit;\">\r\n<tr style=\"box-sizing: inherit;\">\r\n<th style=\"box-sizing: inherit; padding: 1em; border: .1rem solid rgba(var(--color-foreground),.2);\" rowspan=\"4\" scope=\"row\">PLATFORM</th>\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=os\">OS</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"os\">iOS 17</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=chipset\">Chipset</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"chipset\">Apple A17 Pro (3 nm)</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=cpu\">CPU</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"cpu\">Hexa-core (2x3.78 GHz + 4)</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=gpu\">GPU</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"gpu\">Apple GPU (6-core graphics)</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<table style=\"box-sizing: inherit; table-layout: fixed; font-size: 1.4rem; border-style: hidden; box-shadow: 0 0 0 .1rem rgba(var(--color-foreground),.2); color: rgba(18, 18, 18, 0.75); font-family: Oswald, sans-serif; letter-spacing: 0.72px; background-color: #ffffff;\" cellspacing=\"0\">\r\n<tbody style=\"box-sizing: inherit;\">\r\n<tr style=\"box-sizing: inherit;\">\r\n<th style=\"box-sizing: inherit; padding: 1em; border: .1rem solid rgba(var(--color-foreground),.2);\" rowspan=\"5\" scope=\"row\">MEMORY</th>\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=memory-card-slot\">Card slot</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"memoryslot\">No</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=dynamic-memory\">Internal</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"internalmemory\">256GB 8GB RAM</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\">&nbsp;</td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"memoryother\">NVMe</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<table style=\"box-sizing: inherit; table-layout: fixed; font-size: 1.4rem; border-style: hidden; box-shadow: 0 0 0 .1rem rgba(var(--color-foreground),.2); color: rgba(18, 18, 18, 0.75); font-family: Oswald, sans-serif; letter-spacing: 0.72px; background-color: #ffffff;\" cellspacing=\"0\">\r\n<tbody style=\"box-sizing: inherit;\">\r\n<tr style=\"box-sizing: inherit;\">\r\n<th class=\"small-line-height\" style=\"box-sizing: inherit; padding: 1em; border: .1rem solid rgba(var(--color-foreground),.2);\" rowspan=\"4\" scope=\"row\">MAIN CAMERA</th>\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=camera\">Triple</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"cam1modules\">48 MP, f/1.8, 24mm (wide), 1/1.28\", 1.22&micro;m, dual pixel PDAF, sensor-shift OIS<br style=\"box-sizing: inherit;\" />12 MP, f/2.8, 120mm (periscope telephoto), 1.12&micro;m, dual pixel PDAF, 3D sensor‑shift OIS, 5x optical zoom<br style=\"box-sizing: inherit;\" />12 MP, f/2.2, 13mm, 120˚ (ultrawide), 1/2.55\", 1.4&micro;m, dual pixel PDAF<br style=\"box-sizing: inherit;\" />TOF 3D LiDAR scanner (depth)</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=camera\">Features</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"cam1features\">Dual-LED dual-tone flash, HDR (photo/panorama)</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=camera\">Video</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"cam1video\">4K@24/25/30/60fps, 1080p@25/30/60/120/240fps, 10-bit HDR, Dolby Vision HDR (up to 60fps), ProRes, Cinematic mode (4K@24/30fps), 3D (spatial) video, stereo sound rec.</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<table style=\"box-sizing: inherit; table-layout: fixed; font-size: 1.4rem; border-style: hidden; box-shadow: 0 0 0 .1rem rgba(var(--color-foreground),.2); color: rgba(18, 18, 18, 0.75); font-family: Oswald, sans-serif; letter-spacing: 0.72px; background-color: #ffffff;\" cellspacing=\"0\">\r\n<tbody style=\"box-sizing: inherit;\">\r\n<tr style=\"box-sizing: inherit;\">\r\n<th class=\"small-line-height\" style=\"box-sizing: inherit; padding: 1em; border: .1rem solid rgba(var(--color-foreground),.2);\" rowspan=\"4\" scope=\"row\">SELFIE CAMERA</th>\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=secondary-camera\">Single</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"cam2modules\">12 MP, f/1.9, 23mm (wide), 1/3.6\", PDAF, OIS<br style=\"box-sizing: inherit;\" />SL 3D, (depth/biometrics sensor)</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=secondary-camera\">Features</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"cam2features\">HDR, Cinematic mode (4K@24/30fps)</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=secondary-camera\">Video</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"cam2video\">4K@24/25/30/60fps, 1080p@25/30/60/120fps, gyro-EIS</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<table style=\"box-sizing: inherit; table-layout: fixed; font-size: 1.4rem; border-style: hidden; box-shadow: 0 0 0 .1rem rgba(var(--color-foreground),.2); color: rgba(18, 18, 18, 0.75); font-family: Oswald, sans-serif; letter-spacing: 0.72px; background-color: #ffffff;\" cellspacing=\"0\">\r\n<tbody style=\"box-sizing: inherit;\">\r\n<tr style=\"box-sizing: inherit;\">\r\n<th style=\"box-sizing: inherit; padding: 1em; border: .1rem solid rgba(var(--color-foreground),.2);\" rowspan=\"3\" scope=\"row\">SOUND</th>\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=loudspeaker\">Loudspeaker</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\">Yes, with stereo speakers</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=audio-jack\">3.5mm jack</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\">No</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<table style=\"box-sizing: inherit; table-layout: fixed; font-size: 1.4rem; border-style: hidden; box-shadow: 0 0 0 .1rem rgba(var(--color-foreground),.2); color: rgba(18, 18, 18, 0.75); font-family: Oswald, sans-serif; letter-spacing: 0.72px; background-color: #ffffff;\" cellspacing=\"0\">\r\n<tbody style=\"box-sizing: inherit;\">\r\n<tr style=\"box-sizing: inherit;\">\r\n<th style=\"box-sizing: inherit; padding: 1em; border: .1rem solid rgba(var(--color-foreground),.2);\" rowspan=\"9\" scope=\"row\">COMMS</th>\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=wi-fi\">WLAN</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"wlan\">Wi-Fi 802.11 a/b/g/n/ac/6e, dual-band, hotspot</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=bluetooth\">Bluetooth</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"bluetooth\">5.3, A2DP, LE</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=gnss\">Positioning</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"gps\">GPS (L1+L5), GLONASS, GALILEO, BDS, QZSS, NavIC</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=nfc\">NFC</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"nfc\">Yes</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=fm-radio\">Radio</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"radio\">No</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=usb\">USB</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"usb\">USB Type-C 3.0, DisplayPort</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<table style=\"box-sizing: inherit; table-layout: fixed; font-size: 1.4rem; border-style: hidden; box-shadow: 0 0 0 .1rem rgba(var(--color-foreground),.2); color: rgba(18, 18, 18, 0.75); font-family: Oswald, sans-serif; letter-spacing: 0.72px; background-color: #ffffff;\" cellspacing=\"0\">\r\n<tbody style=\"box-sizing: inherit;\">\r\n<tr style=\"box-sizing: inherit;\">\r\n<th style=\"box-sizing: inherit; padding: 1em; border: .1rem solid rgba(var(--color-foreground),.2);\" rowspan=\"9\" scope=\"row\">FEATURES</th>\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=sensors\">Sensors</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"sensors\">Face ID, accelerometer, gyro, proximity, compass, barometer</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\">&nbsp;</td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"featuresother\">Ultra Wideband 2 (UWB) support<br style=\"box-sizing: inherit;\" />Emergency SOS via satellite (SMS sending/receiving)</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n<table style=\"box-sizing: inherit; table-layout: fixed; font-size: 1.4rem; border-style: hidden; box-shadow: 0 0 0 .1rem rgba(var(--color-foreground),.2); color: rgba(18, 18, 18, 0.75); font-family: Oswald, sans-serif; letter-spacing: 0.72px; background-color: #ffffff;\" cellspacing=\"0\">\r\n<tbody style=\"box-sizing: inherit;\">\r\n<tr style=\"box-sizing: inherit;\">\r\n<th style=\"box-sizing: inherit; padding: 1em; border: .1rem solid rgba(var(--color-foreground),.2);\" rowspan=\"7\" scope=\"row\">BATTERY</th>\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=rechargeable-battery-types\">Type</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\" data-spec=\"batdescription1\">Li-Ion, non-removable</td>\r\n</tr>\r\n<tr style=\"box-sizing: inherit;\">\r\n<td class=\"ttl\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\"><a style=\"box-sizing: inherit; text-underline-offset: 0.3rem; text-decoration-thickness: 0.1rem; transition: text-decoration-thickness var(--duration-short) ease;\" href=\"https://www.gsmarena.com/glossary.php3?term=battery-charging\">Charging</a></td>\r\n<td class=\"nfo\" style=\"box-sizing: inherit; padding: 1em 1.2rem; border: .1rem solid rgba(var(--color-foreground),.2);\">Wired, 50% in 30 min (advertised)<br style=\"box-sizing: inherit;\" />15W wireless (MagSafe)<br style=\"box-sizing: inherit;\" />7.5W wireless (Qi)</td>\r\n</tr>\r\n</tbody>\r\n</table>'),
(35, 'DELL Notebook Inspiron 3567', 3, 1, '36000', 'dell', 25, 100, 1, NULL, 1, '', ''),
(36, 'Hp Ordinateur De Bureau 290 G1', -6, 0, '51000', 'hp', 23, 0, 0, 0.1, 0, '', ''),
(38, 'ROG STRIX - RXVEGA64', 3, 0, '69000', 'asus', 6, 0, 0, NULL, 1, '', ''),
(39, 'Sandisk Clé USB - 8Gb - Noir', 25, 0, '1790', 'sandisk', 40, 0, 0, 0.05, 0, '', ''),
(41, 'boitier pc gamer spirit of gamer revolution two red', 5, 0, '10500', 'spirit of gamer', 9, 0, 0, NULL, 1, 'Un Design Gaming Et Complet Pour Un PC De Jeux Évolutif !\r\nLe boitier PC Spirit Of Gamer Revolution Two Blue Vectory peut accueillir - sous un design gamer élégant - une configuration performante au format ATX / micro ATX / mini ITX. Pour répondre aux besoins de puissance des loisirs vidéoludiques, il embarque tout le confort nécessaire adapté à la conception d\'un PC équipé des composants dernière génération. Recommandé aux configurations évolutives et accessibles.<br>\r\n\r\nConcevez Un PC Gamer Efficace Et Abordable\r\nLe boitier Spirit of Gamer Revolution Two est une plateforme au design gaming adaptée pour recevoir une configuration où la puissance est au centre des exigences.<br>\r\n\r\nInstallez aisément une carte mère (format ATX) ainsi qu\'un binôme processeur / carte(s) graphique(s) capable de propulser tous vos logiciels et applications. La qualité et le design Spirit Of Gamer désignent ce boitier PC comme une excellente base pour un PC gaming et multimédia.', '');
INSERT INTO `article` (`article_id`, `article_name`, `stock`, `sold_count`, `price`, `brand`, `sub_category_id`, `rating_percentage`, `rating_number`, `discount`, `new`, `description`, `characteristics`) VALUES
(42, 'spirit of gamer airflow 120 mm bleu', 22, 0, '1500', 'spirit of gamer', 8, 0, 0, NULL, 1, ' Avec le ventilateur Spirit of Gamer AirFlow 120 mm, ajoutez la touche finale à votre boîtier Gamer ! Grâce à sa dissipation de la chaleur efficace, ses LED bleues intégrées et ses fixations anti-vibration, il répond efficacement aux 3 grandes exigences des Gamers : performance, silence et look d\'enfer !', ' <ul style=\"padding:0px;margin:.2em 1em 1em;list-style-position:inside;list-style-image:none;color:#141414;font-family:arial, verdana, geneva, helvetica, sans-serif;font-size:12px;text-align:justify;border:0px none;\"><li style=\"padding:0px;margin:0px;border:0px none;\">Ventilateur de boîtier de 120 mm</li>\r\n<li style=\"padding:0px;margin:0px;border:0px none;\">Conception avec 9 pales noires et 15 LED bleues</li>\r\n<li style=\"padding:0px;margin:0px;border:0px none;\">Roulement de type \"Rifle Bearing\"</li>\r\n<li style=\"padding:0px;margin:0px;border:0px none;\">Vitesse de rotation de 1200 RPM et débit d\'air de 44 CFM</li>\r\n<li style=\"padding:0px;margin:0px;border:0px none;\">Fonctionnement silencieux avec un niveau sonore de 25.5 dB(A)</li>\r\n<li style=\"padding:0px;margin:0px;border:0px none;\">Puissance nominale : 3,6 Watts</li>\r\n<li style=\"padding:0px;margin:0px;border:0px none;\">Tension de démarrage : 5 Volts / Tension de fonctionnement : 12 Volts</li>\r\n<li style=\"padding:0px;margin:0px;border:0px none;\">Connecteur d\'alimentation 3 broches / 4 broches</li>\r\n</ul>'),
(43, 'intel core i5-9400f (2.9 ghz / 4.1 ghz)', 17, 0, '28500', 'intel', 3, 0, 0, NULL, 1, '<div style=\"margin:0px;padding:0px;border:0px;font:inherit;vertical-align:baseline;\">Plus de Core, plus de cache et des fréquences Turbo ultra-élevées sont les atouts majeurs de la&nbsp;<span style=\"font-weight:600;margin:0px;padding:0px;border:0px;font-style:inherit;font-variant:inherit;font-size:inherit;line-height:inherit;font-family:inherit;vertical-align:baseline;\">9ème génération de processeur Intel Core Coffee Lake Refresh</span>. En améliorant les performances thermiques et l\'efficacité énergétique de ses CPU, Intel a rendu possible l\'atteinte de fréquences plus élevées pour un TDP toujours aussi modéré.&nbsp;Que vous soyez&nbsp;<span style=\"margin:0px;padding:0px;border:0px;font:inherit;vertical-align:baseline;\">Gamer&nbsp;</span>ou utilisateur ultra-exigeant, vous tirerez parti du meilleur de votre PC grâce au&nbsp;<span style=\"font-weight:600;margin:0px;padding:0px;border:0px;font-style:inherit;font-variant:inherit;font-size:inherit;line-height:inherit;font-family:inherit;vertical-align:baseline;\">processeur Intel Core i5-9400F</span>&nbsp;dôté de&nbsp;<span style=\"font-weight:600;margin:0px;padding:0px;border:0px;font-style:inherit;font-variant:inherit;font-size:inherit;line-height:inherit;font-family:inherit;vertical-align:baseline;\">6 Cores</span>&nbsp;(6 Threads), de&nbsp;<span style=\"font-weight:600;margin:0px;padding:0px;border:0px;font-style:inherit;font-variant:inherit;font-size:inherit;line-height:inherit;font-family:inherit;vertical-align:baseline;\">9&nbsp;Mo de cache&nbsp;</span>de niveau 3 et de&nbsp;<span style=\"font-weight:600;margin:0px;padding:0px;border:0px;font-style:inherit;font-variant:inherit;font-size:inherit;line-height:inherit;font-family:inherit;vertical-align:baseline;\">fréquences Turbo pouvant atteindre 4.1 GHz</span>.&nbsp;<br><br>Performances exceptionnelles dans les Jeux, VR ultra-immersive ou multitâche intensif, les processeurs Intel Core de 9ème génération sont conçus pour tous les usages. L\'Intel Core i5-9400F est&nbsp;<span style=\"font-weight:600;margin:0px;padding:0px;border:0px;font-style:inherit;font-variant:inherit;font-size:inherit;line-height:inherit;font-family:inherit;vertical-align:baseline;\">dépourvu de contrôleur graphique intégré&nbsp;</span>généralement peu utililisé par les gamers et les power users. Vous disposez ainsi d\'une plus grande flexibilité dans le choix la&nbsp;carte graphique adaptée à vos exigences.</div>', ''),
(44, 'intel core i3-9100f (3.6 ghz / 4.2 ghz)', 14, 0, '17900', 'intel', 3, 0, 0, 0.1, 0, '<div style=\"margin:0px;padding:0px;border:0px;font-size:13px;line-height:inherit;font-family:Montserrat, sans-serif;vertical-align:baseline;color:#505050;text-align:justify;background-color:#ffffff;\"><br>Plus de Core, plus de cache et des fréquences Turbo ultra-élevées sont les atouts majeurs de la&nbsp;<span style=\"font-weight:600;margin:0px;padding:0px;border:0px;font-style:inherit;font-variant:inherit;font-size:inherit;line-height:inherit;font-family:inherit;vertical-align:baseline;\">9ème génération de processeur Intel Core Coffee Lake Refresh</span>. En améliorant les performances thermiques et l\'efficacité énergétique de ses CPU, Intel a rendu possible l\'atteinte de fréquences plus élevées pour un TDP toujours aussi modéré.&nbsp;Que vous soyez&nbsp;<span style=\"margin:0px;padding:0px;border:0px;font:inherit;vertical-align:baseline;\">Gamer&nbsp;</span>ou utilisateur exigeant, vous tirerez parti du meilleur de votre PC grâce au&nbsp;<span style=\"font-weight:600;margin:0px;padding:0px;border:0px;font-style:inherit;font-variant:inherit;font-size:inherit;line-height:inherit;font-family:inherit;vertical-align:baseline;\">processeur Intel Core i3-9100F</span>&nbsp;dôté de&nbsp;<span style=\"font-weight:600;margin:0px;padding:0px;border:0px;font-style:inherit;font-variant:inherit;font-size:inherit;line-height:inherit;font-family:inherit;vertical-align:baseline;\">4 Cores</span>&nbsp;(4 Threads), de&nbsp;<span style=\"font-weight:600;margin:0px;padding:0px;border:0px;font-style:inherit;font-variant:inherit;font-size:inherit;line-height:inherit;font-family:inherit;vertical-align:baseline;\">6&nbsp;Mo de cache&nbsp;</span>de niveau 3 et de&nbsp;<span style=\"font-weight:600;margin:0px;padding:0px;border:0px;font-style:inherit;font-variant:inherit;font-size:inherit;line-height:inherit;font-family:inherit;vertical-align:baseline;\">fréquences Turbo pouvant atteindre 4.2 GHz</span>.&nbsp;<br>&nbsp;</div>\r\n<div style=\"margin:0px;padding:0px;border:0px;font-size:13px;line-height:inherit;font-family:Montserrat, sans-serif;vertical-align:baseline;color:#505050;text-align:justify;background-color:#ffffff;\">Performances exceptionnelles dans les Jeux, VR ultra-immersive ou multitâche intensif, les processeurs Intel Core de 9ème génération sont conçus pour tous les usages. L\'Intel Core i3-9100F est&nbsp;<span style=\"font-weight:600;margin:0px;padding:0px;border:0px;font-style:inherit;font-variant:inherit;font-size:inherit;line-height:inherit;font-family:inherit;vertical-align:baseline;\">dépourvu de contrôleur graphique intégré&nbsp;</span>généralement peu utililisé par les gamers. Vous disposez ainsi d\'une plus grande flexibilité dans le choix la&nbsp;carte graphique adaptée à vos exigences.</div>', ''),
(45, 'intel core i7-9700k (3.6 ghz / 4.9 ghz)', 8, 2, '69900', 'intel', 3, 0, 0, 0.2, 0, '', '<table class=\"fpDescTb fpDescTbPub\" style=\"padding:0px;border-spacing:0px;border-collapse:collapse;font-size:12px;margin:.5em 0px 1em;color:#323232;font-family:Arial, Verdana, Helvetica, sans-serif;\"><tbody style=\"letter-spacing:0px;margin:0px;padding:0px;\"><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><th colspan=\"2\" style=\"letter-spacing:0px;margin:0px;padding:.4em 0px;font-size:1.2em;text-align:left;border-bottom:1px solid #ccd3dd;\">Informations générales sur le produit</th></tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Marque</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\"><span style=\"letter-spacing:0px;margin:0px;padding:0px;\"><a href=\"https://www.cdiscount.com/m-1069-intel.html\" title=\"Intel\" style=\"letter-spacing:0px;margin:0px;padding:0px;color:#096ec8;\">Intel</a></span>&nbsp;</td>\r\n</tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Nom du produit</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\">Processeur Intel Core i7 9700K&nbsp;</td>\r\n</tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Catégorie</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\">PROCESSEUR&nbsp;</td>\r\n</tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><th colspan=\"2\" style=\"letter-spacing:0px;margin:0px;padding:.4em 0px;font-size:1.2em;text-align:left;border-bottom:1px solid #ccd3dd;\">Général</th></tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Type de produit</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\">Processeur&nbsp;</td>\r\n</tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><th colspan=\"2\" style=\"letter-spacing:0px;margin:0px;padding:.4em 0px;font-size:1.2em;text-align:left;border-bottom:1px solid #ccd3dd;\">Processeur</th></tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Nombre de coeurs</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\">8 coeurs&nbsp;</td>\r\n</tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Nbre de processeurs</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\">1&nbsp;</td>\r\n</tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Port de processeur compatible</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\">LGA1151 Socket&nbsp;</td>\r\n</tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Caractéristiques architecturales</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\">Technologie Intel Turbo Boost&nbsp;2.0, Intel Optane Memory Supported&nbsp;</td>\r\n</tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Détails de la mémoire cache</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\">12 Mo&nbsp;</td>\r\n</tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Cache</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\">12 Mo&nbsp;</td>\r\n</tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Vitesse maximale en mode Turbo</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\">4.9 GHz&nbsp;</td>\r\n</tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Nombre de filetages</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\">8 filetages&nbsp;</td>\r\n</tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Enveloppe thermique</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\">95 W&nbsp;</td>\r\n</tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Type - Format</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\">Intel Core i7 9700K (9ème génération)&nbsp;</td>\r\n</tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Procédé de fabrication</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\">14 nm&nbsp;</td>\r\n</tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Fréquence d\'horloge</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\">3.6 GHz&nbsp;</td>\r\n</tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Configurations PCI Express</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\">1x16, 2x8, 1x8+2x4&nbsp;</td>\r\n</tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Nombre de voies PCI Express</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\">16&nbsp;</td>\r\n</tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Révision PCI Express</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\">3.0&nbsp;</td>\r\n</tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><th colspan=\"2\" style=\"letter-spacing:0px;margin:0px;padding:.4em 0px;font-size:1.2em;text-align:left;border-bottom:1px solid #ccd3dd;\">Graphiques intégrés</th></tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Résolution maximale prise en charge</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\">4096x2304@24Hz (HDMI), 4096x2304@60Hz (eDP), 4096x2304@60Hz (DP)&nbsp;</td>\r\n</tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Taille de mémoire maximale de prise en charge</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\">64 Go&nbsp;</td>\r\n</tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><th colspan=\"2\" style=\"letter-spacing:0px;margin:0px;padding:.4em 0px;font-size:1.2em;text-align:left;border-bottom:1px solid #ccd3dd;\">Divers</th></tr><tr style=\"letter-spacing:0px;margin:0px;padding:0px;\"><td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;background-color:#f0f0f7;width:320px;\">Type d\'emballage</td>\r\n<td style=\"letter-spacing:0px;margin:0px;padding:.5em 1em;border-spacing:0px;border-collapse:separate;border-bottom:1px solid #ccd3dd;\">Intel Boxed&nbsp;</td>\r\n</tr></tbody></table>'),
(46, 'amd ryzen 3 3200g wraith stealth edition (3.6 ghz / 4 ghz)', 14, 0, '17500', 'amd', 3, 0, 0, NULL, 1, '', ''),
(47, 'gigabyte b450m ds3h', 20, 0, '13700', 'gigabyte', 4, 0, 0, NULL, 1, '', ''),
(48, 'msi b450m-a pro max', 32, 0, '16900', 'msi', 4, 0, 0, NULL, 0, '', ''),
(49, 'gigabyte geforce gtx 1650 windforce oc 4g', 21, 0, '31900', 'gigabyte', 6, 0, 0, NULL, 1, '', ''),
(50, 'microsoft xbox one s 1tb console - white', 42, 0, '42000', 'xbox', 38, 0, 0, NULL, 1, '', ''),
(51, 'samsung galaxy s9 g960u 64gb unlocked gsm 4g lte', 9, 0, '99900', 'samsung', 27, 0, 0, NULL, 1, '  ', '  '),
(52, 'apple iphone 11 pro max (64gb) - space gray', 13, 0, '139990', 'apple', 36, 0, 0, NULL, 1, '', ''),
(55, 'Apple MacBook Pro', 6, 0, '320000', 'apple', 3, 0, 0, NULL, 1, '<p>The best for the brightest</p>', '<p>pretty powerfull</p>'),
(56, 'Razer Kraken Gaming Headset', 12, 0, '19000', 'razer', 1, 0, 0, NULL, 1, '<p>The Headset for Esports Pros</p>', '<p>The Headset for Esports Pros</p>\r\n<p>&nbsp;</p>'),
(57, 'Nintendo Switch', 20, 0, '35000', 'Nintendo', 39, 0, 0, NULL, 1, '<p>The games you want, wherever you are</p>\r\n<p>&nbsp;</p>', '<p>The games you want, wherever you are</p>\r\n<p>&nbsp;</p>'),
(58, 'Razer BlackWidow Mechanical Keyboard', 25, 0, '12000', 'razer', 17, 0, 0, NULL, 1, '<p>Meet the iconic mechanical gaming keyboard</p>\r\n<p>&nbsp;</p>', '<p>Meet the iconic mechanical gaming keyboard</p>\r\n<p>&nbsp;</p>'),
(59, 'jkbjk', 88, 0, '888', ',jjnjkj', 3, 0, 0, 0, 0, 'jnmnnmnmn', ',mbmbjkbjbkj'),
(60, 'jkbjk', 8, 0, '8', 'ssaa', 3, 0, 0, NULL, 1, 'thucfhjhjhbbhj', 'nmbhbjhjbhbhj'),
(61, 'Iphone 13', 5, 0, '50', 'Iphone', 36, 0, 0, 0.01, 0, 'this iphone 13 series is a good qualty', 'High hd camera, A1 processor');

-- --------------------------------------------------------

--
-- Table structure for table `article_review`
--

CREATE TABLE `article_review` (
  `article_id` int(4) NOT NULL,
  `user_id` int(4) NOT NULL,
  `article_review_id` int(11) NOT NULL,
  `article_review_title` varchar(255) NOT NULL,
  `article_review_body` text NOT NULL,
  `article_review_rating` int(1) NOT NULL,
  `article_review_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `article_review`
--

INSERT INTO `article_review` (`article_id`, `user_id`, `article_review_id`, `article_review_title`, `article_review_body`, `article_review_rating`, `article_review_date`) VALUES
(33, 1, 14, 'not bad', '30fps but its ok i guess', 3, '2020-07-17'),
(33, 1, 15, 'bad', 'pc is better lol', 1, '2020-07-17'),
(35, 1, 16, 'Realy good', 'its good', 5, '2020-07-17'),
(33, 1, 17, 'than', 'it is a good product and i like it\r\n', 5, '2023-11-29');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `cart_id` int(4) NOT NULL,
  `article_id` int(4) NOT NULL,
  `article_quantity` int(5) NOT NULL,
  `current_discount` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`cart_id`, `article_id`, `article_quantity`, `current_discount`) VALUES
(63, 1, 1, 0.1),
(64, 1, 1, 0.1),
(65, 1, 1, 0.1),
(67, 31, 1, NULL),
(68, 1, 2, 0.1),
(69, 33, 1, 0.15),
(70, 33, 1, 0.15),
(71, 34, 1, NULL),
(72, 1, 2, 0.1),
(73, 34, 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `category_id` int(4) NOT NULL,
  `category_name` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`category_id`, `category_name`) VALUES
(1, 'PC Parts'),
(2, 'Desktop PCs'),
(3, 'Laptops'),
(4, 'Phones'),
(5, 'Monitors'),
(6, 'Devices'),
(7, 'Printers'),
(8, 'Consoles');

-- --------------------------------------------------------

--
-- Table structure for table `order`
--

CREATE TABLE `order` (
  `cart_id` int(4) NOT NULL,
  `user_id` int(4) NOT NULL,
  `cart_date` date DEFAULT NULL,
  `payment_method` text NOT NULL,
  `shipping_address` text NOT NULL,
  `status` varchar(100) DEFAULT 'undefined'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `order`
--

INSERT INTO `order` (`cart_id`, `user_id`, `cart_date`, `payment_method`, `shipping_address`, `status`) VALUES
(63, 18, '2024-01-05', 'Khalti', 'sanobharyang', 'undefined'),
(64, 18, '2024-01-08', 'Khalti', 'lolang', 'shipping'),
(65, 18, '2024-02-16', 'on_delivery', 'sanobharyang', 'shipped'),
(67, 18, '2024-02-19', 'Khalti', 'Lamatar', 'pending'),
(68, 18, '2024-02-20', 'on_delivery', 'lalan', 'shipped'),
(69, 18, '2024-02-24', 'Khalti', 'raniban', 'shipping'),
(70, 19, '2024-02-24', 'Khalti', 'america', 'canceled'),
(71, 18, '2024-03-02', 'Khalti', 'raniban', 'shipping'),
(72, 18, '2024-03-03', 'Khalti', 'lalan', 'undefined'),
(73, 18, '2024-03-05', 'Khalti', 'sanobharyang', 'shipped');

-- --------------------------------------------------------

--
-- Table structure for table `sub_category`
--

CREATE TABLE `sub_category` (
  `sub_category_id` int(4) NOT NULL,
  `category_id` int(4) NOT NULL,
  `sub_category_name` varchar(122) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `sub_category`
--

INSERT INTO `sub_category` (`sub_category_id`, `category_id`, `sub_category_name`) VALUES
(1, 6, 'Headphones and earphones'),
(2, 6, ' Mouse'),
(3, 1, 'Processors'),
(4, 1, 'Motherboards'),
(5, 1, 'RAM'),
(6, 1, 'Graphics Cards\r\n'),
(7, 1, 'Storage'),
(8, 1, 'Cooling'),
(9, 1, 'Cases'),
(10, 1, 'PSU'),
(16, 6, 'Mouse pads'),
(17, 6, 'Keyboards'),
(18, 6, 'Controllers'),
(19, 6, 'Microphones'),
(20, 6, 'Chairs'),
(21, 2, 'Gamer'),
(22, 2, 'Work'),
(23, 2, 'Simple'),
(24, 3, '15 inch'),
(25, 3, '16 inch'),
(26, 3, '17 inch'),
(27, 4, 'Android'),
(28, 4, 'Simple'),
(29, 5, 'HD'),
(30, 5, 'Full HD'),
(31, 5, 'Ultra Wide'),
(32, 5, '4K'),
(33, 7, 'Normal'),
(34, 7, 'Laser'),
(35, 7, 'Photocopier'),
(36, 4, 'Iphone'),
(37, 8, 'Playstation'),
(38, 8, 'Xbox'),
(39, 8, 'Nintendo'),
(40, 6, 'Flashdisk');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `user_id` int(4) NOT NULL,
  `first_name` varchar(155) NOT NULL,
  `last_name` varchar(155) NOT NULL,
  `email` varchar(155) NOT NULL,
  `password` varchar(100) NOT NULL,
  `address` varchar(155) DEFAULT NULL,
  `phone_number` varchar(155) DEFAULT NULL,
  `birth_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`user_id`, `first_name`, `last_name`, `email`, `password`, `address`, `phone_number`, `birth_date`) VALUES
(1, 'ADMIN', 'AYAN', 'admin', '$2y$10$OVOp28ZwK5WICjdQpfaCiOY.cLfIkjTup2RmBQFbBBPvef/FpcijW', NULL, NULL, NULL),
(17, 'Angil', 'Bohara', 'angilbohara123@gmail.com', '$2y$10$jQcrm0ytYPqAIPfJm0yRD.xkYPNmig96t1w9EgaSSYRcDVrv/2o96', NULL, NULL, NULL),
(18, 'Ayan', 'Bohara', 'ayan@gmail.com', '$2y$10$XSRIPDYUJOsgaH2mf5YQweLLZdWZCuDbE56lMUoWvdMGxUcAIfpZa', NULL, NULL, NULL),
(19, 'test', 'test', 'test@gmail.com', '$2y$10$qzex11m2Bd3wtjQSgRlrkunpU6YK9WbcYgJhlb7aClgwdpKWkCW8m', 'america', 'america', '2002-01-01');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`admin_id`),
  ADD KEY `persone_id` (`user_id`);

--
-- Indexes for table `article`
--
ALTER TABLE `article`
  ADD PRIMARY KEY (`article_id`),
  ADD KEY `id_sou_cat` (`sub_category_id`);

--
-- Indexes for table `article_review`
--
ALTER TABLE `article_review`
  ADD PRIMARY KEY (`article_review_id`),
  ADD KEY `article_id` (`article_id`),
  ADD KEY `person_id` (`user_id`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD KEY `c_id` (`cart_id`),
  ADD KEY `id_p` (`article_id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `order`
--
ALTER TABLE `order`
  ADD PRIMARY KEY (`cart_id`),
  ADD KEY `p_id` (`user_id`);

--
-- Indexes for table `sub_category`
--
ALTER TABLE `sub_category`
  ADD PRIMARY KEY (`sub_category_id`),
  ADD KEY `id_cat` (`category_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `admin_id` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `article`
--
ALTER TABLE `article`
  MODIFY `article_id` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- AUTO_INCREMENT for table `article_review`
--
ALTER TABLE `article_review`
  MODIFY `article_review_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `category_id` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `order`
--
ALTER TABLE `order`
  MODIFY `cart_id` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- AUTO_INCREMENT for table `sub_category`
--
ALTER TABLE `sub_category`
  MODIFY `sub_category_id` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `user_id` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admin`
--
ALTER TABLE `admin`
  ADD CONSTRAINT `admin_persone` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`);

--
-- Constraints for table `article`
--
ALTER TABLE `article`
  ADD CONSTRAINT `produit_sou_cat` FOREIGN KEY (`sub_category_id`) REFERENCES `sub_category` (`sub_category_id`);

--
-- Constraints for table `article_review`
--
ALTER TABLE `article_review`
  ADD CONSTRAINT `article_review` FOREIGN KEY (`article_id`) REFERENCES `article` (`article_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `article_review_person` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`cart_id`) REFERENCES `order` (`cart_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`article_id`) REFERENCES `article` (`article_id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Constraints for table `order`
--
ALTER TABLE `order`
  ADD CONSTRAINT `order_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`);

--
-- Constraints for table `sub_category`
--
ALTER TABLE `sub_category`
  ADD CONSTRAINT `sou_cat_cat` FOREIGN KEY (`category_id`) REFERENCES `category` (`category_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

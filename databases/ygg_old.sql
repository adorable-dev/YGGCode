-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 20, 2025 at 05:57 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ygg`
--

-- --------------------------------------------------------

--
-- Table structure for table `actions_staff`
--

CREATE TABLE `actions_staff` (
  `id` int(11) NOT NULL,
  `action_details` varchar(255) DEFAULT NULL,
  `type` smallint(11) DEFAULT NULL,
  `target_id` int(11) DEFAULT NULL,
  `user` int(11) DEFAULT NULL,
  `previous_state` int(11) DEFAULT NULL,
  `to_state` int(11) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `note` text DEFAULT NULL,
  `date` int(11) DEFAULT NULL,
  `comments_count` int(11) DEFAULT 0,
  `is_open` smallint(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `parent` int(11) NOT NULL DEFAULT 0,
  `torrents` int(11) NOT NULL DEFAULT 0,
  `order` int(11) DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `parent`, `torrents`, `order`, `icon`) VALUES
(2139, 'Audio', 0, 56332, 3, 'fa fa-music'),
(2140, 'eBook', 0, 64298, 2, 'fa fa-book'),
(2141, 'Emulation', 0, 681, 10, 'fa fa-android'),
(2142, 'Jeu vidéo', 0, 28105, 5, 'fa fa-gamepad'),
(2143, 'GPS', 0, 290, 9, 'fa fa-map-marker'),
(2144, 'Application', 0, 15538, 6, 'fa fa-windows'),
(2145, 'Film/Vidéo', 0, 203885, 1, 'fa fa-film'),
(2147, 'Karaoké', 2139, 2806, NULL, NULL),
(2148, 'Musique', 2139, 271399, NULL, NULL),
(2149, 'Samples', 2139, 1197, NULL, NULL),
(2150, 'Podcast Radio', 2139, 2871, NULL, NULL),
(2151, 'Audio', 2140, 17127, NULL, NULL),
(2152, 'Bds', 2140, 25148, NULL, NULL),
(2153, 'Comics', 2140, 8891, NULL, NULL),
(2154, 'Livres', 2140, 118750, NULL, NULL),
(2155, 'Mangas', 2140, 13294, NULL, NULL),
(2156, 'Presse', 2140, 79830, NULL, NULL),
(2157, 'Emulateurs', 2141, 702, NULL, NULL),
(2158, 'Roms', 2141, 2090, NULL, NULL),
(2159, 'Linux', 2142, 1265, NULL, NULL),
(2160, 'MacOS', 2142, 2035, NULL, NULL),
(2161, 'Windows', 2142, 65001, NULL, NULL),
(2162, 'Microsoft', 2142, 2133, NULL, NULL),
(2163, 'Nintendo', 2142, 17636, NULL, NULL),
(2164, 'Sony', 2142, 8223, NULL, NULL),
(2165, 'Smartphone', 2142, 1347, NULL, NULL),
(2166, 'Tablette', 2142, 20, NULL, NULL),
(2167, 'Autre', 2142, 6427, NULL, NULL),
(2168, 'Applications', 2143, 151, NULL, NULL),
(2169, 'Cartes', 2143, 2646, NULL, NULL),
(2170, 'Divers', 2143, 312, NULL, NULL),
(2171, 'Linux', 2144, 1079, NULL, NULL),
(2172, 'MacOS', 2144, 6921, NULL, NULL),
(2173, 'Windows', 2144, 38682, NULL, NULL),
(2174, 'Smartphone', 2144, 6120, NULL, NULL),
(2175, 'Tablette', 2144, 35, NULL, NULL),
(2176, 'Formation', 2144, 10469, NULL, NULL),
(2177, 'Autre', 2144, 6319, NULL, NULL),
(2178, 'Animation', 2145, 45856, NULL, NULL),
(2179, 'Animation Série', 2145, 108225, NULL, NULL),
(2180, 'Concert', 2145, 18856, NULL, NULL),
(2181, 'Documentaire', 2145, 70040, NULL, NULL),
(2182, 'Emission TV', 2145, 59852, NULL, NULL),
(2183, 'Film', 2145, 366613, NULL, NULL),
(2184, 'Série TV', 2145, 243426, NULL, NULL),
(2185, 'Spectacle', 2145, 10866, NULL, NULL),
(2186, 'Sport', 2145, 39811, NULL, NULL),
(2187, 'Vidéo-clips', 2145, 1774, NULL, NULL),
(2188, 'XXX', 0, 40133, 4, 'fa fa-xxx'),
(2189, 'Films', 2188, 114936, NULL, NULL),
(2190, 'Hentai', 2188, 3510, NULL, NULL),
(2191, 'Images', 2188, 6411, NULL, NULL),
(2200, 'Imprimante 3D', 0, 3580, 8, NULL),
(2201, 'Objets', 2200, 830, NULL, NULL),
(2202, 'Personnages', 2200, 2750, NULL, NULL),
(2300, 'Nulled', 0, 1114, 7, NULL),
(2301, 'Wordpress', 2300, 807, NULL, NULL),
(2302, 'Scripts PHP & CMS', 2300, 208, NULL, NULL),
(2303, 'Mobile', 2300, 0, NULL, NULL),
(2304, 'Divers', 2300, 99, NULL, NULL),
(2401, 'Ebooks', 2188, 1474, NULL, NULL),
(2402, 'Jeux', 2188, 1431, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `category_fields`
--

CREATE TABLE `category_fields` (
  `id` int(11) NOT NULL,
  `guid` int(11) DEFAULT NULL,
  `fields` tinytext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `category_fields`
--

INSERT INTO `category_fields` (`id`, `guid`, `fields`) VALUES
(1, 2147, '1'),
(3, 2148, '6,7,8,9'),
(4, 2149, '10,11'),
(5, 2150, '12,13'),
(6, 2151, '14,15,16,17'),
(7, 2152, '18,19,20'),
(8, 2153, '18,19,20'),
(9, 2154, '18,19,20'),
(10, 2155, '18,19,20'),
(11, 2156, '18,19,20'),
(12, 2157, '21'),
(13, 2158, '21'),
(14, 2159, '16,22'),
(15, 2160, '16,22'),
(16, 2161, '16,22'),
(17, 2162, '23,16,22'),
(18, 2163, '24,16,22'),
(19, 2164, '25,16,22'),
(20, 2165, '16,26,22'),
(21, 2166, '16,26,22'),
(22, 2167, '16,22'),
(23, 2168, '27'),
(24, 2177, '28,16'),
(25, 2171, '28,16'),
(26, 2172, '28,16'),
(27, 2173, '28,16'),
(28, 2174, '28,16,26'),
(29, 2175, '28,16,26'),
(30, 2176, '28,16'),
(31, 2178, '29,30,31,32,33'),
(32, 2179, '34,35,29,30,31,32,33'),
(33, 2180, '29,30,31,32'),
(34, 2181, '29,30,31,32,33'),
(35, 2182, '34,35,29,30,31,32,33'),
(36, 2183, '29,30,31,32,33'),
(37, 2184, '34,35,29,30,31,32,33'),
(38, 2185, '29,30,31,32,33'),
(39, 2186, '29,30,31,32'),
(40, 2187, '29,30,31,32'),
(41, 2301, '37');

-- --------------------------------------------------------

--
-- Table structure for table `category_fields_details`
--

CREATE TABLE `category_fields_details` (
  `id` int(11) NOT NULL,
  `multiple` smallint(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `values` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `category_fields_details`
--

INSERT INTO `category_fields_details` (`id`, `multiple`, `name`, `values`) VALUES
(1, 0, 'type', 'Audio + Texte,Vidéo + Sous-titrage'),
(6, 0, 'format', 'Aac (M4a),Ac3,Aif,Alac (M4a),Bluray Pure Audio,Dsd,Dts,Flac (16 bit),Flac (24 bit),Monkey\'s Audio,Mp3,Mpc,Ogg,Samples,Wav,Wavpack,Wma'),
(7, 0, 'qualite', 'Bluray Audio,Cd,Sacd,Vinyle,Web'),
(8, 0, 'type', 'Album,Bande originale de film/jeu,Discographie,Ep,Intégrale/Coffret,Live/Concert,Mix/Medley,Piste audio de film,Radio'),
(9, 1, 'genre', 'Acid house,Acid jazz,Africaine,Alternative,Ambiance,B.O/OST de film,B.O/OST de jeu vidéo,Baroque,Black metal,Blues,Boogie,Bossa nova,Britpop,Celtique,Chill out,Cirque,Classique,Comédie musicale,Compilation,Concerto,Country,Créole,Dance Pop,Dark Metal,Death metal,Disco,Divers,Doom Metal,Drum & bass,Drumstep,Dubstep,East Coast,Electro,Electro House,Electronique,Enfants,Eurodance,Experimental,Flamenco,Folk,Folk Pop,Free Jazz & Avant-garde,Funk,Fusion,Fusion & Jazz,G-funk,Gangsta rap,Garage,Gospel,Gothique,Grind Core,Grunge,Hard Core,Hard Rock,Hard Rock Metal,Heavy Metal,Hip-Hop,House,Humour,Hymnes,Indie,Indie dance,Industriel,Instrumental,Intelligent Dance Music,Jazz,Jump Up,Jungle,Kiosque,Latin Jazz,Lecture,Liquidstep,Médiéval,Metal,Metal progressif,Moombahton,Motown,Musique sacrée,Musiques du monde,Musiques militaires,New age,New wave,Nu Disco,Old School,Oldies,Opéra et voix,Pièce,Pop,Pop Électro,Pop R&B,Pop Reggae,Pop Rock,Popcorn,Post-Rock,Progressive House,Punk,R&B,Radio,Rag time,Raggamuffin,Rap,Reggae,Relaxation,Remix,Rock,Rock alternatif,Rock gothique,Rock hardcore,Rock progressif,Roots,Rythm and blues,Salsa,Samba,Shoegaze,Ska,Soul,Speed Metal,Symphonie,Techno,Thrash,Trance,Trap,Tribal,Trip-hop,Underground,Variété française,Variété internationale,Vocal & Traditionnel,West Coast,Zeuhl,Zouk'),
(10, 0, 'format', 'Aac (M4a),Ac3,Aif,Alac (M4a),Bluray Pure Audio,Dsd,Dts,Flac (16 bit),Flac (24 bit),Monkey\'s Audio,Mp3,Mpc,Ogg,Samples,Wav,Wavpack,Wma'),
(11, 1, 'genre', 'Acid house,Acid jazz,Africaine,Alternative,Ambiance,B.O/OST de film,B.O/OST de jeu vidéo,Baroque,Black metal,Blues,Boogie,Bossa nova,Britpop,Celtique,Chill out,Cirque,Classique,Comédie musicale,Compilation,Concerto,Country,Créole,Dance Pop,Dark Metal,Death metal,Disco,Divers,Doom Metal,Drum & bass,Drumstep,Dubstep,East Coast,Electro,Electro House,Electronique,Enfants,Eurodance,Experimental,Flamenco,Folk,Folk Pop,Free Jazz & Avant-garde,Funk,Fusion,Fusion & Jazz,G-funk,Gangsta rap,Garage,Gospel,Gothique,Grind Core,Grunge,Hard Core,Hard Rock,Hard Rock Metal,Heavy Metal,Hip-Hop,House,Humour,Hymnes,Indie,Indie dance,Industriel,Instrumental,Intelligent Dance Music,Jazz,Jump Up,Jungle,Kiosque,Latin Jazz,Lecture,Liquidstep,Médiéval,Metal,Metal progressif,Moombahton,Motown,Musique sacrée,Musiques du monde,Musiques militaires,New age,New wave,Nu Disco,Old School,Oldies,Opéra et voix,Pièce,Pop,Pop Électro,Pop R&B,Pop Reggae,Pop Rock,Popcorn,Post-Rock,Progressive House,Punk,R&B,Radio,Rag time,Raggamuffin,Rap,Reggae,Relaxation,Remix,Rock,Rock alternatif,Rock gothique,Rock hardcore,Rock progressif,Roots,Rythm and blues,Salsa,Samba,Shoegaze,Ska,Soul,Speed Metal,Symphonie,Techno,Thrash,Trance,Trap,Tribal,Trip-hop,Underground,Variété française,Variété internationale,Vocal & Traditionnel,West Coast,Zeuhl,Zouk'),
(12, 0, 'format', 'Aac (M4a),Ac3,Aif,Alac (M4a),Bluray Pure Audio,Dsd,Dts,Flac (16 bit),Flac (24 bit),Monkey\'s Audio,Mp3,Mpc,Ogg,Samples,Wav,Wavpack,Wma'),
(13, 1, 'genre', 'Humour,Littéraire,Loisirs,Musical,Politique/Société,Radio Libre,Sciences,Sports'),
(14, 0, 'format', 'Aac (M4a),Ac3,Aif,Alac (M4a),Bluray Pure Audio,Dsd,Dts,Flac (16 bit),Flac (24 bit),Monkey\'s Audio,Mp3,Mpc,Ogg,Samples,Wav,Wavpack,Wma'),
(15, 0, 'type', 'Album,Bande originale de film/jeu,Discographie,Ep,Intégrale/Coffret,Live/Concert,Mix/Medley,Piste audio de film,Radio'),
(16, 0, 'langue', 'Anglais,Français,Japonais,Multi (Français inclus)'),
(17, 1, 'genre', 'Actualités,Animaux,Art,Astrologie,Auto-Moto-Véhicules,Aventure,Beauté,Bien-être,Biographie,Bricolage,Cinéma,Comédie,Conte,Cuisine et Vin,Décoration,Dictionnaire,Droit,Economie,Encyclopédies,Esotérisme,Fantastique,Fantasy,Guerre,Heroic Fantasy,Histoire,Humour,Informatique,Internet,Jardinage,Jeunesse,Jeux vidéo,Journalisme,Linguistique,Littérature,Loisir,Manuel,Médecine,Musique,Nature,Nouvelles,Paranormal,Parascolaire,Partitions,Philosophie,Photos,Poésie,Polar,Policier,Politique,Professionnel,Religion,Roman,Santé,Science,Science humaine,Science-fiction,Scolaire,Société,Spiritualité,Sport,Suspense,Technique,Terreur,Théâtre,Thriller,Tourisme,Vie pratique,Voyage'),
(18, 0, 'format', 'Azw,Cb7,Cba,Cbr,Cbt,Cbz,Djvu,Doc,ePub,Jpg,Mobi,Pdf,Png,Prc'),
(19, 0, 'langue', 'Anglais,Français,Japonais,Multi (Français inclus)'),
(20, 1, 'genre', 'Actualités,Animaux,Art,Astrologie,Auto-Moto-Véhicules,Aventure,Beauté,Bien-être,Biographie,Bricolage,Cinéma,Comédie,Conte,Cuisine et Vin,Décoration,Dictionnaire,Droit,Economie,Encyclopédies,Esotérisme,Fantastique,Fantasy,Guerre,Heroic Fantasy,Histoire,Humour,Informatique,Internet,Jardinage,Jeunesse,Jeux vidéo,Journalisme,Linguistique,Littérature,Loisir,Manuel,Médecine,Musique,Nature,Nouvelles,Paranormal,Parascolaire,Partitions,Philosophie,Photos,Poésie,Polar,Policier,Politique,Professionnel,Religion,Roman,Santé,Science,Science humaine,Science-fiction,Scolaire,Société,Spiritualité,Sport,Suspense,Technique,Terreur,Théâtre,Thriller,Tourisme,Vie pratique,Voyage'),
(21, 0, 'systeme', 'Amstrad CPC,Amstrad GX-4000,Amstrad PCW,Apple I,Apple II,Apple III,Apple Macintosh,Apple PowerMac,Atari 2600,Atari 7800,Atari Falcon,Atari Jaguar,Atari Jaguar II,Atari Lynx,Atari Lynx II,Atari ST,Atari TT,Autres,Coleco Arcade,Coleco Colecovision,Coleco Gemini,Coleco PlayPal,Coleco Quiz Wiz,Colecovision Adam,Commodore 128,Commodore 64,Commodore Amiga,Commodore Amiga CD32,Commodore Amiga CDTV,Commodore C64,GamePark GP2X,GamePark GP32,GamePark GPI,GamePark XGP,Magnavox/Philips CD-i,Magnavox/Philips Videopac,Milton Bradley Microvision,Milton Bradley Vectrex,MSX MSX,Multiple Machines,NEC CoreGrafX,NEC PC-Engine,NEC PC-FX,NEC SuperGrafX,NEC TurboGrafx,Nintendo Game Boy,Nintendo Game Boy Advance,Nintendo GameCube,Nintendo NES,Nintendo Nintendo 64,Nintendo Super Nintendo,Nintendo Virtual Boy,Nokia N-Gage,Nokia N-Gage QD,Oric Atmos,Oric Oric,Origin 2000,Sega Dreamcast,Sega Game Gear,Sega Master System,Sega Megadrive,Sega Saturn,Sinclair ZX Spectrum,Sinclair ZX80,Sinclair ZX81,SNK Neo-Geo,SNK Neo-Geo Pocket,Sony PlayStation,The DO Company DO,Thomson MO5,Thomson TO16,Thomson TO7,Thomson TO8,Thomson TO9,VTech V.Smile,VTech V.Smile Pocket'),
(22, 1, 'genre', 'Action,Aventure,Beat\'em all,City Builder,Combat,Course,Crack,DLC,Educatif,Flipper,FPS,Gestion,hack\'n slash,Infiltration,Jeu de Rôle,Ludo-Educatif,MMO,Objets cachés,Party Game,Plates-formes,Point\'n\'Click,Puzzle-Game,Réflexion,Roguelike,Rythme,Shoot\'em up,Simulation,Sport,Stratégie,Survival-Horror,Tactique,Tower Defense,TPS,Update,Visual Novel,Wargame'),
(23, 0, 'console', 'Xbox,Xbox 360,Xbox One'),
(24, 0, 'console', '3Ds,Ds,Gamecube,Wii,WiiU,Switch'),
(25, 0, 'console', 'Playstation,Playstation2,Playstation3,Playstation4,Playstation5,Psp,Vita'),
(26, 0, 'systeme', 'Androïd,Bada,iOS,MeeGo,RIM,Symbian,WebOS,Windows Mobile,Windows RT'),
(27, 0, 'systeme', 'Garmin,Mio,Navigon,Navteq,Tomtom'),
(28, 1, 'genre', 'Accessibilité,Administration,Agenda,Album et visionneuse,Animation 2D et 3D,Animaux,Anonymat,Anti-spam,Anti-spyware,Anti-trojan,Antivirus,Architecture,Aspiration de site,Astrologie et voyance,Astronomie et espace,Audio,Automobile,Bricolage,Bureautique,CAO et PAO,Client FTP,Codec,Commerce électronique,Communauté,Communication,Compression,Comptabilité,Contrôle parental,Courrier,Crack,Cryptage et sécurité,Cuisine,Développement,Développement WEB,Editeur de site,Edition multimédia,Education et scolarité,Electronique,Firewall,Firmware,Généalogie,Géographie,Gestionnaire de fichiers,Gestionnaire de sites,Graphisme,Gravure,Lecteur multimédia,Loader,Maison,Météo,Musique,Navigateur Web,Nettoyage et Optimisation,Organiseur,Partage de fichiers,Permis,Photographie,Planification,Reconnaisance,Référencement,Registre,Réseau,Santé,Sauvegarde,Science,Serveur FTP,Sport,Système,Système d\'exploitation,Traducteur,Utilitaire,Vidéo,Wallpaper,Webcam'),
(29, 1, 'langue', 'Anglais,Français (VFF/Truefrench),Muet,Multi (Français inclus),Multi (Québécois inclus),Québécois (VFQ/French),VFSTFR,VOSTFR'),
(30, 0, 'qualite', 'BDrip/BRrip [Rip SD (non HD) depuis Bluray ou HDrip],Bluray 4K [Full ou Remux],Bluray [Full],Bluray [Remux],DVD-R 5 [DVD < 4.37GB],DVD-R 9 [DVD > 4.37GB],DVDrip [Rip depuis DVD-R],HDrip 1080 [Rip HD depuis Bluray],HDrip 4k [Rip HD 4k depuis source 4k],HDrip 720 [Rip HD depuis Bluray],TVrip [Rip SD (non HD) depuis Source Tv HD/SD],TVripHD 1080 [Rip HD depuis Source Tv HD],TvripHD 4k [Rip HD 4k depuis Source Tv 4k],TVripHD 720 [Rip HD depuis Source Tv HD],VCD/SVCD/VHSrip,Web-Dl,Web-Dl 1080,Web-Dl 4K,Web-Dl 720,WEBrip,WEBrip 1080,WEBrip 4K,WEBrip 720'),
(31, 1, 'systeme', 'Nintendo Ds/3Ds,PC/Platine/Lecteur Multimédia/etc,Smartphone/Tablette/PSP/PSVita'),
(32, 0, 'type', '2D (Standard),3D Converti (Non officiel/Amateur),3D Converti (Post-Production),3D Natif (Production)'),
(33, 1, 'genre', 'Action,Animalier,Animation,Arts,Arts Martiaux,Aventure,Ballet,Biopic,Chorégraphie,Classique,Comédie,Comédie dramatique,Court-métrage,Culinaire,Danse contemporaine,Découverte,Divers,Documentaire,Drame,Enquête,Epouvante & Horreur,Espionnage,Famille,Fantastique,Fiction,Film Noir,Gore,Guerre,Historique,Humour,Intéractif,Judiciaire,Litterature,Manga,Musical,Nanar,Nature,Opéra,Opéra Rock,Pédagogie,Péplum,Philosophie,Policier,Politique & Géopolitique,Religions & Croyances,Romance,Santé & Bien-être,Science fiction,Sciences & Technologies,Société,Sports & Loisirs,Télé-Réalité,Théatre,Thriller,Variétés TV,Voyages & Tourisme,Western'),
(34, 0, 'episode', ' Saison complète,Episode 01,Episode 02,Episode 03,Episode 04,Episode 05,Episode 06,Episode 07,Episode 08,Episode 09,Episode 10,Episode 11,Episode 12,Episode 13,Episode 14,Episode 15,Episode 16,Episode 17,Episode 18,Episode 19,Episode 20,Episode 21,Episode 22,Episode 23,Episode 24,Episode 25,Episode 26,Episode 27,Episode 28,Episode 29,Episode 30,Episode 31,Episode 32,Episode 33,Episode 34,Episode 35,Episode 36,Episode 37,Episode 38,Episode 39,Episode 40,Episode 41,Episode 42,Episode 43,Episode 44,Episode 45,Episode 46,Episode 47,Episode 48,Episode 49,Episode 50,Episode 51,Episode 52,Episode 53,Episode 54,Episode 55,Episode 56,Episode 57,Episode 58,Episode 59,Episode 60,Non communiqué'),
(35, 0, 'saison', ' Série intégrale,Hors saison,Non communiqué,Saison 01,Saison 02,Saison 03,Saison 04,Saison 05,Saison 06,Saison 07,Saison 08,Saison 09,Saison 10,Saison 11,Saison 12,Saison 13,Saison 14,Saison 15,Saison 16,Saison 17,Saison 18,Saison 19,Saison 20,Saison 21,Saison 22,Saison 23,Saison 24,Saison 25,Saison 26,Saison 27,Saison 28,Saison 29,Saison 30'),
(37, 0, 'type', 'Thème,Plugin');

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` int(11) NOT NULL,
  `guid` int(11) DEFAULT NULL,
  `publisher` varchar(255) DEFAULT NULL,
  `publish_date` int(11) DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `last_edit_date` int(11) DEFAULT NULL,
  `ip` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `flagged_users`
--

CREATE TABLE `flagged_users` (
  `id` int(11) NOT NULL,
  `ip` varchar(255) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `timestamp` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invites`
--

CREATE TABLE `invites` (
  `id` int(11) NOT NULL,
  `invoice_id` int(11) NOT NULL DEFAULT 0,
  `from_user` int(11) NOT NULL DEFAULT 0,
  `created_user` int(11) NOT NULL DEFAULT 0,
  `invite_code` varchar(100) NOT NULL,
  `used` smallint(6) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `locked_torrents`
--

CREATE TABLE `locked_torrents` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `torrent_id` int(11) DEFAULT NULL,
  `date` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `message_object` varchar(255) DEFAULT NULL,
  `starter_publisher_id` int(11) DEFAULT 0,
  `last_publisher_id` int(11) DEFAULT NULL,
  `last_publish_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `recipients` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Triggers `messages`
--
DELIMITER $$
CREATE TRIGGER `update_count_pm` AFTER INSERT ON `messages` FOR EACH ROW BEGIN
       UPDATE users SET count_pm = count_pm + 1 WHERE id = NEW.starter_publisher_id;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `messages_auto`
--

CREATE TABLE `messages_auto` (
  `id` int(11) NOT NULL,
  `type` smallint(255) NOT NULL DEFAULT 0,
  `author` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `publish_date` int(11) NOT NULL,
  `instant_publish` smallint(255) NOT NULL DEFAULT 0,
  `periodicity` varchar(50) DEFAULT NULL,
  `views` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `messages_auto_views`
--

CREATE TABLE `messages_auto_views` (
  `id` int(11) NOT NULL,
  `guid` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `date` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `messages_replies`
--

CREATE TABLE `messages_replies` (
  `id` int(11) NOT NULL,
  `parent_message_id` int(11) DEFAULT NULL,
  `message_body` text DEFAULT NULL,
  `publisher_id` int(11) DEFAULT NULL,
  `publish_date` timestamp NULL DEFAULT current_timestamp(),
  `state` smallint(6) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Triggers `messages_replies`
--
DELIMITER $$
CREATE TRIGGER `update_message_stats` AFTER INSERT ON `messages_replies` FOR EACH ROW BEGIN
       UPDATE messages SET last_publisher_id = NEW.publisher_id, last_publish_date = CURRENT_TIMESTAMP() WHERE id = NEW.parent_message_id;
       UPDATE messages_users SET is_read = 0 WHERE parent_message_id = NEW.parent_message_id AND user_id != NEW.publisher_id AND is_read != 0 AND state = 0;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `messages_users`
--

CREATE TABLE `messages_users` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `parent_message_id` int(11) DEFAULT NULL,
  `state` smallint(6) DEFAULT 0,
  `is_read` smallint(6) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Triggers `messages_users`
--
DELIMITER $$
CREATE TRIGGER `counter_pm` AFTER UPDATE ON `messages_users` FOR EACH ROW BEGIN  
IF NEW.is_read != OLD.is_read THEN
	IF NEW.is_read = 0 THEN 
		UPDATE users SET unread_pm = unread_pm + 1 WHERE id = NEW.user_id;
	ELSE 
		UPDATE users SET unread_pm = unread_pm - 1 WHERE id = NEW.user_id;
	END IF;
END IF;

IF NEW.state != OLD.state THEN
	IF OLD.is_read = 0 THEN
		UPDATE users SET unread_pm = unread_pm - 1 WHERE id = NEW.user_id;
	END IF;
END IF;


END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE `news` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `date` int(11) DEFAULT NULL,
  `guid` int(11) DEFAULT NULL,
  `state` smallint(6) DEFAULT 0,
  `nkey` tinytext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notes`
--

CREATE TABLE `notes` (
  `id` int(11) NOT NULL,
  `torrent` int(11) DEFAULT NULL,
  `author_id` int(11) DEFAULT NULL,
  `author` varchar(255) NOT NULL,
  `note` tinytext DEFAULT NULL,
  `date` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notes_comments`
--

CREATE TABLE `notes_comments` (
  `id` int(11) NOT NULL,
  `guid` int(11) DEFAULT NULL,
  `publisher` varchar(255) DEFAULT NULL,
  `publish_date` int(11) DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `last_edit_date` int(11) DEFAULT NULL,
  `is_staff` smallint(6) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `event` varchar(40) DEFAULT NULL,
  `guid` int(11) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `date` int(11) DEFAULT NULL,
  `state` smallint(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `invoice_id` varchar(100) NOT NULL,
  `invoice_page` varchar(255) NOT NULL,
  `processor` varchar(50) NOT NULL,
  `user_id` int(11) NOT NULL,
  `created` int(11) NOT NULL,
  `amount` float NOT NULL DEFAULT 0,
  `package` varchar(50) NOT NULL,
  `paid` smallint(6) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders_tracking`
--

CREATE TABLE `orders_tracking` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `payment` varchar(255) NOT NULL,
  `nickname` varchar(255) NOT NULL,
  `downloaded` bigint(20) NOT NULL,
  `uploaded` bigint(20) NOT NULL,
  `ratio` decimal(10,3) NOT NULL,
  `can_leech` int(11) NOT NULL DEFAULT 0,
  `created_at` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `id` int(11) NOT NULL,
  `reason` text DEFAULT NULL,
  `type` smallint(6) DEFAULT NULL,
  `target` int(11) DEFAULT NULL,
  `date` int(11) DEFAULT NULL,
  `guid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `requests`
--

CREATE TABLE `requests` (
  `id` int(11) NOT NULL,
  `payload` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` int(11) NOT NULL,
  `event` varchar(255) NOT NULL,
  `ih` varchar(255) NOT NULL,
  `date` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `event`, `ih`, `date`) VALUES
(1, 'login', '38ded891c8ec91b44fca9f652f35d3ae', 1742611535),
(2, 'login', '38ded891c8ec91b44fca9f652f35d3ae', 1742611564),
(3, 'login', '38ded891c8ec91b44fca9f652f35d3ae', 1742611625),
(4, 'login', '38ded891c8ec91b44fca9f652f35d3ae', 1742611728);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `value` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sphinx_index_meta`
--

CREATE TABLE `sphinx_index_meta` (
  `index_name` varchar(50) NOT NULL COMMENT 'Unique name of sphinx index',
  `max_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Max id of records indexed',
  `last_update` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Timestamp when last update'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Tracks the date and time for the table which is indexed in Sphinx. Updated by sphinx indexer.' ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `stats`
--

CREATE TABLE `stats` (
  `id` int(11) NOT NULL,
  `guid` int(11) NOT NULL,
  `seed` int(11) NOT NULL,
  `leech` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `torrents`
--

CREATE TABLE `torrents` (
  `id` int(11) NOT NULL,
  `hash_info` varchar(255) NOT NULL,
  `category_slug` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `size` bigint(20) NOT NULL,
  `age` int(11) NOT NULL,
  `description` text NOT NULL,
  `trackers` longtext NOT NULL,
  `magnet` longtext DEFAULT NULL,
  `files` longtext DEFAULT NULL,
  `parent_category` int(11) NOT NULL,
  `category` int(11) NOT NULL,
  `publish_date` int(11) DEFAULT NULL,
  `uploader` int(11) NOT NULL,
  `seed` int(11) DEFAULT 0,
  `leech` int(11) DEFAULT 0,
  `completed` int(11) NOT NULL DEFAULT 0,
  `date_stats_update` int(11) NOT NULL,
  `file_key` varchar(255) DEFAULT NULL,
  `file_nfo` varchar(255) NOT NULL,
  `comments_count` int(11) DEFAULT 0,
  `state` smallint(6) NOT NULL DEFAULT 0,
  `last_edit` int(11) NOT NULL,
  `last_note` int(11) NOT NULL,
  `verified` smallint(6) NOT NULL DEFAULT 0,
  `tags` text DEFAULT NULL,
  `options` text DEFAULT NULL,
  `approves` int(11) DEFAULT 0,
  `disapproves` int(11) DEFAULT 0,
  `is_exclusivity` smallint(6) DEFAULT 0,
  `release_date` int(11) DEFAULT 0,
  `is_rewarded` smallint(11) DEFAULT 0,
  `correction_request` smallint(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `torrent_edits`
--

CREATE TABLE `torrent_edits` (
  `id` int(11) NOT NULL,
  `guid` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `user` varchar(255) DEFAULT NULL,
  `edit_date` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `rank` smallint(6) NOT NULL DEFAULT 0,
  `nickname` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `pass` text NOT NULL,
  `salt` text DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `age` varchar(11) NOT NULL,
  `gender` smallint(6) NOT NULL,
  `country` varchar(255) NOT NULL,
  `profile_desc` text NOT NULL,
  `join_date` int(11) DEFAULT NULL,
  `last_activity_date` int(11) NOT NULL DEFAULT 0,
  `last_comment_date` int(11) DEFAULT 0,
  `passkey` varchar(255) DEFAULT NULL,
  `reset_token` varchar(40) NOT NULL,
  `notified` int(11) NOT NULL DEFAULT 0,
  `ban` smallint(6) NOT NULL DEFAULT 0,
  `ban_reason` text NOT NULL,
  `allow_porn` smallint(6) NOT NULL DEFAULT 0,
  `view_disabled_announce` smallint(6) DEFAULT 0,
  `torrent_pass` varchar(32) NOT NULL,
  `torrent_pass_version` int(11) NOT NULL DEFAULT 0,
  `can_leech` tinyint(4) NOT NULL DEFAULT 1,
  `downloaded` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `uploaded` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `download_multiplier` float NOT NULL DEFAULT 1,
  `upload_multiplier` float NOT NULL DEFAULT 1,
  `end_freeleech` int(11) NOT NULL DEFAULT 0,
  `favourites` text DEFAULT NULL,
  `last_comment_timestamp` int(11) DEFAULT 0,
  `downloads` text DEFAULT NULL,
  `is_valid` smallint(6) DEFAULT 0,
  `token_validation` varchar(255) DEFAULT NULL,
  `notifications` int(11) DEFAULT 0,
  `validations` text DEFAULT NULL,
  `flagged` int(11) DEFAULT 0,
  `sanctions` text DEFAULT NULL,
  `forum_id` int(11) DEFAULT 0,
  `settings` text DEFAULT NULL,
  `ignored` text DEFAULT NULL,
  `count_pm` int(11) DEFAULT 0,
  `unread_pm` int(11) DEFAULT 0,
  `status_auto_messages` text DEFAULT NULL,
  `unread_auto_pm` int(11) NOT NULL DEFAULT 0,
  `tokens` int(11) NOT NULL DEFAULT 0,
  `is_donator` smallint(6) DEFAULT 0,
  `tracker_id` smallint(6) DEFAULT -1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `rank`, `nickname`, `email`, `pass`, `salt`, `avatar`, `age`, `gender`, `country`, `profile_desc`, `join_date`, `last_activity_date`, `last_comment_date`, `passkey`, `reset_token`, `notified`, `ban`, `ban_reason`, `allow_porn`, `view_disabled_announce`, `torrent_pass`, `torrent_pass_version`, `can_leech`, `downloaded`, `uploaded`, `download_multiplier`, `upload_multiplier`, `end_freeleech`, `favourites`, `last_comment_timestamp`, `downloads`, `is_valid`, `token_validation`, `notifications`, `validations`, `flagged`, `sanctions`, `forum_id`, `settings`, `ignored`, `count_pm`, `unread_pm`, `status_auto_messages`, `unread_auto_pm`, `tokens`, `is_donator`, `tracker_id`) VALUES
(3, 0, 'Kono_yaro', 'kanekissou@gmail.com', 'f7384e172a95ed0009fc13c684a08020963bed28adcdaee3e49c137feb83daad59ae2bd80455c884ea7e7ed0a78bdb9a7c02c6308ed43161cfdf3f5aa40a5248', '5d0e8aef61262413f8c2603b1e5f2f00b898e9ef60f8f6a023c2917278712abec31abd8c94457595e6e34367a097a980cd6d66bc877e8c9245fa826abcc9b18b', NULL, '', 0, '', '', 1561901466, 1742608709, 0, NULL, '', 0, 0, '', 0, 0, 'Ji3tnk7907sXRVNJCJhekVeVKjprWmC0', 0, 1, 553802751286, 9636443242819, 1, 1, 0, '[\"686388\",\"1267713\"]', 0, '{\"torrent_1089371\":1742095023,\"torrent_653104\":1742096853,\"torrent_802363\":1742097419,\"torrent_78352\":1742098367,\"torrent_907140\":1742098854,\"torrent_52522\":1742098887,\"torrent_367732\":1742099077}', 1, NULL, 0, '{\"torrent_1128483\":\"2\"}', 0, NULL, 337752, '{\"pm\":{\"enable\":true,\"condition_sender_age\":\"2weeks\"},\"enable_at_content\":false,\"anonymous_upload\":false,\"disable_history\":false,\"restrict_comments\":false}', NULL, 1, 0, '{\"message_16\":1695928498}', 1, 0, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `users_fp`
--

CREATE TABLE `users_fp` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `fp` varchar(255) NOT NULL,
  `date` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `virwox_transactions`
--

CREATE TABLE `virwox_transactions` (
  `id` int(11) NOT NULL,
  `offer` int(11) NOT NULL,
  `transaction_id` varchar(255) NOT NULL,
  `date_validation` int(11) NOT NULL,
  `user_id_validation` int(11) NOT NULL,
  `status` smallint(6) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `web3_stats`
--

CREATE TABLE `web3_stats` (
  `id` int(11) NOT NULL,
  `wallet_type` varchar(50) NOT NULL,
  `user_agent` text NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `session_id` varchar(128) NOT NULL,
  `timestamp` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `xbt_announce_log`
--

CREATE TABLE `xbt_announce_log` (
  `id` bigint(20) NOT NULL,
  `ipa` int(10) UNSIGNED NOT NULL,
  `port` int(11) NOT NULL,
  `event` int(11) NOT NULL,
  `info_hash` binary(20) NOT NULL,
  `peer_id` binary(20) NOT NULL,
  `downloaded` bigint(20) UNSIGNED NOT NULL,
  `left0` bigint(20) UNSIGNED NOT NULL,
  `uploaded` bigint(20) UNSIGNED NOT NULL,
  `uid` int(11) NOT NULL,
  `mtime` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `xbt_config`
--

CREATE TABLE `xbt_config` (
  `name` varchar(255) NOT NULL,
  `value` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `xbt_config`
--

INSERT INTO `xbt_config` (`name`, `value`) VALUES
('torrent_pass_private_key', 'qby7Tjjp5jgKJLT7qVRr09ex8jH'),
('announce_interval', '2400'),
('auto_register', '0'),
('debug', '0'),
('anonymous_announce', '0'),
('listen_port', '8080'),
('anonymous_scrape', '0'),
('log_announce', '0'),
('clean_up_interval', '60'),
('table_users', 'users'),
('column_users_uid', 'id'),
('table_files', 'xbt_files'),
('table_files_users', 'xbt_files_users'),
('column_files_fid', 'fid');

-- --------------------------------------------------------

--
-- Table structure for table `xbt_deny_from_hosts`
--

CREATE TABLE `xbt_deny_from_hosts` (
  `begin` int(10) UNSIGNED NOT NULL,
  `end` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `xbt_files`
--

CREATE TABLE `xbt_files` (
  `fid` int(11) NOT NULL,
  `info_hash` binary(20) NOT NULL,
  `leechers` int(11) NOT NULL DEFAULT 0,
  `seeders` int(11) NOT NULL DEFAULT 0,
  `completed` int(11) NOT NULL DEFAULT 0,
  `flags` int(11) NOT NULL DEFAULT 0,
  `mtime` int(11) NOT NULL,
  `ctime` int(11) NOT NULL,
  `download_multiplier` float NOT NULL DEFAULT 1,
  `upload_multiplier` float NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `xbt_files_users`
--

CREATE TABLE `xbt_files_users` (
  `tid` int(11) NOT NULL,
  `uid` int(11) NOT NULL,
  `active` tinyint(4) NOT NULL,
  `announced` int(11) NOT NULL,
  `completed` int(11) NOT NULL,
  `downloaded` bigint(20) UNSIGNED NOT NULL,
  `left` bigint(20) UNSIGNED NOT NULL,
  `uploaded` bigint(20) UNSIGNED NOT NULL,
  `mtime` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `actions_staff`
--
ALTER TABLE `actions_staff`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_index` (`user`),
  ADD KEY `target_id_index` (`target_id`),
  ADD KEY `date_index` (`date`),
  ADD KEY `type_index` (`type`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `category_fields`
--
ALTER TABLE `category_fields`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `category_fields_details`
--
ALTER TABLE `category_fields_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `guid` (`guid`),
  ADD KEY `publisher` (`publisher`);

--
-- Indexes for table `flagged_users`
--
ALTER TABLE `flagged_users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `invites`
--
ALTER TABLE `invites`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `locked_torrents`
--
ALTER TABLE `locked_torrents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messages_auto`
--
ALTER TABLE `messages_auto`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `messages_auto_views`
--
ALTER TABLE `messages_auto_views`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `messages_replies`
--
ALTER TABLE `messages_replies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messages_users`
--
ALTER TABLE `messages_users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notes`
--
ALTER TABLE `notes`
  ADD PRIMARY KEY (`id`,`author`);

--
-- Indexes for table `notes_comments`
--
ALTER TABLE `notes_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `guid` (`guid`),
  ADD KEY `publisher` (`publisher`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_id` (`invoice_id`);

--
-- Indexes for table `orders_tracking`
--
ALTER TABLE `orders_tracking`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `requests`
--
ALTER TABLE `requests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ih` (`ih`(191));

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sphinx_index_meta`
--
ALTER TABLE `sphinx_index_meta`
  ADD PRIMARY KEY (`index_name`) USING BTREE;

--
-- Indexes for table `stats`
--
ALTER TABLE `stats`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `torrents`
--
ALTER TABLE `torrents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `uploader` (`uploader`),
  ADD KEY `publish_date` (`publish_date`),
  ADD KEY `seed` (`seed`),
  ADD KEY `leech` (`leech`),
  ADD KEY `name` (`name`),
  ADD KEY `size` (`size`),
  ADD KEY `category` (`category`),
  ADD KEY `parent_category` (`parent_category`),
  ADD KEY `state` (`state`),
  ADD KEY `is_exclusivity` (`is_exclusivity`);

--
-- Indexes for table `torrent_edits`
--
ALTER TABLE `torrent_edits`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nickname` (`nickname`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `rank` (`rank`),
  ADD KEY `stats_index` (`uploaded`,`downloaded`),
  ADD KEY `token_validation` (`token_validation`),
  ADD KEY `reset_token` (`reset_token`);

--
-- Indexes for table `users_fp`
--
ALTER TABLE `users_fp`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fp` (`fp`(191));

--
-- Indexes for table `virwox_transactions`
--
ALTER TABLE `virwox_transactions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `web3_stats`
--
ALTER TABLE `web3_stats`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `xbt_announce_log`
--
ALTER TABLE `xbt_announce_log`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `xbt_files`
--
ALTER TABLE `xbt_files`
  ADD PRIMARY KEY (`fid`),
  ADD UNIQUE KEY `info_hash` (`info_hash`),
  ADD KEY `info_hash_2` (`info_hash`);

--
-- Indexes for table `xbt_files_users`
--
ALTER TABLE `xbt_files_users`
  ADD UNIQUE KEY `fid` (`tid`,`uid`),
  ADD KEY `uid` (`uid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `actions_staff`
--
ALTER TABLE `actions_staff`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2403;

--
-- AUTO_INCREMENT for table `category_fields`
--
ALTER TABLE `category_fields`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `category_fields_details`
--
ALTER TABLE `category_fields_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `flagged_users`
--
ALTER TABLE `flagged_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invites`
--
ALTER TABLE `invites`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `locked_torrents`
--
ALTER TABLE `locked_torrents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages_auto`
--
ALTER TABLE `messages_auto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages_auto_views`
--
ALTER TABLE `messages_auto_views`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages_replies`
--
ALTER TABLE `messages_replies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages_users`
--
ALTER TABLE `messages_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `news`
--
ALTER TABLE `news`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notes`
--
ALTER TABLE `notes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notes_comments`
--
ALTER TABLE `notes_comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders_tracking`
--
ALTER TABLE `orders_tracking`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `requests`
--
ALTER TABLE `requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sessions`
--
ALTER TABLE `sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `stats`
--
ALTER TABLE `stats`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `torrents`
--
ALTER TABLE `torrents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `torrent_edits`
--
ALTER TABLE `torrent_edits`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users_fp`
--
ALTER TABLE `users_fp`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `virwox_transactions`
--
ALTER TABLE `virwox_transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `web3_stats`
--
ALTER TABLE `web3_stats`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `xbt_announce_log`
--
ALTER TABLE `xbt_announce_log`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `xbt_files`
--
ALTER TABLE `xbt_files`
  MODIFY `fid` int(11) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

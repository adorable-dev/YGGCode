-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 04, 2026 at 09:27 PM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `torrent`
--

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
(2139, 'Audio', 0, 70038, 3, 'fa fa-music'),
(2140, 'eBook', 0, 83230, 2, 'fa fa-book'),
(2141, 'Emulation', 0, 1045, 10, 'fa fa-android'),
(2142, 'Jeu vidéo', 0, 36636, 5, 'fa fa-gamepad'),
(2143, 'GPS', 0, 361, 9, 'fa fa-map-marker'),
(2144, 'Application', 0, 19017, 6, 'fa fa-windows'),
(2145, 'Film/Vidéo', 0, 279230, 1, 'fa fa-film'),
(2147, 'Karaoké', 2139, 2831, NULL, NULL),
(2148, 'Musique', 2139, 284895, NULL, NULL),
(2149, 'Samples', 2139, 1233, NULL, NULL),
(2150, 'Podcast Radio', 2139, 3020, NULL, NULL),
(2151, 'Audio', 2140, 19127, NULL, NULL),
(2152, 'Bds', 2140, 26899, NULL, NULL),
(2153, 'Comics', 2140, 9461, NULL, NULL),
(2154, 'Livres', 2140, 125989, NULL, NULL),
(2155, 'Mangas', 2140, 14265, NULL, NULL),
(2156, 'Presse', 2140, 86231, NULL, NULL),
(2157, 'Emulateurs', 2141, 862, NULL, NULL),
(2158, 'Roms', 2141, 2294, NULL, NULL),
(2159, 'Linux', 2142, 1615, NULL, NULL),
(2160, 'MacOS', 2142, 2285, NULL, NULL),
(2161, 'Windows', 2142, 70527, NULL, NULL),
(2162, 'Microsoft', 2142, 2170, NULL, NULL),
(2163, 'Nintendo', 2142, 18306, NULL, NULL),
(2164, 'Sony', 2142, 8537, NULL, NULL),
(2165, 'Smartphone', 2142, 1350, NULL, NULL),
(2166, 'Tablette', 2142, 20, NULL, NULL),
(2167, 'Autre', 2142, 7808, NULL, NULL),
(2168, 'Applications', 2143, 151, NULL, NULL),
(2169, 'Cartes', 2143, 2707, NULL, NULL),
(2170, 'Divers', 2143, 322, NULL, NULL),
(2171, 'Linux', 2144, 1141, NULL, NULL),
(2172, 'MacOS', 2144, 7208, NULL, NULL),
(2173, 'Windows', 2144, 40619, NULL, NULL),
(2174, 'Smartphone', 2144, 6290, NULL, NULL),
(2175, 'Tablette', 2144, 44, NULL, NULL),
(2176, 'Formation', 2144, 11054, NULL, NULL),
(2177, 'Autre', 2144, 6748, NULL, NULL),
(2178, 'Animation', 2145, 48501, NULL, NULL),
(2179, 'Animation Série', 2145, 117472, NULL, NULL),
(2180, 'Concert', 2145, 20111, NULL, NULL),
(2181, 'Documentaire', 2145, 75639, NULL, NULL),
(2182, 'Emission TV', 2145, 65615, NULL, NULL),
(2183, 'Film', 2145, 392957, NULL, NULL),
(2184, 'Série TV', 2145, 262915, NULL, NULL),
(2185, 'Spectacle', 2145, 11599, NULL, NULL),
(2186, 'Sport', 2145, 44024, NULL, NULL),
(2187, 'Vidéo-clips', 2145, 1831, NULL, NULL),
(2188, 'XXX', 0, 51862, 4, 'fa fa-xxx'),
(2189, 'Films', 2188, 124582, NULL, NULL),
(2190, 'Hentai', 2188, 3710, NULL, NULL),
(2191, 'Images', 2188, 7394, NULL, NULL),
(2200, 'Imprimante 3D', 0, 4665, 8, NULL),
(2201, 'Objets', 2200, 984, NULL, NULL),
(2202, 'Personnages', 2200, 3681, NULL, NULL),
(2300, 'Nulled', 0, 1478, 7, NULL),
(2301, 'Wordpress', 2300, 1151, NULL, NULL),
(2302, 'Scripts PHP & CMS', 2300, 214, NULL, NULL),
(2303, 'Mobile', 2300, 1, NULL, NULL),
(2304, 'Divers', 2300, 112, NULL, NULL),
(2401, 'Ebooks', 2188, 2037, NULL, NULL),
(2402, 'Jeux', 2188, 1768, NULL, NULL);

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

--
-- Indexes for dumped tables
--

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
-- AUTO_INCREMENT for dumped tables
--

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
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

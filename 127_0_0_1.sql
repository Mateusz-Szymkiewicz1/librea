-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Lis 27, 2026 at 10:58 PM
-- Wersja serwera: 10.4.32-MariaDB
-- Wersja PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `librea`
--
DROP DATABASE IF EXISTS `librea`;
CREATE DATABASE IF NOT EXISTS `librea` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `librea`;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `authors`
--

CREATE TABLE `authors` (
  `id` int(11) NOT NULL,
  `birth` text NOT NULL,
  `death` text NOT NULL,
  `description` text NOT NULL,
  `photo` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `authors`
--

INSERT INTO `authors` (`id`, `birth`, `death`, `description`, `photo`) VALUES
(8, '997', '999', 'asdasdasd', '97d5de06b8b640785c67cf4ce5e4d0a71750451850560.jpg'),
(9, '', '', '', ''),
(13, '', '', '', ''),
(14, '1985', '', 'Mira Vale writes fictional stories about observatories, memory, and quiet magic. Seed dataset entry.', ''),
(15, '1979', '', 'Elias North writes fictional stories about remote roads and small-town mysteries. Seed dataset entry.', ''),
(16, '1982', '', 'Nora Fielding writes fictional stories about paper, rivers, and second chances. Seed dataset entry.', ''),
(17, '1990', '', 'Tamsin Reed writes fictional stories set in rain-soaked villages and old gardens. Seed dataset entry.', ''),
(18, '1977', '', 'Orin Bell writes fictional stories about curious machines and the people who repair them. Seed dataset entry.', ''),
(19, '1988', '', 'Selene Hart writes fictional stories about moonlit greenhouses and hidden rooms. Seed dataset entry.', ''),
(20, '1981', '', 'Rowan March writes fictional stories about orchards, maps, and family histories. Seed dataset entry.', ''),
(21, '1975', '', 'Ivo Calder writes fictional stories about quiet engines and journeys through strange places. Seed dataset entry.', ''),
(22, '1992', '', 'Lena Frost writes fictional stories in letters exchanged across long winters. Seed dataset entry.', ''),
(23, '1980', '', 'Ansel Wren writes fictional stories about houses that remember their inhabitants. Seed dataset entry.', ''),
(24, '1987', '', 'Cora Finch writes fictional stories about gardens, stars, and unlikely discoveries. Seed dataset entry.', ''),
(25, '1978', '', 'Dorian Lake writes fictional mysteries set in archives and blue-hour streets. Seed dataset entry.', ''),
(26, '1984', '', 'Maeve Hollow writes fictional stories about lanterns and the folklore of small towns. Seed dataset entry.', ''),
(27, '1976', '', 'Soren Pike writes fictional stories about signals, mountains, and distant trains. Seed dataset entry.', ''),
(28, '1991', '', 'Elara Voss writes fictional stories about glass, flight, and unusual atlases. Seed dataset entry.', ''),
(29, '1983', '', 'Bram Alder writes fictional stories about rivers, stone bridges, and old promises. Seed dataset entry.', ''),
(30, '1989', '', 'Juniper Hale writes fictional stories about museums and the small things people keep. Seed dataset entry.', ''),
(31, '1974', '', 'Theo Marlow writes fictional stories about summer, books, and the passage of time. Seed dataset entry.', ''),
(32, '1986', '', 'Iris Fen writes fictional stories about echoes, fields, and forgotten music. Seed dataset entry.', ''),
(33, '1980', '', 'Callum Snow writes fictional stories about winter observatories and remote communities. Seed dataset entry.', '');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `authors_aliases`
--

CREATE TABLE `authors_aliases` (
  `id` int(11) NOT NULL,
  `name` text NOT NULL,
  `author` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `authors_aliases`
--

INSERT INTO `authors_aliases` (`id`, `name`, `author`) VALUES
(5, 'George Orwell', 9),
(16, 'Honore de Balzac', 8),
(17, 'Honoré de Balzac', 8),
(18, 'Margaret Mitchell', 13),
(19, 'Mira Vale', 14),
(20, 'Elias North', 15),
(21, 'Nora Fielding', 16),
(22, 'Tamsin Reed', 17),
(23, 'Orin Bell', 18),
(24, 'Selene Hart', 19),
(25, 'Rowan March', 20),
(26, 'Ivo Calder', 21),
(27, 'Lena Frost', 22),
(28, 'Ansel Wren', 23),
(29, 'Cora Finch', 24),
(30, 'Dorian Lake', 25),
(31, 'Maeve Hollow', 26),
(32, 'Soren Pike', 27),
(33, 'Elara Voss', 28),
(34, 'Bram Alder', 29),
(35, 'Juniper Hale', 30),
(36, 'Theo Marlow', 31),
(37, 'Iris Fen', 32),
(38, 'Callum Snow', 33);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `banned`
--

CREATE TABLE `banned` (
  `id` int(11) NOT NULL,
  `email` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `banned`
--

INSERT INTO `banned` (`id`, `email`) VALUES
(1, 'asdqwe@asdd.pl'),
(2, 'asdasd@ASD.PL');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `books`
--

CREATE TABLE `books` (
  `id` int(11) NOT NULL,
  `tytul` text NOT NULL,
  `autor` text NOT NULL,
  `rok` text NOT NULL,
  `strony` int(11) NOT NULL,
  `opis` text NOT NULL,
  `tagi` text NOT NULL,
  `okladka` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`id`, `tytul`, `autor`, `rok`, `strony`, `opis`, `tagi`, `okladka`) VALUES
(1, 'Lost Illusions', 'Honoré de Balzac', '1837', 623, 'Handsome would-be poet Lucien Chardon is poor and naive, but highly ambitious. Failing to make his name in his dull provincial hometown, he is taken up by a patroness, the captivating married woman Madame de Bargeton, and prepares to forge his way in the glamorous beau monde of Paris. But Lucien has entered a world far more dangerous than he realized, as Madame de Bargeton\'s reputation becomes compromised and the fickle, venomous denizens of the courts and salons conspire to keep him out of their ranks. Lucien eventually learns that, wherever he goes, talent counts for nothing in comparison to money, intrigue and unscrupulousness. Lost Illusions is one of the greatest novels in the rich procession of the Comedie humaine, Balzac\'s panoramic social and moral history of his times.', '[\"classics\"]', 'lost_illusions.png'),
(2, 'Gone with the Wind', 'Margaret Mitchell', '1936', 1056, 'Scarlett O\'Hara, the beautiful, spoiled daughter of a well-to-do Georgia plantation owner, must use every means at her disposal to claw her way out of the poverty she finds herself in after Sherman\'s March to the Sea.', '[\"classics\"]', '15cef3ae08914354ad9e5d9b9e55515e1730672127814.png'),
(3, 'Crime and Punishment', 'Fyodor Dostoevsky', '1866', 671, 'Raskolnikov, a destitute and desperate former student, wanders through the slums of St Petersburg and commits a random murder without remorse or regret. He imagines himself to be a great man, a Napoleon: acting for a higher purpose beyond conventional moral law. But as he embarks on a dangerous game of cat and mouse with a suspicious police investigator, Raskolnikov is pursued by the growing voice of his conscience and finds the noose of his own guilt tightening around his neck. Only Sonya, a downtrodden sex worker, can offer the chance of redemption.', '[\"classics\"]', 'crime_and_punishment.png'),
(4, 'The Metamorphosis', 'Franz Kafka', '1915', 201, 'It is the story of a young man who, transformed overnight into a giant beetle-like insect, becomes an object of disgrace to his family, an outsider in his own home, a quintessentially alienated man. A harrowing—though absurdly comic—meditation on human feelings of inadequacy, guilt, and isolation, The Metamorphosis has taken its place as one of the most widely read and influential works of twentieth-century fiction. As W.H. Auden wrote, \"Kafka is important to us because his predicament is the predicament of modern man.\"', '[\"classics\"]', 'metamorphosis.png'),
(5, '1984', 'George Orwell', '1949', 368, 'A masterpiece of rebellion and imprisonment where war is peace freedom is slavery and Big Brother is watching. Thought Police, Big Brother, Orwellian - these words have entered our vocabulary because of George Orwell\'s classic dystopian novel 1984. The story of one man\'s Nightmare Odyssey as he pursues a forbidden love affair through a world ruled by warring states and a power structure that controls not only information but also individual thought and memory 1984 is a prophetic haunting tale More relevant than ever before 1984 exposes the worst crimes imaginable the destruction of truth freedom and individuality.', '[\"classics\"]', '1984.png'),
(6, 'Animal Farm', 'George Orwell', '1945', 141, 'A farm is taken over by its overworked, mistreated animals. With flaming idealism and stirring slogans, they set out to create a paradise of progress, justice, and equality. Thus the stage is set for one of the most telling satiric fables ever penned –a razor-edged fairy tale for grown-ups that records the evolution from revolution against tyranny to a totalitarianism just as terrible.\r\nWhen Animal Farm was first published, Stalinist Russia was seen as its target. Today it is devastatingly clear that wherever and whenever freedom is attacked, under whatever banner, the cutting clarity and savage comedy of George Orwell’s masterpiece have a meaning and message still ferociously fresh.', '[\"classics\"]', 'animal_farm.png'),
(11, 'Eugenia Grandet', 'Honore de Balzac', '2123', 123123, 'asdasdasd', '[]', ''),
(12, 'Father Goriot', 'Honore de Balzac', '343434', 123, '', '[]', ''),
(13, 'The Lantern Archive', 'Mira Vale', '2021', 288, 'An apprentice archivist discovers that a forgotten observatory records memories as constellations.', '[\"fantasy\",\"classics\"]', ''),
(14, 'A Map of Quiet Moons', 'Mira Vale', '2019', 312, 'A cartographer follows a changing lunar map to a library hidden between distant worlds.', '[\"sci-fi\",\"poetry\"]', ''),
(15, 'The Last Orchard Train', 'Elias North', '2017', 240, 'A night train stops beside an abandoned orchard, where each passenger finds a clue to a local mystery.', '[\"thriller\",\"classics\"]', ''),
(16, 'The Observatory of Lost Hours', 'Mira Vale', '2024', 336, 'A keeper of clocks searches the observatory for an hour that vanished from every calendar.', '[\"fantasy\",\"sci-fi\"]', ''),
(17, 'A Mile Beyond the Station', 'Elias North', '2022', 264, 'A stationmaster follows a quiet railway line to a town missing from every timetable.', '[\"thriller\",\"poetry\"]', ''),
(18, 'Paper Bridges', 'Nora Fielding', '2018', 276, 'Two strangers exchange letters that slowly rebuild a bridge between their families.', '[\"classics\",\"poetry\"]', ''),
(19, 'The River Keeps Its Names', 'Nora Fielding', '2023', 304, 'A local historian traces the changing names of a river and the lives along its banks.', '[\"classics\",\"thriller\"]', ''),
(20, 'Under Cedar Rain', 'Tamsin Reed', '2020', 252, 'A gardener returns to a rain-soaked village to restore a greenhouse left behind by a friend.', '[\"classics\",\"poetry\"]', ''),
(21, 'The Garden at Low Tide', 'Tamsin Reed', '2024', 288, 'At low tide, a coastal garden reveals paths to places the village thought were lost.', '[\"fantasy\",\"thriller\"]', ''),
(22, 'The Tidal Clock', 'Orin Bell', '2016', 320, 'A clockmaker builds a device that measures time by the movement of the sea.', '[\"sci-fi\",\"classics\"]', ''),
(23, 'A Workshop for Impossible Things', 'Orin Bell', '2021', 296, 'A young mechanic inherits a workshop where every broken object has an unusual story.', '[\"fantasy\",\"sci-fi\"]', ''),
(24, 'The Moonlit Conservatory', 'Selene Hart', '2019', 280, 'A botanist discovers a conservatory whose rare plants bloom only beneath moonlight.', '[\"fantasy\",\"poetry\"]', ''),
(25, 'Glasshouse No. Seven', 'Selene Hart', '2023', 310, 'An abandoned glasshouse holds a botanical mystery spanning three generations.', '[\"thriller\",\"classics\"]', ''),
(26, 'The Orchard of Maps', 'Rowan March', '2015', 272, 'A family orchard hides maps that chart the lives of everyone who has tended it.', '[\"classics\",\"fantasy\"]', ''),
(27, 'A Compass Made of Leaves', 'Rowan March', '2020', 248, 'A child follows a handmade compass through a forest that changes with the seasons.', '[\"fantasy\",\"poetry\"]', ''),
(28, 'The Quiet Engine', 'Ivo Calder', '2018', 344, 'Passengers aboard a silent engine discover that their destination changes with each stop.', '[\"sci-fi\",\"thriller\"]', ''),
(29, 'The Long Way Through Winter', 'Ivo Calder', '2022', 326, 'A repair crew crosses a frozen country to restart a network of abandoned stations.', '[\"sci-fi\",\"classics\"]', ''),
(30, 'Winterglass Letters', 'Lena Frost', '2017', 256, 'A bundle of letters connects two families through a series of unusually long winters.', '[\"poetry\",\"classics\"]', ''),
(31, 'The Snow Between Us', 'Lena Frost', '2021', 284, 'Two neighbors uncover a decades-old promise while clearing a path after a blizzard.', '[\"classics\",\"thriller\"]', ''),
(32, 'The House Above the River', 'Ansel Wren', '2014', 300, 'A family moves into a house where every room remembers a different river journey.', '[\"fantasy\",\"classics\"]', ''),
(33, 'Rooms for the Returning', 'Ansel Wren', '2020', 318, 'A caretaker prepares a historic house for guests who have not yet arrived.', '[\"thriller\",\"fantasy\"]', ''),
(34, 'A Garden for Comets', 'Cora Finch', '2022', 292, 'An amateur astronomer plants a garden timed to the return of a rare comet.', '[\"fantasy\",\"poetry\"]', ''),
(35, 'The Seed Library', 'Cora Finch', '2019', 238, 'A village seed library becomes the key to solving a quiet disappearance.', '[\"thriller\",\"classics\"]', ''),
(36, 'The Blue Hour Ledger', 'Dorian Lake', '2016', 330, 'An archivist investigates a ledger whose entries appear only at dusk.', '[\"thriller\",\"classics\"]', ''),
(37, 'The Missing Index', 'Dorian Lake', '2023', 286, 'A cataloguer follows a trail of deliberately misplaced books through the city.', '[\"classics\",\"thriller\"]', ''),
(38, 'The Hollow Lantern', 'Maeve Hollow', '2018', 260, 'A lantern maker learns why one light in town has never gone out.', '[\"fantasy\",\"classics\"]', ''),
(39, 'Small Fires on the Hill', 'Maeve Hollow', '2024', 274, 'Neighbors share stories around a hilltop fire as an old local legend returns.', '[\"fantasy\",\"poetry\"]', ''),
(40, 'The Northbound Signal', 'Soren Pike', '2015', 342, 'A radio operator hears a signal that seems to arrive from a train not yet built.', '[\"sci-fi\",\"thriller\"]', ''),
(41, 'Three Stops to Morning', 'Soren Pike', '2021', 298, 'Three passengers share a night journey through a mountain range full of secrets.', '[\"thriller\",\"classics\"]', ''),
(42, 'The Glasswing Atlas', 'Elara Voss', '2020', 316, 'A naturalist charts the migration of luminous moths across an unfamiliar continent.', '[\"fantasy\",\"sci-fi\"]', ''),
(43, 'The River Beneath Stone', 'Bram Alder', '2017', 278, 'A bridge inspector discovers an underground river and the town built around it.', '[\"fantasy\",\"thriller\"]', ''),
(44, 'The Museum of Small Stars', 'Juniper Hale', '2022', 244, 'A museum curator gathers ordinary objects that hold extraordinary memories.', '[\"poetry\",\"classics\"]', ''),
(45, 'The Last Page in June', 'Theo Marlow', '2019', 232, 'A summer reading group finds a different ending written in each copy of one book.', '[\"thriller\",\"classics\"]', ''),
(46, 'A Field of Echoes', 'Iris Fen', '2016', 290, 'A sound archivist records a field where forgotten songs return on windy nights.', '[\"fantasy\",\"poetry\"]', ''),
(47, 'The Snowbound Observatory', 'Callum Snow', '2023', 354, 'A research team waits out a storm and discovers the observatory has a visitor.', '[\"sci-fi\",\"thriller\"]', '');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `collections`
--

CREATE TABLE `collections` (
  `id` int(11) NOT NULL,
  `user` varchar(50) NOT NULL,
  `name` text NOT NULL,
  `books` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`books`)),
  `description` text NOT NULL,
  `private` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `collections`
--

INSERT INTO `collections` (`id`, `user`, `name`, `books`, `description`, `private`) VALUES
(6, 'asd', 'asdasd', '[{\"id\":1},{\"id\":4},{\"id\":6},{\"id\":5},{\"id\":2}]', '', 0),
(10, 'asd', 'erree', '[{\"id\":6},{\"id\":2},{\"id\":1},{\"id\":5}]', 'asdasdasdasd', 0),
(14, 'asde', 'Orwell', '[{\"id\":6},{\"id\":5}]', 'ksiązki orwella. duh', 0),
(15, 'asde', 'asdasd', '[{\"id\":1},{\"id\":4},{\"id\":3},{\"id\":5},{\"id\":2}]', '', 0),
(16, 'asdfghjkl', 'asdasd', '[{\"id\":5},{\"id\":6},{\"id\":4}]', 'adsdas', 0),
(17, 'asdfghjkl', 'Balzac', '[{\"id\":1},{\"id\":12}]', '', 0),
(20, 'asdfghjkl', 'private', '[{\"id\":6},{\"id\":3},{\"id\":12}]', '', 1),
(38, 'libreaseedreader', 'Seed Reading List', '[{\"id\":13},{\"id\":14},{\"id\":15}]', 'A small fictional reading list added by the local demo seed.', 0),
(39, 'libreaseedreader06', 'Maps and Memory', '[{\"id\":26},{\"id\":44},{\"id\":16}]', 'Books about places that remember their past.', 0),
(40, 'libreaseedreader10', 'Long Journeys', '[{\"id\":17},{\"id\":47},{\"id\":18}]', 'Stories for the long way home.', 0),
(41, 'libreaseedreader09', 'Gardens After Dark', '[{\"id\":24},{\"id\":38},{\"id\":35}]', 'Gardens with a hint of mystery and magic.', 0),
(42, 'libreaseedreader03', 'Rainy Day Mysteries', '[{\"id\":15},{\"id\":40},{\"id\":36}]', 'Fictional mysteries for a quiet afternoon.', 0),
(43, 'libreaseedreader08', 'Unusual Machines', '[{\"id\":22},{\"id\":28},{\"id\":40}]', 'Inventive stories about machines and their makers.', 0),
(44, 'libreaseedreader04', 'Quiet Worlds', '[{\"id\":14},{\"id\":28},{\"id\":42}]', 'Gentle journeys through imagined places.', 0),
(45, 'libreaseedreader02', 'Night Sky Shelf', '[{\"id\":13},{\"id\":34},{\"id\":42}]', 'Stories for looking up at the night sky.', 0),
(46, 'libreaseedreader05', 'Letters and Seasons', '[{\"id\":30},{\"id\":20},{\"id\":45}]', 'Stories shaped by weather, distance, and letters.', 0),
(47, 'libreaseedreader07', 'River Stories', '[{\"id\":32},{\"id\":43},{\"id\":46}]', 'Fictional journeys beside and beneath rivers.', 0),
(48, 'asd', 'Read', '[]', 'Books you have read.', 0),
(49, 'asdasd123', 'Read', '[]', 'Books you have read.', 0),
(50, 'asdasd12e', 'Read', '[]', 'Books you have read.', 0),
(51, 'asde', 'Read', '[]', 'Books you have read.', 0),
(52, 'asdfghjkl', 'Read', '[]', 'Books you e read.havasdasd', 1),
(53, 'asdqweqwe', 'Read', '[]', 'Books you have read.', 0),
(54, 'libreaseedreader', 'Read', '[]', 'Books you have read.', 0),
(55, 'libreaseedreader02', 'Read', '[]', 'Books you have read.', 0),
(56, 'libreaseedreader03', 'Read', '[]', 'Books you have read.', 0),
(57, 'libreaseedreader04', 'Read', '[]', 'Books you have read.', 0),
(58, 'libreaseedreader05', 'Read', '[]', 'Books you have read.', 0),
(59, 'libreaseedreader06', 'Read', '[]', 'Books you have read.', 0),
(60, 'libreaseedreader07', 'Read', '[]', 'Books you have read.', 0),
(61, 'libreaseedreader08', 'Read', '[]', 'Books you have read.', 0),
(62, 'libreaseedreader09', 'Read', '[]', 'Books you have read.', 0),
(63, 'libreaseedreader10', 'Read', '[]', 'Books you have read.', 0),
(64, 'qweasd', 'Read', '[]', 'Books you have read.', 0),
(65, 'qweqwe', 'Read', '[]', 'Books you have read.', 0),
(66, 'qwerty', 'Read', '[]', 'Books you have read.', 0),
(67, 'qwertyuiop', 'Read', '[]', 'Books you have read.', 0);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `comments`
--

CREATE TABLE `comments` (
  `id` int(11) NOT NULL,
  `post` int(11) NOT NULL,
  `user` varchar(50) NOT NULL,
  `text` text NOT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `comments`
--

INSERT INTO `comments` (`id`, `post`, `user`, `text`, `date`) VALUES
(3, 11, 'asd', 'qewwqe', '2025-08-04 19:28:32'),
(7, 11, 'asdfghjkl', 'comment2', '2025-08-05 09:06:39'),
(8, 13, 'asdfghjkl', 'sddsafdsfds', '2026-10-10 17:14:28'),
(9, 35, 'libreaseedreader06', 'this shi tough', '2026-11-27 20:14:31');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `likes`
--

CREATE TABLE `likes` (
  `id` int(11) NOT NULL,
  `user` varchar(50) NOT NULL,
  `review` int(11) DEFAULT NULL,
  `collection` int(11) DEFAULT NULL,
  `quote` int(11) DEFAULT NULL,
  `post` int(11) DEFAULT NULL,
  `comment` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `likes`
--

INSERT INTO `likes` (`id`, `user`, `review`, `collection`, `quote`, `post`, `comment`) VALUES
(50, 'asd', NULL, 6, NULL, NULL, NULL),
(67, 'asdfghjkl', NULL, NULL, 19, NULL, NULL),
(84, 'qwertyuiop', 37, NULL, NULL, NULL, NULL),
(85, 'qwertyuiop', NULL, 16, NULL, NULL, NULL),
(111, 'asdfghjkl', NULL, NULL, 18, NULL, NULL),
(112, 'asdfghjkl', NULL, 16, NULL, NULL, NULL),
(127, 'qweasd', 37, NULL, NULL, NULL, NULL),
(128, 'asdfghjkl', 37, NULL, NULL, NULL, NULL),
(129, 'asdasd12e', NULL, NULL, NULL, 16, NULL),
(135, 'asdfghjkl', NULL, NULL, NULL, 11, NULL),
(139, 'asdfghjkl', NULL, NULL, NULL, NULL, 7),
(142, 'asdfghjkl', NULL, NULL, NULL, NULL, 8),
(144, 'libreaseedreader06', NULL, NULL, NULL, NULL, 9),
(145, 'libreaseedreader02', NULL, NULL, 19, NULL, NULL),
(146, 'libreaseedreader02', 37, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `neighbours`
--

CREATE TABLE `neighbours` (
  `user_id` varchar(50) NOT NULL,
  `neighbour_id` varchar(50) NOT NULL,
  `computed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `similarity_rate` decimal(10,6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `neighbours`
--

INSERT INTO `neighbours` (`user_id`, `neighbour_id`, `computed_at`, `similarity_rate`) VALUES
('libreaseedreader02', 'libreaseedreader', '2026-11-27 20:41:10', 0.516336),
('libreaseedreader02', 'libreaseedreader03', '2026-11-27 20:41:10', 0.481386),
('libreaseedreader02', 'libreaseedreader04', '2026-11-27 20:41:10', 0.565520),
('libreaseedreader02', 'libreaseedreader09', '2026-11-27 20:41:10', 0.050025),
('libreaseedreader06', 'libreaseedreader05', '2026-11-26 22:10:01', 0.599062),
('libreaseedreader06', 'libreaseedreader07', '2026-11-26 22:10:01', 0.573550);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `new_authors`
--

CREATE TABLE `new_authors` (
  `id` int(11) NOT NULL,
  `birth` text NOT NULL,
  `death` text NOT NULL,
  `description` text NOT NULL,
  `photo` text NOT NULL,
  `user` varchar(50) NOT NULL,
  `submit_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `names` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `new_books`
--

CREATE TABLE `new_books` (
  `id` int(11) NOT NULL,
  `tytul` text NOT NULL,
  `autor` text NOT NULL,
  `rok` text NOT NULL,
  `strony` int(11) NOT NULL,
  `opis` text NOT NULL,
  `tagi` text NOT NULL,
  `okladka` text NOT NULL,
  `user` varchar(50) NOT NULL,
  `submit_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `new_books`
--

INSERT INTO `new_books` (`id`, `tytul`, `autor`, `rok`, `strony`, `opis`, `tagi`, `okladka`, `user`, `submit_date`) VALUES
(27, 'asd', 'asd', 'asd', 12, '', '[\"horror\"]', '', 'asd', '2024-11-02 19:17:21'),
(28, 'asdasd', 'asdasd', 'asd', 12, '', '[]', '', 'asd', '2024-11-02 19:17:26'),
(29, 'asdasd', 'asd', 'asd', 12, '', '[]', '', 'asd', '2024-11-02 19:17:39'),
(30, 'asdasd', 'asd', '12', 12, '', '[]', '', 'asd', '2024-11-02 19:17:45'),
(31, 'asd', 'asdasd', '12', 12, '', '[]', '', 'asd', '2024-11-02 19:17:50'),
(32, 'adssad', 'asd', 'asd', 12, '', '[]', '', 'asd', '2024-11-02 19:17:56'),
(33, 'asdasd', 'asd', '1', 12, '', '[]', '', 'asd', '2024-11-02 19:31:59'),
(34, 'asd', 'asd', 'asd', 12, '', '[]', '', 'asd', '2024-11-02 19:32:05'),
(36, 'asdasd', 'asdasd', 'asd', 12, '', '[]', '9d7b6d5a4b5fecf7e0d94028e79988041730668287010.webp', 'asd', '2024-11-03 21:11:27'),
(37, 'asdasd', 'asd', '123123', 123, 'sadad', '[\"classics\"]', '', 'asdfghjkl', '2025-06-05 10:57:28'),
(38, 'asd', 'asd', 'asd', 12323, '', '[]', '0ffd533dd127c9876d39a3ce9c108e661750357031653.png', 'asdfghjkl', '2025-06-19 18:17:11');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `notes`
--

CREATE TABLE `notes` (
  `id` int(11) NOT NULL,
  `user` varchar(50) NOT NULL,
  `book` int(11) NOT NULL,
  `text` text NOT NULL,
  `page` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notes`
--

INSERT INTO `notes` (`id`, `user`, `book`, `text`, `page`) VALUES
(1, 'asdfghjkl', 6, 'gfgfhghgh', 122),
(3, 'asdfghjkl', 6, 'asdasdasd', 14),
(5, 'asdfghjkl', 4, 'niezly shit', 120);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `type` text NOT NULL,
  `text` text NOT NULL,
  `user` varchar(50) NOT NULL,
  `quote` int(11) DEFAULT NULL,
  `review` int(11) DEFAULT NULL,
  `collection` int(11) DEFAULT NULL,
  `comment` int(11) DEFAULT NULL,
  `like_from` varchar(50) DEFAULT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp(),
  `seen` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `type`, `text`, `user`, `quote`, `review`, `collection`, `comment`, `like_from`, `date`, `seen`) VALUES
(55, 'like', 'libreaseedreader02 has liked your quote.', 'asdfghjkl', 19, NULL, NULL, NULL, 'libreaseedreader02', '2026-11-27 21:04:11', 0),
(56, 'like', 'libreaseedreader02 has liked your review.', 'asdfghjkl', NULL, 37, NULL, NULL, 'libreaseedreader02', '2026-11-27 21:04:27', 1);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `posts`
--

CREATE TABLE `posts` (
  `id` int(11) NOT NULL,
  `title` text NOT NULL,
  `text` text NOT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp(),
  `thumbnail` text NOT NULL,
  `user` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `title`, `text`, `date`, `thumbnail`, `user`) VALUES
(11, 'asdasdsad', '<p><span style=\"color: rgb(212, 212, 212);\">Lorem, ipsum dolor sit amet consectetur adipisicing elit. Eligendi, adipisci consequatur totam numquam eaque minima provident vel nemo impedit illo officiis ratione doloribus rerum dignissimos ipsa? Culpa perferendis temporibus delectus, expedita nulla sit quae quo? Minus laborum, quidem ab dolores voluptatibus quaerat architecto adipisci facilis sint explicabo rerum, cum voluptates? Sunt adipisci doloremque delectus ex consequuntur explicabo officiis nobis voluptatum ipsum, corrupti soluta modi pariatur iure? Tenetur numquam temporibus pariatur! Ducimus adipisci placeat officiis voluptate! Nesciunt ducimus sit nostrum. Sapiente magni alias odit, quis ullam fugiat debitis facere omnis, aliquid tempora exercitationem veritatis veniam ipsam, rem ipsa est velit expedita.</span></p><p><br></p><p><img src=\"../../public/uploads/blog/postimg_1754235729181_0.jpg\"></p><p><br></p><p><br></p><p>Minus laborum, quidem ab dolores voluptatibus quaerat architecto adipisci facilis sint explicabo rerum, cum voluptates? Sunt adipisci doloremque delectus ex consequuntur explicabo officiis nobis voluptatum ipsum, corrupti soluta modi pariatur iure? Tenetur numquam temporibus pariatur! Ducimus adipisci placeat officiis voluptate! Nesciunt ducimus sit nostrum. Sapiente magni alias odit, quis ullam fugiat debitis facere omnis, aliquid tempora exercitationem veritatis veniam ipsam, rem ipsa est velit expedita.</p>', '2025-08-03 15:41:35', '220a17e14b1bd536c50368363c45bfd91754243175782.jpg', 'asdfghjkl'),
(13, 'asdasd', '<p>asdasdsad</p>', '2025-08-03 20:54:01', '', 'asdfghjkl'),
(14, 'qweqwewqe', '<p>qweqwe</p>', '2025-08-03 20:59:36', '', 'asdfghjkl'),
(15, 'cxvxcv', '<p>xcvcxvcxv</p>', '2025-08-03 20:59:40', '', 'asdfghjkl'),
(16, 'bnb', '<p>bnbnnm</p>', '2025-08-03 20:59:45', '', 'asdfghjkl'),
(17, 'o', '<p>o</p>', '2025-08-03 20:59:50', '', 'asdfghjkl'),
(18, 'A Small Ritual for Big Reading Goals', '<p>Choose a comfortable place, set aside a little time, and let one page lead to the next.</p><p>This fictional sample post is here to make the local demo feed feel lived in. Keep a note of a detail that surprised you, and return to it after the chapter.</p>', '2026-11-26 20:24:05', '', NULL),
(19, 'Notes from a Night Train', '<p>The best part of a night train is watching small lights appear and disappear beyond the window.</p><p>This fictional travel note collects a few reading thoughts from a long journey.</p>', '2026-11-26 20:33:33', '', NULL),
(20, 'How to Keep a Reading Journal', '<p>A useful journal does not need to be tidy. Save a question, a surprising image, or a sentence about how a chapter made you feel.</p><p>These are original demo notes for exploring the posts page.</p>', '2026-11-26 20:33:33', '', NULL),
(21, 'Three Books for a Rainy Weekend', '<p>For a rainy weekend, choose one mystery, one quiet story, and one book that takes you somewhere unfamiliar.</p><p>There is no required order; the point is to make room for a good afternoon.</p>', '2026-11-26 20:33:33', '', NULL),
(22, 'The Joy of Rereading', '<p>Returning to a familiar book can reveal how much the reader has changed.</p><p>Try noticing which details feel different this time around.</p>', '2026-11-26 20:33:33', '', NULL),
(23, 'A Shelf for Unfinished Books', '<p>An unfinished book is not a failure. Sometimes it is simply a book for another season.</p><p>This demo post celebrates reading at your own pace.</p>', '2026-11-26 20:33:33', '', NULL),
(24, 'Small Libraries, Big Worlds', '<p>A small shelf can hold an enormous range of places, voices, and ideas.</p><p>Make a list of the settings you have visited through books this year.</p>', '2026-11-26 20:33:33', '', NULL),
(25, 'Reading in Short Sessions', '<p>Ten focused minutes can be enough to return to a story and keep its thread.</p><p>Short sessions count, especially on busy days.</p>', '2026-11-26 20:33:33', '', NULL),
(26, 'A Map of Favorite Characters', '<p>Some characters stay with us because of a choice they made, not because they were perfect.</p><p>Keep a list of the decisions you still think about after finishing a book.</p>', '2026-11-26 20:33:33', '', NULL),
(27, 'What Makes a Good Book Club?', '<p>A welcoming book club makes room for different readings of the same story.</p><p>Good questions are often more useful than quick answers.</p>', '2026-11-26 20:33:33', '', NULL),
(34, 'A Small Ritual for Big Reading Goals', '<p>Choose a comfortable place, set aside a little time, and let one page lead to the next.</p><p>This fictional sample post is here to make the local demo feed feel lived in. Keep a note of a detail that surprised you, and return to it after the chapter.</p>', '2026-11-26 21:52:40', '', 'libreaseedreader'),
(35, 'Notes from a Night Train', '<p>The best part of a night train is watching small lights appear and disappear beyond the window.</p><p>This fictional travel note collects a few reading thoughts from a long journey.</p>', '2026-11-26 21:52:40', '', 'libreaseedreader02'),
(36, 'How to Keep a Reading Journal', '<p>A useful journal does not need to be tidy. Save a question, a surprising image, or a sentence about how a chapter made you feel.</p><p>These are original demo notes for exploring the posts page.</p>', '2026-11-26 21:52:40', '', 'libreaseedreader03'),
(37, 'Three Books for a Rainy Weekend', '<p>For a rainy weekend, choose one mystery, one quiet story, and one book that takes you somewhere unfamiliar.</p><p>There is no required order; the point is to make room for a good afternoon.</p>', '2026-11-26 21:52:40', '', 'libreaseedreader04'),
(38, 'The Joy of Rereading', '<p>Returning to a familiar book can reveal how much the reader has changed.</p><p>Try noticing which details feel different this time around.</p>', '2026-11-26 21:52:40', '', 'libreaseedreader05'),
(39, 'A Shelf for Unfinished Books', '<p>An unfinished book is not a failure. Sometimes it is simply a book for another season.</p><p>This demo post celebrates reading at your own pace.</p>', '2026-11-26 21:52:40', '', 'libreaseedreader06'),
(40, 'Small Libraries, Big Worlds', '<p>A small shelf can hold an enormous range of places, voices, and ideas.</p><p>Make a list of the settings you have visited through books this year.</p>', '2026-11-26 21:52:40', '', 'libreaseedreader07'),
(41, 'Reading in Short Sessions', '<p>Ten focused minutes can be enough to return to a story and keep its thread.</p><p>Short sessions count, especially on busy days.</p>', '2026-11-26 21:52:40', '', 'libreaseedreader08'),
(42, 'A Map of Favorite Characters', '<p>Some characters stay with us because of a choice they made, not because they were perfect.</p><p>Keep a list of the decisions you still think about after finishing a book.</p>', '2026-11-26 21:52:40', '', 'libreaseedreader09'),
(43, 'What Makes a Good Book Club?', '<p>A welcoming book club makes room for different readings of the same story.</p><p>Good questions are often more useful than quick answers.</p>', '2026-11-26 21:52:40', '', 'libreaseedreader10');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `quotes`
--

CREATE TABLE `quotes` (
  `id` int(11) NOT NULL,
  `user` varchar(50) NOT NULL,
  `book` int(11) NOT NULL,
  `text` text NOT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `quotes`
--

INSERT INTO `quotes` (`id`, `user`, `book`, `text`, `date`) VALUES
(2, 'qweqwe', 1, 'asdasd', '2025-08-04 19:33:41'),
(5, 'qweqwe', 1, 'asdasd', '2025-08-04 19:33:41'),
(6, 'qweqwe', 1, 'asdasd', '2025-08-04 19:33:41'),
(7, 'qweqwe', 1, 'mnmnmn', '2025-08-04 19:33:41'),
(8, 'qweqwe', 1, 'asdasd', '2025-08-04 19:33:41'),
(9, 'qweqwe', 1, 'ghghghgh', '2025-08-04 19:33:41'),
(10, 'qweqwe', 1, 'asdasd', '2025-08-04 19:33:41'),
(11, 'qweqwe', 1, 'ererererer', '2025-08-04 19:33:41'),
(12, 'qweqwe', 1, 'asdasd', '2025-08-04 19:33:41'),
(13, 'qweqwe', 1, 'gfhdufa', '2025-08-04 19:33:41'),
(14, 'qweqwe', 1, 'asdasd', '2025-08-04 19:33:41'),
(15, 'qweqwe', 1, 'xcxcxcxc', '2025-08-04 19:33:41'),
(16, 'qweqwe', 1, 'asdasd', '2025-08-04 19:33:41'),
(17, 'qweqwe', 1, 'vbbvvb', '2025-08-04 19:33:41'),
(18, 'asdfghjkl', 1, 'popopopo', '2025-08-04 19:33:41'),
(19, 'asdfghjkl', 5, 'qweqweqweqwe', '2025-08-04 19:33:41'),
(63, 'libreaseedreader', 13, 'At dawn, the archive returned one star to the sky.', '2026-11-26 21:52:40'),
(64, 'libreaseedreader', 14, 'Every blank space on a map is an invitation.', '2026-11-26 21:52:40'),
(65, 'libreaseedreader02', 15, 'The orchard had kept the station lights long after the trains stopped.', '2026-11-26 21:52:40'),
(66, 'libreaseedreader02', 18, 'A letter can be a bridge small enough to fold and carry.', '2026-11-26 21:52:40'),
(67, 'libreaseedreader03', 20, 'The rain made every path sound like a story beginning.', '2026-11-26 21:52:40'),
(68, 'libreaseedreader03', 22, 'The clock was never late; the sea was simply early.', '2026-11-26 21:52:40'),
(69, 'libreaseedreader04', 24, 'Some flowers open only when no one is asking them to.', '2026-11-26 21:52:40'),
(70, 'libreaseedreader04', 26, 'Every tree marked a place someone had promised to return to.', '2026-11-26 21:52:40'),
(71, 'libreaseedreader05', 28, 'The quietest machines leave the most room for thought.', '2026-11-26 21:52:40'),
(72, 'libreaseedreader05', 30, 'Winter kept the letters safe until spring could read them.', '2026-11-26 21:52:40'),
(73, 'libreaseedreader06', 32, 'The house remembered every crossing, even the ones made alone.', '2026-11-26 21:52:40'),
(74, 'libreaseedreader06', 34, 'We planted the seeds before we knew what the sky would bring.', '2026-11-26 21:52:40'),
(75, 'libreaseedreader07', 36, 'At dusk, the missing names returned between the lines.', '2026-11-26 21:52:40'),
(76, 'libreaseedreader07', 38, 'A little light is still a kind of answer.', '2026-11-26 21:52:40'),
(77, 'libreaseedreader08', 40, 'Someone was calling from a future that had not arrived.', '2026-11-26 21:52:40'),
(78, 'libreaseedreader08', 42, 'The smallest wings drew the largest maps.', '2026-11-26 21:52:40'),
(79, 'libreaseedreader09', 43, 'The river carried no secrets; only people tried to bury them.', '2026-11-26 21:52:40'),
(80, 'libreaseedreader09', 44, 'Ordinary things become extraordinary when someone remembers.', '2026-11-26 21:52:40'),
(81, 'libreaseedreader10', 45, 'The ending changed because the reader had changed.', '2026-11-26 21:52:40'),
(82, 'libreaseedreader10', 46, 'The wind returned the song with one note missing.', '2026-11-26 21:52:40');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `ratings`
--

CREATE TABLE `ratings` (
  `id` int(11) NOT NULL,
  `user` varchar(50) NOT NULL,
  `book` int(11) NOT NULL,
  `rating` int(11) NOT NULL,
  `rated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ratings`
--

INSERT INTO `ratings` (`id`, `user`, `book`, `rating`, `rated_at`) VALUES
(7, 'asd', 1, 10, '2026-11-26 22:04:20'),
(8, 'asd', 2, 10, '2026-11-26 22:04:20'),
(9, 'asd', 4, 7, '2026-11-26 22:04:20'),
(10, 'asd', 6, 9, '2026-11-26 22:04:20'),
(11, 'asd', 5, 10, '2026-11-26 22:04:20'),
(12, 'asdfghjkl', 5, 7, '2026-11-27 21:53:53'),
(13, 'asdfghjkl', 1, 3, '2026-11-26 22:04:20'),
(14, 'qwertyuiop', 5, 9, '2026-11-26 22:04:20'),
(15, 'asdfghjkl', 11, 9, '2026-11-26 22:04:20'),
(16, 'asdfghjkl', 4, 9, '2026-11-26 22:04:20'),
(17, 'asdfghjkl', 12, 7, '2026-11-26 22:04:20'),
(145, 'libreaseedreader', 13, 9, '2026-11-26 22:04:20'),
(146, 'libreaseedreader', 14, 9, '2026-11-26 22:04:20'),
(147, 'libreaseedreader', 15, 3, '2026-11-26 22:04:20'),
(148, 'libreaseedreader', 16, 9, '2026-11-26 22:04:20'),
(149, 'libreaseedreader', 17, 3, '2026-11-26 22:04:20'),
(150, 'libreaseedreader', 18, 8, '2026-11-26 22:04:20'),
(151, 'libreaseedreader02', 13, 8, '2026-11-26 22:04:20'),
(152, 'libreaseedreader02', 14, 9, '2026-11-26 22:04:20'),
(153, 'libreaseedreader02', 15, 4, '2026-11-26 22:04:20'),
(154, 'libreaseedreader02', 16, 8, '2026-11-26 22:04:20'),
(155, 'libreaseedreader02', 17, 4, '2026-11-26 22:04:20'),
(156, 'libreaseedreader02', 18, 9, '2026-11-26 22:04:20'),
(157, 'libreaseedreader03', 13, 9, '2026-11-26 22:04:20'),
(158, 'libreaseedreader03', 14, 8, '2026-11-26 22:04:20'),
(159, 'libreaseedreader03', 15, 3, '2026-11-26 22:04:20'),
(160, 'libreaseedreader03', 16, 9, '2026-11-26 22:04:20'),
(161, 'libreaseedreader03', 17, 4, '2026-11-26 22:04:20'),
(162, 'libreaseedreader03', 18, 8, '2026-11-26 22:04:20'),
(163, 'libreaseedreader04', 13, 8, '2026-11-26 22:04:20'),
(164, 'libreaseedreader04', 14, 8, '2026-11-26 22:04:20'),
(165, 'libreaseedreader04', 15, 4, '2026-11-26 22:04:20'),
(166, 'libreaseedreader04', 16, 9, '2026-11-26 22:04:20'),
(167, 'libreaseedreader04', 17, 3, '2026-11-26 22:04:20'),
(168, 'libreaseedreader04', 18, 8, '2026-11-26 22:04:20'),
(169, 'libreaseedreader05', 13, 3, '2026-11-26 22:04:20'),
(170, 'libreaseedreader05', 14, 3, '2026-11-26 22:04:20'),
(171, 'libreaseedreader05', 15, 9, '2026-11-26 22:04:20'),
(172, 'libreaseedreader05', 16, 4, '2026-11-26 22:04:20'),
(173, 'libreaseedreader05', 17, 9, '2026-11-26 22:04:20'),
(174, 'libreaseedreader05', 18, 5, '2026-11-26 22:04:20'),
(175, 'libreaseedreader06', 13, 4, '2026-11-26 22:04:20'),
(176, 'libreaseedreader06', 14, 2, '2026-11-26 22:04:20'),
(177, 'libreaseedreader06', 15, 9, '2026-11-26 22:04:20'),
(178, 'libreaseedreader06', 16, 3, '2026-11-26 22:04:20'),
(179, 'libreaseedreader06', 17, 8, '2026-11-26 22:04:20'),
(180, 'libreaseedreader06', 18, 4, '2026-11-26 22:04:20'),
(181, 'libreaseedreader07', 13, 3, '2026-11-26 22:04:20'),
(182, 'libreaseedreader07', 14, 4, '2026-11-26 22:04:20'),
(183, 'libreaseedreader07', 15, 8, '2026-11-26 22:04:20'),
(184, 'libreaseedreader07', 16, 4, '2026-11-26 22:04:20'),
(185, 'libreaseedreader07', 17, 9, '2026-11-26 22:04:20'),
(186, 'libreaseedreader07', 18, 5, '2026-11-26 22:04:20'),
(187, 'libreaseedreader08', 13, 6, '2026-11-26 22:04:20'),
(188, 'libreaseedreader08', 14, 5, '2026-11-26 22:04:20'),
(189, 'libreaseedreader08', 15, 6, '2026-11-26 22:04:20'),
(190, 'libreaseedreader08', 16, 6, '2026-11-26 22:04:20'),
(191, 'libreaseedreader08', 17, 5, '2026-11-26 22:04:20'),
(192, 'libreaseedreader08', 18, 9, '2026-11-26 22:04:20'),
(193, 'libreaseedreader09', 13, 5, '2026-11-26 22:04:20'),
(194, 'libreaseedreader09', 14, 6, '2026-11-26 22:04:20'),
(195, 'libreaseedreader09', 15, 5, '2026-11-26 22:04:20'),
(196, 'libreaseedreader09', 16, 7, '2026-11-26 22:04:20'),
(197, 'libreaseedreader09', 17, 6, '2026-11-26 22:04:20'),
(198, 'libreaseedreader09', 18, 8, '2026-11-26 22:04:20'),
(199, 'libreaseedreader10', 13, 7, '2026-11-26 22:04:20'),
(200, 'libreaseedreader10', 14, 5, '2026-11-26 22:04:20'),
(201, 'libreaseedreader10', 15, 7, '2026-11-26 22:04:20'),
(202, 'libreaseedreader10', 16, 5, '2026-11-26 22:04:20'),
(203, 'libreaseedreader10', 17, 4, '2026-11-26 22:04:20'),
(204, 'libreaseedreader10', 18, 9, '2026-11-26 22:04:20'),
(205, 'libreaseedreader', 24, 9, '2026-11-26 22:04:20'),
(206, 'libreaseedreader', 26, 8, '2026-11-26 22:04:20'),
(207, 'libreaseedreader', 34, 9, '2026-11-26 22:04:20'),
(208, 'libreaseedreader', 44, 8, '2026-11-26 22:04:20'),
(209, 'libreaseedreader02', 24, 8, '2026-11-26 22:04:20'),
(210, 'libreaseedreader02', 26, 9, '2026-11-26 22:04:20'),
(211, 'libreaseedreader02', 34, 8, '2026-11-26 22:04:20'),
(212, 'libreaseedreader02', 44, 10, '2026-11-27 20:41:10'),
(213, 'libreaseedreader03', 24, 9, '2026-11-26 22:04:20'),
(214, 'libreaseedreader03', 26, 8, '2026-11-26 22:04:20'),
(215, 'libreaseedreader03', 34, 9, '2026-11-26 22:04:20'),
(216, 'libreaseedreader03', 44, 8, '2026-11-26 22:04:20'),
(217, 'libreaseedreader04', 24, 8, '2026-11-26 22:04:20'),
(218, 'libreaseedreader04', 26, 8, '2026-11-26 22:04:20'),
(219, 'libreaseedreader04', 34, 9, '2026-11-26 22:04:20'),
(220, 'libreaseedreader04', 44, 9, '2026-11-26 22:04:20'),
(221, 'libreaseedreader05', 36, 9, '2026-11-26 22:04:20'),
(222, 'libreaseedreader05', 40, 9, '2026-11-26 22:04:20'),
(223, 'libreaseedreader05', 37, 9, '2026-11-26 22:04:20'),
(224, 'libreaseedreader06', 36, 8, '2026-11-26 22:04:20'),
(225, 'libreaseedreader06', 40, 9, '2026-11-26 22:04:20'),
(226, 'libreaseedreader06', 37, 8, '2026-11-26 22:04:20'),
(227, 'libreaseedreader07', 36, 9, '2026-11-26 22:04:20'),
(228, 'libreaseedreader07', 40, 8, '2026-11-26 22:04:20'),
(229, 'libreaseedreader07', 37, 9, '2026-11-26 22:04:20'),
(230, 'libreaseedreader08', 28, 9, '2026-11-26 22:04:20'),
(231, 'libreaseedreader08', 22, 8, '2026-11-26 22:04:20'),
(232, 'libreaseedreader08', 42, 9, '2026-11-26 22:04:20'),
(233, 'libreaseedreader08', 47, 8, '2026-11-26 22:04:20'),
(234, 'libreaseedreader09', 28, 8, '2026-11-26 22:04:20'),
(235, 'libreaseedreader09', 22, 9, '2026-11-26 22:04:20'),
(236, 'libreaseedreader09', 42, 8, '2026-11-26 22:04:20'),
(237, 'libreaseedreader09', 47, 9, '2026-11-26 22:04:20'),
(238, 'libreaseedreader10', 28, 9, '2026-11-26 22:04:20'),
(239, 'libreaseedreader10', 22, 8, '2026-11-26 22:04:20'),
(240, 'libreaseedreader10', 42, 9, '2026-11-26 22:04:20'),
(241, 'libreaseedreader10', 47, 9, '2026-11-26 22:04:20'),
(242, 'libreaseedreader05', 41, 8, '2026-11-26 22:04:20'),
(243, 'libreaseedreader06', 41, 9, '2026-11-26 22:04:20'),
(244, 'libreaseedreader07', 41, 9, '2026-11-26 22:04:20'),
(272, 'libreaseedreader06', 5, 2, '2026-11-26 22:09:28'),
(273, 'libreaseedreader06', 28, 1, '2026-11-26 22:09:41'),
(274, 'libreaseedreader06', 26, 10, '2026-11-26 22:09:54'),
(275, 'libreaseedreader06', 24, 10, '2026-11-26 22:10:01');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `reports`
--

CREATE TABLE `reports` (
  `id` int(11) NOT NULL,
  `user_reporting` varchar(50) DEFAULT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `review` int(11) DEFAULT NULL,
  `quote` int(11) DEFAULT NULL,
  `user` varchar(50) DEFAULT NULL,
  `comment` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reports`
--

INSERT INTO `reports` (`id`, `user_reporting`, `date`, `review`, `quote`, `user`, `comment`) VALUES
(12, 'asdfghjkl', '2025-06-07 11:36:57', NULL, 2, NULL, NULL),
(14, NULL, '2025-07-31 17:48:43', 37, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `user` varchar(50) NOT NULL,
  `book` int(11) NOT NULL,
  `text` text NOT NULL,
  `spoiler` tinyint(1) NOT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `user`, `book`, `text`, `spoiler`, `date`) VALUES
(18, 'asd', 1, 'asdasdasdas', 0, '2025-08-04 19:29:50'),
(22, 'qwerty', 1, 'asdasd', 0, '2025-08-04 19:29:50'),
(23, 'qweqwe', 1, 'asdasdads', 0, '2025-08-04 19:29:50'),
(24, 'asdqweqwe', 1, 'asdasdasdasd', 0, '2025-08-04 19:29:50'),
(25, 'asdqweqwe', 1, 'asdasdasd', 0, '2025-08-04 19:29:50'),
(26, 'asdqweqwe', 1, 'asdasdsad', 0, '2025-08-04 19:29:50'),
(27, 'qweqwe', 1, 'asdasdsadasd', 0, '2025-08-04 19:29:50'),
(28, 'qwerty', 1, 'asdasdasdasd', 0, '2025-08-04 19:29:50'),
(29, 'qwerty', 1, 'asdasdasd', 0, '2025-08-04 19:29:50'),
(37, 'asdfghjkl', 1, 'asdasdasdsad', 0, '2025-08-04 19:29:50'),
(38, 'asdfghjkl', 4, 'fajne ale gosciu umiera', 1, '2026-10-10 17:15:40'),
(73, 'libreaseedreader', 13, 'A gentle, imaginative story with a lovely sense of wonder. The observatory setting makes the quiet moments memorable.', 0, '2026-11-26 21:52:40'),
(74, 'libreaseedreader', 14, 'A thoughtful science-fiction adventure that rewards taking the time to notice its small details.', 0, '2026-11-26 21:52:40'),
(75, 'libreaseedreader02', 15, 'A compact mystery with a memorable setting and a satisfying sense of place.', 0, '2026-11-26 21:52:40'),
(76, 'libreaseedreader02', 18, 'A warm story about patient communication and the small choices that reconnect people.', 0, '2026-11-26 21:52:40'),
(77, 'libreaseedreader03', 20, 'The village and greenhouse are vividly imagined, and the story moves at a calming pace.', 0, '2026-11-26 21:52:40'),
(78, 'libreaseedreader03', 22, 'A clever premise supported by charming details about craft and invention.', 0, '2026-11-26 21:52:40'),
(79, 'libreaseedreader04', 24, 'A dreamy setting and a thoughtful main character make this an easy recommendation.', 0, '2026-11-26 21:52:40'),
(80, 'libreaseedreader04', 26, 'A layered family story with a setting that feels full of history.', 0, '2026-11-26 21:52:40'),
(81, 'libreaseedreader05', 28, 'The unusual journey gives the characters plenty of room to surprise the reader.', 0, '2026-11-26 21:52:40'),
(82, 'libreaseedreader05', 30, 'The letter format makes the changing seasons feel personal and immediate.', 0, '2026-11-26 21:52:40'),
(83, 'libreaseedreader06', 32, 'An atmospheric story about home, memory, and the meaning of belonging.', 0, '2026-11-26 21:52:40'),
(84, 'libreaseedreader06', 34, 'A hopeful, original premise with many small details worth remembering.', 0, '2026-11-26 21:52:40'),
(85, 'libreaseedreader07', 36, 'A moody archival mystery that keeps its central question intriguing.', 0, '2026-11-26 21:52:40'),
(86, 'libreaseedreader07', 38, 'Folklore and everyday village life come together in a lively way.', 0, '2026-11-26 21:52:40'),
(87, 'libreaseedreader08', 40, 'An engaging science-fiction mystery with a strong sense of atmosphere.', 0, '2026-11-26 21:52:40'),
(88, 'libreaseedreader08', 42, 'The natural-history details make this imagined expedition especially vivid.', 0, '2026-11-26 21:52:40'),
(89, 'libreaseedreader09', 43, 'A well-paced adventure with an appealing mix of history and discovery.', 0, '2026-11-26 21:52:40'),
(90, 'libreaseedreader09', 44, 'A quiet collection of human stories that makes ordinary objects feel significant.', 0, '2026-11-26 21:52:40'),
(91, 'libreaseedreader10', 45, 'A playful reading-group mystery with a lovely reflection on how stories change us.', 0, '2026-11-26 21:52:40'),
(92, 'libreaseedreader10', 46, 'The soundscape and landscape make this reflective story stand out.', 0, '2026-11-26 21:52:40');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `sessions`
--

CREATE TABLE `sessions` (
  `sid` varchar(255) NOT NULL,
  `session` text NOT NULL,
  `expires` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`sid`, `session`, `expires`) VALUES
('YbUxb-O45CUG_YXfEmUE19lPx4BAJ07a', '{\"cookie\":{\"originalMaxAge\":172800000,\"expires\":\"2026-11-29T21:04:36.233Z\",\"httpOnly\":true,\"path\":\"/\"},\"user\":\"asdfghjkl\"}', 1795986276);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `tags`
--

CREATE TABLE `tags` (
  `id` int(11) NOT NULL,
  `tags` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`tags`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tags`
--

INSERT INTO `tags` (`id`, `tags`) VALUES
(1, '[\"classics\",\"horror\",\"thriller\",\"sci-fi\",\"fantasy\",\"poetry\",\"play\",\"comedy\",\"tragedy\"]');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `users`
--

CREATE TABLE `users` (
  `login` varchar(50) NOT NULL,
  `haslo` text NOT NULL,
  `email` text NOT NULL,
  `prof` text NOT NULL,
  `admin` tinyint(1) NOT NULL,
  `private` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`login`, `haslo`, `email`, `prof`, `admin`, `private`) VALUES
('asd', '$2a$10$.6Zg8omFEdIqD.ySEyqeQ.T91jaLJqjAbezBw18konuODn9jhMm8G', 'szymkiewiczmateusz1@gmail.com', '5a4b2af2489d115707bca8ef8875444c1729932155803.webp', 1, 0),
('asdasd123', '$2a$10$dkX97ELCaPX10e/Nz8qMR.G.BJT1p5CuYPmMNmCPB.egHc/dOE05u', 'asd46asd@sddsf.pl', '', 0, 0),
('asdasd12e', '$2a$10$H6.Dwy7jXjV14s4IeuTi0.rAPpV9yFEuWejjPJza0C/muASqlSw96', 'asdqwe@asasddd.pl', '', 0, 0),
('asde', '$2a$10$m/utAoIDf7knKdE9TJoNPu/n3MSg2fOkcSgN4Xdd2MPCatXE2tSH6', 'sadasdasd@asd.pl', '', 0, 0),
('asdfghjkl', '$2a$10$6hwqsEpZK9dA3IGY55.o0OrARw8K9B9xKqZ4pJ7bpoWG5mRdsvzDG', 'asdsad@asdsad.pl', '', 1, 0),
('asdqweqwe', '$2a$10$7LBAKgpq.pI73Ij6zqRCfOA49lALT8RpsayEQw0/6atacWY.Pi4Ny', 'asdasd@W.asdpl', '', 0, 0),
('libreaseedreader', '$2a$10$HPzEXihhINFr24dTgPoty.gZ2rYuZO514urZa.x7vnVPmKB.rAJXO', 'reader@seed.librea.invalid', '', 0, 0),
('libreaseedreader02', '$2a$10$HPzEXihhINFr24dTgPoty.gZ2rYuZO514urZa.x7vnVPmKB.rAJXO', 'reader02@seed.librea.invalid', '', 0, 0),
('libreaseedreader03', '$2a$10$HPzEXihhINFr24dTgPoty.gZ2rYuZO514urZa.x7vnVPmKB.rAJXO', 'reader03@seed.librea.invalid', '', 0, 0),
('libreaseedreader04', '$2a$10$HPzEXihhINFr24dTgPoty.gZ2rYuZO514urZa.x7vnVPmKB.rAJXO', 'reader04@seed.librea.invalid', '', 0, 0),
('libreaseedreader05', '$2a$10$HPzEXihhINFr24dTgPoty.gZ2rYuZO514urZa.x7vnVPmKB.rAJXO', 'reader05@seed.librea.invalid', '', 0, 0),
('libreaseedreader06', '$2a$10$HPzEXihhINFr24dTgPoty.gZ2rYuZO514urZa.x7vnVPmKB.rAJXO', 'reader06@seed.librea.invalid', '', 0, 0),
('libreaseedreader07', '$2a$10$HPzEXihhINFr24dTgPoty.gZ2rYuZO514urZa.x7vnVPmKB.rAJXO', 'reader07@seed.librea.invalid', '', 0, 0),
('libreaseedreader08', '$2a$10$HPzEXihhINFr24dTgPoty.gZ2rYuZO514urZa.x7vnVPmKB.rAJXO', 'reader08@seed.librea.invalid', '', 0, 0),
('libreaseedreader09', '$2a$10$HPzEXihhINFr24dTgPoty.gZ2rYuZO514urZa.x7vnVPmKB.rAJXO', 'reader09@seed.librea.invalid', '', 0, 0),
('libreaseedreader10', '$2a$10$HPzEXihhINFr24dTgPoty.gZ2rYuZO514urZa.x7vnVPmKB.rAJXO', 'reader10@seed.librea.invalid', '', 0, 0),
('qweasd', '$2a$10$kdlRh19Y4gniuEa5DR0jB.jfp/KZKcxDShcW/tfIBVT6ttqfsPZSC', 'dsdf@ads.pl', '', 0, 0),
('qweqwe', '$2a$10$PYeYpkTfP9CGPIW47IF/.OxYlDUW0UQ/V4GhpSDjFetkqcQfW2vtO', 'asdasd@sddsf.pl', '', 0, 0),
('qwerty', '$2a$10$JJX554Kbq5KenfL9sZoRwO9pf3egIxPQbS/rwX1.TWRSwQJ0irEJu', 'adasd@assdas.pl', '', 0, 0),
('qwertyuiop', '$2a$10$Gz3EIkl1L0uUjBMcFCyD9e/JusVN4RAykjh74f35OGzsOGMhHBl96', 'qwertyuiop@sd.pl', '', 0, 0);

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `authors`
--
ALTER TABLE `authors`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `authors_aliases`
--
ALTER TABLE `authors_aliases`
  ADD PRIMARY KEY (`id`),
  ADD KEY `author` (`author`);

--
-- Indeksy dla tabeli `banned`
--
ALTER TABLE `banned`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `collections`
--
ALTER TABLE `collections`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user` (`user`);

--
-- Indeksy dla tabeli `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `post` (`post`),
  ADD KEY `user` (`user`);

--
-- Indeksy dla tabeli `likes`
--
ALTER TABLE `likes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `collection` (`collection`),
  ADD KEY `review` (`review`),
  ADD KEY `user` (`user`) USING BTREE,
  ADD KEY `quote` (`quote`),
  ADD KEY `post` (`post`),
  ADD KEY `comment` (`comment`);

--
-- Indeksy dla tabeli `neighbours`
--
ALTER TABLE `neighbours`
  ADD PRIMARY KEY (`user_id`,`neighbour_id`),
  ADD KEY `neighbour_id` (`neighbour_id`);

--
-- Indeksy dla tabeli `new_authors`
--
ALTER TABLE `new_authors`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `new_books`
--
ALTER TABLE `new_books`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user` (`user`);

--
-- Indeksy dla tabeli `notes`
--
ALTER TABLE `notes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `book` (`book`),
  ADD KEY `user` (`user`);

--
-- Indeksy dla tabeli `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user` (`user`),
  ADD KEY `quote` (`quote`),
  ADD KEY `review` (`review`),
  ADD KEY `collection` (`collection`),
  ADD KEY `like_from` (`like_from`),
  ADD KEY `comment` (`comment`);

--
-- Indeksy dla tabeli `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user` (`user`);

--
-- Indeksy dla tabeli `quotes`
--
ALTER TABLE `quotes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user` (`user`),
  ADD KEY `book` (`book`);

--
-- Indeksy dla tabeli `ratings`
--
ALTER TABLE `ratings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user` (`user`),
  ADD KEY `book` (`book`);

--
-- Indeksy dla tabeli `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_reporting` (`user_reporting`),
  ADD KEY `user` (`user`),
  ADD KEY `quote` (`quote`),
  ADD KEY `review` (`review`),
  ADD KEY `comment` (`comment`);

--
-- Indeksy dla tabeli `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user` (`user`),
  ADD KEY `book` (`book`);

--
-- Indeksy dla tabeli `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`sid`);

--
-- Indeksy dla tabeli `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`login`) USING BTREE;

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `authors`
--
ALTER TABLE `authors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `authors_aliases`
--
ALTER TABLE `authors_aliases`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `banned`
--
ALTER TABLE `banned`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `collections`
--
ALTER TABLE `collections`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=79;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `likes`
--
ALTER TABLE `likes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=147;

--
-- AUTO_INCREMENT for table `new_authors`
--
ALTER TABLE `new_authors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `new_books`
--
ALTER TABLE `new_books`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `notes`
--
ALTER TABLE `notes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `quotes`
--
ALTER TABLE `quotes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- AUTO_INCREMENT for table `ratings`
--
ALTER TABLE `ratings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=276;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=93;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `authors_aliases`
--
ALTER TABLE `authors_aliases`
  ADD CONSTRAINT `authors_aliases_ibfk_1` FOREIGN KEY (`author`) REFERENCES `authors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `collections`
--
ALTER TABLE `collections`
  ADD CONSTRAINT `collections_ibfk_1` FOREIGN KEY (`user`) REFERENCES `users` (`login`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_ibfk_1` FOREIGN KEY (`user`) REFERENCES `users` (`login`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_ibfk_2` FOREIGN KEY (`post`) REFERENCES `posts` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `likes`
--
ALTER TABLE `likes`
  ADD CONSTRAINT `likes_ibfk_1` FOREIGN KEY (`collection`) REFERENCES `collections` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  ADD CONSTRAINT `likes_ibfk_2` FOREIGN KEY (`review`) REFERENCES `reviews` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  ADD CONSTRAINT `likes_ibfk_3` FOREIGN KEY (`user`) REFERENCES `users` (`login`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `likes_ibfk_4` FOREIGN KEY (`quote`) REFERENCES `quotes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `likes_ibfk_5` FOREIGN KEY (`post`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `likes_ibfk_6` FOREIGN KEY (`comment`) REFERENCES `comments` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `neighbours`
--
ALTER TABLE `neighbours`
  ADD CONSTRAINT `neighbours_ibfk_neighbour` FOREIGN KEY (`neighbour_id`) REFERENCES `users` (`login`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `neighbours_ibfk_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`login`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `new_books`
--
ALTER TABLE `new_books`
  ADD CONSTRAINT `new_books_ibfk_1` FOREIGN KEY (`user`) REFERENCES `users` (`login`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `notes`
--
ALTER TABLE `notes`
  ADD CONSTRAINT `notes_ibfk_1` FOREIGN KEY (`user`) REFERENCES `users` (`login`) ON DELETE CASCADE,
  ADD CONSTRAINT `notes_ibfk_2` FOREIGN KEY (`book`) REFERENCES `books` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`review`) REFERENCES `reviews` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifications_ibfk_2` FOREIGN KEY (`collection`) REFERENCES `collections` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifications_ibfk_3` FOREIGN KEY (`user`) REFERENCES `users` (`login`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifications_ibfk_4` FOREIGN KEY (`like_from`) REFERENCES `users` (`login`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifications_ibfk_5` FOREIGN KEY (`quote`) REFERENCES `quotes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifications_ibfk_6` FOREIGN KEY (`comment`) REFERENCES `comments` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_ibfk_1` FOREIGN KEY (`user`) REFERENCES `users` (`login`) ON DELETE SET NULL;

--
-- Constraints for table `quotes`
--
ALTER TABLE `quotes`
  ADD CONSTRAINT `quotes_ibfk_1` FOREIGN KEY (`user`) REFERENCES `users` (`login`) ON DELETE CASCADE,
  ADD CONSTRAINT `quotes_ibfk_2` FOREIGN KEY (`book`) REFERENCES `books` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `ratings`
--
ALTER TABLE `ratings`
  ADD CONSTRAINT `ratings_ibfk_1` FOREIGN KEY (`user`) REFERENCES `users` (`login`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ratings_ibfk_2` FOREIGN KEY (`book`) REFERENCES `books` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `reports`
--
ALTER TABLE `reports`
  ADD CONSTRAINT `reports_ibfk_1` FOREIGN KEY (`quote`) REFERENCES `quotes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reports_ibfk_2` FOREIGN KEY (`review`) REFERENCES `reviews` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reports_ibfk_4` FOREIGN KEY (`user`) REFERENCES `users` (`login`) ON DELETE CASCADE,
  ADD CONSTRAINT `reports_ibfk_5` FOREIGN KEY (`user_reporting`) REFERENCES `users` (`login`) ON DELETE SET NULL,
  ADD CONSTRAINT `reports_ibfk_6` FOREIGN KEY (`comment`) REFERENCES `comments` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`user`) REFERENCES `users` (`login`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`book`) REFERENCES `books` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

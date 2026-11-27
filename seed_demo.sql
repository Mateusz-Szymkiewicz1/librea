-- Local development seed data for Librea.
-- Requires the schema in 127_0_0_1.sql. This script only inserts rows;
-- it does not update or delete existing data and can be run again safely.
-- All sample content and accounts are fictional.
-- Demo password for every seeded account: SeedDemo2026! (development use only).

USE `librea`;
START TRANSACTION;

-- The app stores its tag list as one JSON array. Add defaults only when the
-- table is empty; never change an existing tag list.
INSERT INTO `tags` (`tags`)
SELECT '["fantasy","sci-fi","thriller","classics","poetry"]'
WHERE NOT EXISTS (SELECT 1 FROM `tags`);

-- Twenty fictional authors, including the two from the original small seed.
INSERT INTO `authors` (`birth`, `death`, `description`, `photo`)
SELECT s.`birth`, s.`death`, s.`description`, ''
FROM (
  SELECT '1985' AS `birth`, '' AS `death`, 'Mira Vale writes fictional stories about observatories, memory, and quiet magic. Seed dataset entry.' AS `description`, 'Mira Vale' AS `name`
  UNION ALL SELECT '1979', '', 'Elias North writes fictional stories about remote roads and small-town mysteries. Seed dataset entry.', 'Elias North'
  UNION ALL SELECT '1982', '', 'Nora Fielding writes fictional stories about paper, rivers, and second chances. Seed dataset entry.', 'Nora Fielding'
  UNION ALL SELECT '1990', '', 'Tamsin Reed writes fictional stories set in rain-soaked villages and old gardens. Seed dataset entry.', 'Tamsin Reed'
  UNION ALL SELECT '1977', '', 'Orin Bell writes fictional stories about curious machines and the people who repair them. Seed dataset entry.', 'Orin Bell'
  UNION ALL SELECT '1988', '', 'Selene Hart writes fictional stories about moonlit greenhouses and hidden rooms. Seed dataset entry.', 'Selene Hart'
  UNION ALL SELECT '1981', '', 'Rowan March writes fictional stories about orchards, maps, and family histories. Seed dataset entry.', 'Rowan March'
  UNION ALL SELECT '1975', '', 'Ivo Calder writes fictional stories about quiet engines and journeys through strange places. Seed dataset entry.', 'Ivo Calder'
  UNION ALL SELECT '1992', '', 'Lena Frost writes fictional stories in letters exchanged across long winters. Seed dataset entry.', 'Lena Frost'
  UNION ALL SELECT '1980', '', 'Ansel Wren writes fictional stories about houses that remember their inhabitants. Seed dataset entry.', 'Ansel Wren'
  UNION ALL SELECT '1987', '', 'Cora Finch writes fictional stories about gardens, stars, and unlikely discoveries. Seed dataset entry.', 'Cora Finch'
  UNION ALL SELECT '1978', '', 'Dorian Lake writes fictional mysteries set in archives and blue-hour streets. Seed dataset entry.', 'Dorian Lake'
  UNION ALL SELECT '1984', '', 'Maeve Hollow writes fictional stories about lanterns and the folklore of small towns. Seed dataset entry.', 'Maeve Hollow'
  UNION ALL SELECT '1976', '', 'Soren Pike writes fictional stories about signals, mountains, and distant trains. Seed dataset entry.', 'Soren Pike'
  UNION ALL SELECT '1991', '', 'Elara Voss writes fictional stories about glass, flight, and unusual atlases. Seed dataset entry.', 'Elara Voss'
  UNION ALL SELECT '1983', '', 'Bram Alder writes fictional stories about rivers, stone bridges, and old promises. Seed dataset entry.', 'Bram Alder'
  UNION ALL SELECT '1989', '', 'Juniper Hale writes fictional stories about museums and the small things people keep. Seed dataset entry.', 'Juniper Hale'
  UNION ALL SELECT '1974', '', 'Theo Marlow writes fictional stories about summer, books, and the passage of time. Seed dataset entry.', 'Theo Marlow'
  UNION ALL SELECT '1986', '', 'Iris Fen writes fictional stories about echoes, fields, and forgotten music. Seed dataset entry.', 'Iris Fen'
  UNION ALL SELECT '1980', '', 'Callum Snow writes fictional stories about winter observatories and remote communities. Seed dataset entry.', 'Callum Snow'
) AS s
WHERE NOT EXISTS (
  SELECT 1 FROM `authors` AS a WHERE a.`description` = s.`description`
)
AND NOT EXISTS (
  SELECT 1 FROM `authors_aliases` AS aa WHERE aa.`name` = s.`name`
);

INSERT INTO `authors_aliases` (`name`, `author`)
SELECT s.`name`, a.`id`
FROM (
  SELECT 'Mira Vale' AS `name`, 'Mira Vale writes fictional stories about observatories, memory, and quiet magic. Seed dataset entry.' AS `description`
  UNION ALL SELECT 'Elias North', 'Elias North writes fictional stories about remote roads and small-town mysteries. Seed dataset entry.'
  UNION ALL SELECT 'Nora Fielding', 'Nora Fielding writes fictional stories about paper, rivers, and second chances. Seed dataset entry.'
  UNION ALL SELECT 'Tamsin Reed', 'Tamsin Reed writes fictional stories set in rain-soaked villages and old gardens. Seed dataset entry.'
  UNION ALL SELECT 'Orin Bell', 'Orin Bell writes fictional stories about curious machines and the people who repair them. Seed dataset entry.'
  UNION ALL SELECT 'Selene Hart', 'Selene Hart writes fictional stories about moonlit greenhouses and hidden rooms. Seed dataset entry.'
  UNION ALL SELECT 'Rowan March', 'Rowan March writes fictional stories about orchards, maps, and family histories. Seed dataset entry.'
  UNION ALL SELECT 'Ivo Calder', 'Ivo Calder writes fictional stories about quiet engines and journeys through strange places. Seed dataset entry.'
  UNION ALL SELECT 'Lena Frost', 'Lena Frost writes fictional stories in letters exchanged across long winters. Seed dataset entry.'
  UNION ALL SELECT 'Ansel Wren', 'Ansel Wren writes fictional stories about houses that remember their inhabitants. Seed dataset entry.'
  UNION ALL SELECT 'Cora Finch', 'Cora Finch writes fictional stories about gardens, stars, and unlikely discoveries. Seed dataset entry.'
  UNION ALL SELECT 'Dorian Lake', 'Dorian Lake writes fictional mysteries set in archives and blue-hour streets. Seed dataset entry.'
  UNION ALL SELECT 'Maeve Hollow', 'Maeve Hollow writes fictional stories about lanterns and the folklore of small towns. Seed dataset entry.'
  UNION ALL SELECT 'Soren Pike', 'Soren Pike writes fictional stories about signals, mountains, and distant trains. Seed dataset entry.'
  UNION ALL SELECT 'Elara Voss', 'Elara Voss writes fictional stories about glass, flight, and unusual atlases. Seed dataset entry.'
  UNION ALL SELECT 'Bram Alder', 'Bram Alder writes fictional stories about rivers, stone bridges, and old promises. Seed dataset entry.'
  UNION ALL SELECT 'Juniper Hale', 'Juniper Hale writes fictional stories about museums and the small things people keep. Seed dataset entry.'
  UNION ALL SELECT 'Theo Marlow', 'Theo Marlow writes fictional stories about summer, books, and the passage of time. Seed dataset entry.'
  UNION ALL SELECT 'Iris Fen', 'Iris Fen writes fictional stories about echoes, fields, and forgotten music. Seed dataset entry.'
  UNION ALL SELECT 'Callum Snow', 'Callum Snow writes fictional stories about winter observatories and remote communities. Seed dataset entry.'
) AS s
JOIN `authors` AS a ON a.`description` = s.`description`
WHERE NOT EXISTS (
  SELECT 1 FROM `authors_aliases` AS aa WHERE aa.`name` = s.`name`
);

-- Thirty-five fictional books, using tag values already present in the dump.
INSERT INTO `books` (`tytul`, `autor`, `rok`, `strony`, `opis`, `tagi`, `okladka`)
SELECT s.`title`, s.`author`, s.`year`, s.`pages`, s.`description`, s.`tags`, ''
FROM (
  SELECT 'The Lantern Archive' AS `title`, 'Mira Vale' AS `author`, '2021' AS `year`, 288 AS `pages`, 'An apprentice archivist discovers that a forgotten observatory records memories as constellations.' AS `description`, '["fantasy","classics"]' AS `tags`
  UNION ALL SELECT 'A Map of Quiet Moons', 'Mira Vale', '2019', 312, 'A cartographer follows a changing lunar map to a library hidden between distant worlds.', '["sci-fi","poetry"]'
  UNION ALL SELECT 'The Last Orchard Train', 'Elias North', '2017', 240, 'A night train stops beside an abandoned orchard, where each passenger finds a clue to a local mystery.', '["thriller","classics"]'
  UNION ALL SELECT 'The Observatory of Lost Hours', 'Mira Vale', '2024', 336, 'A keeper of clocks searches the observatory for an hour that vanished from every calendar.', '["fantasy","sci-fi"]'
  UNION ALL SELECT 'A Mile Beyond the Station', 'Elias North', '2022', 264, 'A stationmaster follows a quiet railway line to a town missing from every timetable.', '["thriller","poetry"]'
  UNION ALL SELECT 'Paper Bridges', 'Nora Fielding', '2018', 276, 'Two strangers exchange letters that slowly rebuild a bridge between their families.', '["classics","poetry"]'
  UNION ALL SELECT 'The River Keeps Its Names', 'Nora Fielding', '2023', 304, 'A local historian traces the changing names of a river and the lives along its banks.', '["classics","thriller"]'
  UNION ALL SELECT 'Under Cedar Rain', 'Tamsin Reed', '2020', 252, 'A gardener returns to a rain-soaked village to restore a greenhouse left behind by a friend.', '["classics","poetry"]'
  UNION ALL SELECT 'The Garden at Low Tide', 'Tamsin Reed', '2024', 288, 'At low tide, a coastal garden reveals paths to places the village thought were lost.', '["fantasy","thriller"]'
  UNION ALL SELECT 'The Tidal Clock', 'Orin Bell', '2016', 320, 'A clockmaker builds a device that measures time by the movement of the sea.', '["sci-fi","classics"]'
  UNION ALL SELECT 'A Workshop for Impossible Things', 'Orin Bell', '2021', 296, 'A young mechanic inherits a workshop where every broken object has an unusual story.', '["fantasy","sci-fi"]'
  UNION ALL SELECT 'The Moonlit Conservatory', 'Selene Hart', '2019', 280, 'A botanist discovers a conservatory whose rare plants bloom only beneath moonlight.', '["fantasy","poetry"]'
  UNION ALL SELECT 'Glasshouse No. Seven', 'Selene Hart', '2023', 310, 'An abandoned glasshouse holds a botanical mystery spanning three generations.', '["thriller","classics"]'
  UNION ALL SELECT 'The Orchard of Maps', 'Rowan March', '2015', 272, 'A family orchard hides maps that chart the lives of everyone who has tended it.', '["classics","fantasy"]'
  UNION ALL SELECT 'A Compass Made of Leaves', 'Rowan March', '2020', 248, 'A child follows a handmade compass through a forest that changes with the seasons.', '["fantasy","poetry"]'
  UNION ALL SELECT 'The Quiet Engine', 'Ivo Calder', '2018', 344, 'Passengers aboard a silent engine discover that their destination changes with each stop.', '["sci-fi","thriller"]'
  UNION ALL SELECT 'The Long Way Through Winter', 'Ivo Calder', '2022', 326, 'A repair crew crosses a frozen country to restart a network of abandoned stations.', '["sci-fi","classics"]'
  UNION ALL SELECT 'Winterglass Letters', 'Lena Frost', '2017', 256, 'A bundle of letters connects two families through a series of unusually long winters.', '["poetry","classics"]'
  UNION ALL SELECT 'The Snow Between Us', 'Lena Frost', '2021', 284, 'Two neighbors uncover a decades-old promise while clearing a path after a blizzard.', '["classics","thriller"]'
  UNION ALL SELECT 'The House Above the River', 'Ansel Wren', '2014', 300, 'A family moves into a house where every room remembers a different river journey.', '["fantasy","classics"]'
  UNION ALL SELECT 'Rooms for the Returning', 'Ansel Wren', '2020', 318, 'A caretaker prepares a historic house for guests who have not yet arrived.', '["thriller","fantasy"]'
  UNION ALL SELECT 'A Garden for Comets', 'Cora Finch', '2022', 292, 'An amateur astronomer plants a garden timed to the return of a rare comet.', '["fantasy","poetry"]'
  UNION ALL SELECT 'The Seed Library', 'Cora Finch', '2019', 238, 'A village seed library becomes the key to solving a quiet disappearance.', '["thriller","classics"]'
  UNION ALL SELECT 'The Blue Hour Ledger', 'Dorian Lake', '2016', 330, 'An archivist investigates a ledger whose entries appear only at dusk.', '["thriller","classics"]'
  UNION ALL SELECT 'The Missing Index', 'Dorian Lake', '2023', 286, 'A cataloguer follows a trail of deliberately misplaced books through the city.', '["classics","thriller"]'
  UNION ALL SELECT 'The Hollow Lantern', 'Maeve Hollow', '2018', 260, 'A lantern maker learns why one light in town has never gone out.', '["fantasy","classics"]'
  UNION ALL SELECT 'Small Fires on the Hill', 'Maeve Hollow', '2024', 274, 'Neighbors share stories around a hilltop fire as an old local legend returns.', '["fantasy","poetry"]'
  UNION ALL SELECT 'The Northbound Signal', 'Soren Pike', '2015', 342, 'A radio operator hears a signal that seems to arrive from a train not yet built.', '["sci-fi","thriller"]'
  UNION ALL SELECT 'Three Stops to Morning', 'Soren Pike', '2021', 298, 'Three passengers share a night journey through a mountain range full of secrets.', '["thriller","classics"]'
  UNION ALL SELECT 'The Glasswing Atlas', 'Elara Voss', '2020', 316, 'A naturalist charts the migration of luminous moths across an unfamiliar continent.', '["fantasy","sci-fi"]'
  UNION ALL SELECT 'The River Beneath Stone', 'Bram Alder', '2017', 278, 'A bridge inspector discovers an underground river and the town built around it.', '["fantasy","thriller"]'
  UNION ALL SELECT 'The Museum of Small Stars', 'Juniper Hale', '2022', 244, 'A museum curator gathers ordinary objects that hold extraordinary memories.', '["poetry","classics"]'
  UNION ALL SELECT 'The Last Page in June', 'Theo Marlow', '2019', 232, 'A summer reading group finds a different ending written in each copy of one book.', '["thriller","classics"]'
  UNION ALL SELECT 'A Field of Echoes', 'Iris Fen', '2016', 290, 'A sound archivist records a field where forgotten songs return on windy nights.', '["fantasy","poetry"]'
  UNION ALL SELECT 'The Snowbound Observatory', 'Callum Snow', '2023', 354, 'A research team waits out a storm and discovers the observatory has a visitor.', '["sci-fi","thriller"]'
) AS s
WHERE NOT EXISTS (
  SELECT 1 FROM `books` AS b
  WHERE b.`tytul` = s.`title` AND b.`autor` = s.`author`
);

-- Ten fictional local-only demo accounts. All use the password above.
INSERT INTO `users` (`login`, `haslo`, `email`, `prof`, `admin`, `private`)
SELECT s.`login`,
       '$2a$10$HPzEXihhINFr24dTgPoty.gZ2rYuZO514urZa.x7vnVPmKB.rAJXO',
       s.`email`, '', 0, 0
FROM (
  SELECT 'libreaseedreader' AS `login`, 'reader@seed.librea.invalid' AS `email`
  UNION ALL SELECT 'libreaseedreader02', 'reader02@seed.librea.invalid'
  UNION ALL SELECT 'libreaseedreader03', 'reader03@seed.librea.invalid'
  UNION ALL SELECT 'libreaseedreader04', 'reader04@seed.librea.invalid'
  UNION ALL SELECT 'libreaseedreader05', 'reader05@seed.librea.invalid'
  UNION ALL SELECT 'libreaseedreader06', 'reader06@seed.librea.invalid'
  UNION ALL SELECT 'libreaseedreader07', 'reader07@seed.librea.invalid'
  UNION ALL SELECT 'libreaseedreader08', 'reader08@seed.librea.invalid'
  UNION ALL SELECT 'libreaseedreader09', 'reader09@seed.librea.invalid'
  UNION ALL SELECT 'libreaseedreader10', 'reader10@seed.librea.invalid'
) AS s
WHERE NOT EXISTS (
  SELECT 1 FROM `users` AS u
  WHERE u.`login` = s.`login` OR u.`email` = s.`email`
);

-- Give each seeded demo user the built-in empty Read collection.
INSERT INTO `collections` (`user`, `name`, `books`, `description`, `private`)
SELECT u.`login`, 'Read', '[]', 'Books you have read.', 0
FROM `users` AS u
WHERE u.`email` IN (
  'reader@seed.librea.invalid',
  'reader02@seed.librea.invalid',
  'reader03@seed.librea.invalid',
  'reader04@seed.librea.invalid',
  'reader05@seed.librea.invalid',
  'reader06@seed.librea.invalid',
  'reader07@seed.librea.invalid',
  'reader08@seed.librea.invalid',
  'reader09@seed.librea.invalid',
  'reader10@seed.librea.invalid'
)
AND NOT EXISTS (
  SELECT 1 FROM `collections` AS c
  WHERE c.`user` = u.`login` AND LOWER(c.`name`) = 'read'
);

-- One hundred ratings give every demo reader six shared books, plus four
-- group-specific niche books to make the popularity weighting visible.
INSERT INTO `ratings` (`user`, `book`, `rating`)
SELECT s.`login`, b.`id`, s.`rating`
FROM (
  SELECT 'libreaseedreader' AS `login`, 'reader@seed.librea.invalid' AS `email`, 'The Lantern Archive' AS `title`, 'Mira Vale' AS `author`, 9 AS `rating`
  UNION ALL SELECT 'libreaseedreader', 'reader@seed.librea.invalid', 'A Map of Quiet Moons', 'Mira Vale', 9
  UNION ALL SELECT 'libreaseedreader', 'reader@seed.librea.invalid', 'The Last Orchard Train', 'Elias North', 3
  UNION ALL SELECT 'libreaseedreader', 'reader@seed.librea.invalid', 'The Observatory of Lost Hours', 'Mira Vale', 9
  UNION ALL SELECT 'libreaseedreader', 'reader@seed.librea.invalid', 'A Mile Beyond the Station', 'Elias North', 3
  UNION ALL SELECT 'libreaseedreader', 'reader@seed.librea.invalid', 'Paper Bridges', 'Nora Fielding', 8
  UNION ALL SELECT 'libreaseedreader02', 'reader02@seed.librea.invalid', 'The Lantern Archive', 'Mira Vale', 8
  UNION ALL SELECT 'libreaseedreader02', 'reader02@seed.librea.invalid', 'A Map of Quiet Moons', 'Mira Vale', 9
  UNION ALL SELECT 'libreaseedreader02', 'reader02@seed.librea.invalid', 'The Last Orchard Train', 'Elias North', 4
  UNION ALL SELECT 'libreaseedreader02', 'reader02@seed.librea.invalid', 'The Observatory of Lost Hours', 'Mira Vale', 8
  UNION ALL SELECT 'libreaseedreader02', 'reader02@seed.librea.invalid', 'A Mile Beyond the Station', 'Elias North', 4
  UNION ALL SELECT 'libreaseedreader02', 'reader02@seed.librea.invalid', 'Paper Bridges', 'Nora Fielding', 9
  UNION ALL SELECT 'libreaseedreader03', 'reader03@seed.librea.invalid', 'The Lantern Archive', 'Mira Vale', 9
  UNION ALL SELECT 'libreaseedreader03', 'reader03@seed.librea.invalid', 'A Map of Quiet Moons', 'Mira Vale', 8
  UNION ALL SELECT 'libreaseedreader03', 'reader03@seed.librea.invalid', 'The Last Orchard Train', 'Elias North', 3
  UNION ALL SELECT 'libreaseedreader03', 'reader03@seed.librea.invalid', 'The Observatory of Lost Hours', 'Mira Vale', 9
  UNION ALL SELECT 'libreaseedreader03', 'reader03@seed.librea.invalid', 'A Mile Beyond the Station', 'Elias North', 4
  UNION ALL SELECT 'libreaseedreader03', 'reader03@seed.librea.invalid', 'Paper Bridges', 'Nora Fielding', 8
  UNION ALL SELECT 'libreaseedreader04', 'reader04@seed.librea.invalid', 'The Lantern Archive', 'Mira Vale', 8
  UNION ALL SELECT 'libreaseedreader04', 'reader04@seed.librea.invalid', 'A Map of Quiet Moons', 'Mira Vale', 8
  UNION ALL SELECT 'libreaseedreader04', 'reader04@seed.librea.invalid', 'The Last Orchard Train', 'Elias North', 4
  UNION ALL SELECT 'libreaseedreader04', 'reader04@seed.librea.invalid', 'The Observatory of Lost Hours', 'Mira Vale', 9
  UNION ALL SELECT 'libreaseedreader04', 'reader04@seed.librea.invalid', 'A Mile Beyond the Station', 'Elias North', 3
  UNION ALL SELECT 'libreaseedreader04', 'reader04@seed.librea.invalid', 'Paper Bridges', 'Nora Fielding', 8
  UNION ALL SELECT 'libreaseedreader05', 'reader05@seed.librea.invalid', 'The Lantern Archive', 'Mira Vale', 3
  UNION ALL SELECT 'libreaseedreader05', 'reader05@seed.librea.invalid', 'A Map of Quiet Moons', 'Mira Vale', 3
  UNION ALL SELECT 'libreaseedreader05', 'reader05@seed.librea.invalid', 'The Last Orchard Train', 'Elias North', 9
  UNION ALL SELECT 'libreaseedreader05', 'reader05@seed.librea.invalid', 'The Observatory of Lost Hours', 'Mira Vale', 4
  UNION ALL SELECT 'libreaseedreader05', 'reader05@seed.librea.invalid', 'A Mile Beyond the Station', 'Elias North', 9
  UNION ALL SELECT 'libreaseedreader05', 'reader05@seed.librea.invalid', 'Paper Bridges', 'Nora Fielding', 5
  UNION ALL SELECT 'libreaseedreader06', 'reader06@seed.librea.invalid', 'The Lantern Archive', 'Mira Vale', 4
  UNION ALL SELECT 'libreaseedreader06', 'reader06@seed.librea.invalid', 'A Map of Quiet Moons', 'Mira Vale', 2
  UNION ALL SELECT 'libreaseedreader06', 'reader06@seed.librea.invalid', 'The Last Orchard Train', 'Elias North', 9
  UNION ALL SELECT 'libreaseedreader06', 'reader06@seed.librea.invalid', 'The Observatory of Lost Hours', 'Mira Vale', 3
  UNION ALL SELECT 'libreaseedreader06', 'reader06@seed.librea.invalid', 'A Mile Beyond the Station', 'Elias North', 8
  UNION ALL SELECT 'libreaseedreader06', 'reader06@seed.librea.invalid', 'Paper Bridges', 'Nora Fielding', 4
  UNION ALL SELECT 'libreaseedreader07', 'reader07@seed.librea.invalid', 'The Lantern Archive', 'Mira Vale', 3
  UNION ALL SELECT 'libreaseedreader07', 'reader07@seed.librea.invalid', 'A Map of Quiet Moons', 'Mira Vale', 4
  UNION ALL SELECT 'libreaseedreader07', 'reader07@seed.librea.invalid', 'The Last Orchard Train', 'Elias North', 8
  UNION ALL SELECT 'libreaseedreader07', 'reader07@seed.librea.invalid', 'The Observatory of Lost Hours', 'Mira Vale', 4
  UNION ALL SELECT 'libreaseedreader07', 'reader07@seed.librea.invalid', 'A Mile Beyond the Station', 'Elias North', 9
  UNION ALL SELECT 'libreaseedreader07', 'reader07@seed.librea.invalid', 'Paper Bridges', 'Nora Fielding', 5
  UNION ALL SELECT 'libreaseedreader08', 'reader08@seed.librea.invalid', 'The Lantern Archive', 'Mira Vale', 6
  UNION ALL SELECT 'libreaseedreader08', 'reader08@seed.librea.invalid', 'A Map of Quiet Moons', 'Mira Vale', 5
  UNION ALL SELECT 'libreaseedreader08', 'reader08@seed.librea.invalid', 'The Last Orchard Train', 'Elias North', 6
  UNION ALL SELECT 'libreaseedreader08', 'reader08@seed.librea.invalid', 'The Observatory of Lost Hours', 'Mira Vale', 6
  UNION ALL SELECT 'libreaseedreader08', 'reader08@seed.librea.invalid', 'A Mile Beyond the Station', 'Elias North', 5
  UNION ALL SELECT 'libreaseedreader08', 'reader08@seed.librea.invalid', 'Paper Bridges', 'Nora Fielding', 9
  UNION ALL SELECT 'libreaseedreader09', 'reader09@seed.librea.invalid', 'The Lantern Archive', 'Mira Vale', 5
  UNION ALL SELECT 'libreaseedreader09', 'reader09@seed.librea.invalid', 'A Map of Quiet Moons', 'Mira Vale', 6
  UNION ALL SELECT 'libreaseedreader09', 'reader09@seed.librea.invalid', 'The Last Orchard Train', 'Elias North', 5
  UNION ALL SELECT 'libreaseedreader09', 'reader09@seed.librea.invalid', 'The Observatory of Lost Hours', 'Mira Vale', 7
  UNION ALL SELECT 'libreaseedreader09', 'reader09@seed.librea.invalid', 'A Mile Beyond the Station', 'Elias North', 6
  UNION ALL SELECT 'libreaseedreader09', 'reader09@seed.librea.invalid', 'Paper Bridges', 'Nora Fielding', 8
  UNION ALL SELECT 'libreaseedreader10', 'reader10@seed.librea.invalid', 'The Lantern Archive', 'Mira Vale', 7
  UNION ALL SELECT 'libreaseedreader10', 'reader10@seed.librea.invalid', 'A Map of Quiet Moons', 'Mira Vale', 5
  UNION ALL SELECT 'libreaseedreader10', 'reader10@seed.librea.invalid', 'The Last Orchard Train', 'Elias North', 7
  UNION ALL SELECT 'libreaseedreader10', 'reader10@seed.librea.invalid', 'The Observatory of Lost Hours', 'Mira Vale', 5
  UNION ALL SELECT 'libreaseedreader10', 'reader10@seed.librea.invalid', 'A Mile Beyond the Station', 'Elias North', 4
  UNION ALL SELECT 'libreaseedreader10', 'reader10@seed.librea.invalid', 'Paper Bridges', 'Nora Fielding', 9
  UNION ALL SELECT 'libreaseedreader', 'reader@seed.librea.invalid', 'The Moonlit Conservatory', 'Selene Hart', 9
  UNION ALL SELECT 'libreaseedreader', 'reader@seed.librea.invalid', 'The Orchard of Maps', 'Rowan March', 8
  UNION ALL SELECT 'libreaseedreader', 'reader@seed.librea.invalid', 'A Garden for Comets', 'Cora Finch', 9
  UNION ALL SELECT 'libreaseedreader', 'reader@seed.librea.invalid', 'The Museum of Small Stars', 'Juniper Hale', 8
  UNION ALL SELECT 'libreaseedreader02', 'reader02@seed.librea.invalid', 'The Moonlit Conservatory', 'Selene Hart', 8
  UNION ALL SELECT 'libreaseedreader02', 'reader02@seed.librea.invalid', 'The Orchard of Maps', 'Rowan March', 9
  UNION ALL SELECT 'libreaseedreader02', 'reader02@seed.librea.invalid', 'A Garden for Comets', 'Cora Finch', 8
  UNION ALL SELECT 'libreaseedreader02', 'reader02@seed.librea.invalid', 'The Museum of Small Stars', 'Juniper Hale', 9
  UNION ALL SELECT 'libreaseedreader03', 'reader03@seed.librea.invalid', 'The Moonlit Conservatory', 'Selene Hart', 9
  UNION ALL SELECT 'libreaseedreader03', 'reader03@seed.librea.invalid', 'The Orchard of Maps', 'Rowan March', 8
  UNION ALL SELECT 'libreaseedreader03', 'reader03@seed.librea.invalid', 'A Garden for Comets', 'Cora Finch', 9
  UNION ALL SELECT 'libreaseedreader03', 'reader03@seed.librea.invalid', 'The Museum of Small Stars', 'Juniper Hale', 8
  UNION ALL SELECT 'libreaseedreader04', 'reader04@seed.librea.invalid', 'The Moonlit Conservatory', 'Selene Hart', 8
  UNION ALL SELECT 'libreaseedreader04', 'reader04@seed.librea.invalid', 'The Orchard of Maps', 'Rowan March', 8
  UNION ALL SELECT 'libreaseedreader04', 'reader04@seed.librea.invalid', 'A Garden for Comets', 'Cora Finch', 9
  UNION ALL SELECT 'libreaseedreader04', 'reader04@seed.librea.invalid', 'The Museum of Small Stars', 'Juniper Hale', 9
  UNION ALL SELECT 'libreaseedreader05', 'reader05@seed.librea.invalid', 'The Blue Hour Ledger', 'Dorian Lake', 9
  UNION ALL SELECT 'libreaseedreader05', 'reader05@seed.librea.invalid', 'The Northbound Signal', 'Soren Pike', 9
  UNION ALL SELECT 'libreaseedreader05', 'reader05@seed.librea.invalid', 'The Missing Index', 'Dorian Lake', 9
  UNION ALL SELECT 'libreaseedreader05', 'reader05@seed.librea.invalid', 'Three Stops to Morning', 'Soren Pike', 8
  UNION ALL SELECT 'libreaseedreader06', 'reader06@seed.librea.invalid', 'The Blue Hour Ledger', 'Dorian Lake', 8
  UNION ALL SELECT 'libreaseedreader06', 'reader06@seed.librea.invalid', 'The Northbound Signal', 'Soren Pike', 9
  UNION ALL SELECT 'libreaseedreader06', 'reader06@seed.librea.invalid', 'The Missing Index', 'Dorian Lake', 8
  UNION ALL SELECT 'libreaseedreader06', 'reader06@seed.librea.invalid', 'Three Stops to Morning', 'Soren Pike', 9
  UNION ALL SELECT 'libreaseedreader07', 'reader07@seed.librea.invalid', 'The Blue Hour Ledger', 'Dorian Lake', 9
  UNION ALL SELECT 'libreaseedreader07', 'reader07@seed.librea.invalid', 'The Northbound Signal', 'Soren Pike', 8
  UNION ALL SELECT 'libreaseedreader07', 'reader07@seed.librea.invalid', 'The Missing Index', 'Dorian Lake', 9
  UNION ALL SELECT 'libreaseedreader07', 'reader07@seed.librea.invalid', 'Three Stops to Morning', 'Soren Pike', 9
  UNION ALL SELECT 'libreaseedreader08', 'reader08@seed.librea.invalid', 'The Quiet Engine', 'Ivo Calder', 9
  UNION ALL SELECT 'libreaseedreader08', 'reader08@seed.librea.invalid', 'The Tidal Clock', 'Orin Bell', 8
  UNION ALL SELECT 'libreaseedreader08', 'reader08@seed.librea.invalid', 'The Glasswing Atlas', 'Elara Voss', 9
  UNION ALL SELECT 'libreaseedreader08', 'reader08@seed.librea.invalid', 'The Snowbound Observatory', 'Callum Snow', 8
  UNION ALL SELECT 'libreaseedreader09', 'reader09@seed.librea.invalid', 'The Quiet Engine', 'Ivo Calder', 8
  UNION ALL SELECT 'libreaseedreader09', 'reader09@seed.librea.invalid', 'The Tidal Clock', 'Orin Bell', 9
  UNION ALL SELECT 'libreaseedreader09', 'reader09@seed.librea.invalid', 'The Glasswing Atlas', 'Elara Voss', 8
  UNION ALL SELECT 'libreaseedreader09', 'reader09@seed.librea.invalid', 'The Snowbound Observatory', 'Callum Snow', 9
  UNION ALL SELECT 'libreaseedreader10', 'reader10@seed.librea.invalid', 'The Quiet Engine', 'Ivo Calder', 9
  UNION ALL SELECT 'libreaseedreader10', 'reader10@seed.librea.invalid', 'The Tidal Clock', 'Orin Bell', 8
  UNION ALL SELECT 'libreaseedreader10', 'reader10@seed.librea.invalid', 'The Glasswing Atlas', 'Elara Voss', 9
  UNION ALL SELECT 'libreaseedreader10', 'reader10@seed.librea.invalid', 'The Snowbound Observatory', 'Callum Snow', 9
) AS s
JOIN `users` AS u ON u.`login` = s.`login` AND u.`email` = s.`email`
JOIN (
  SELECT MIN(`id`) AS `id`, `tytul`, `autor`
  FROM `books`
  GROUP BY `tytul`, `autor`
) AS b ON b.`tytul` = s.`title` AND b.`autor` = s.`author`
WHERE NOT EXISTS (
  SELECT 1 FROM `ratings` AS existing
  WHERE existing.`user` = s.`login` AND existing.`book` = b.`id`
);

-- After importing, call POST /neighbours/recompute as a demo reader once;
-- future rating changes recompute neighbours automatically.

-- Ten sample posts, one for each seeded reader.
INSERT INTO `posts` (`title`, `text`, `thumbnail`, `user`)
SELECT s.`title`, s.`text`, '', u.`login`
FROM (
  SELECT 'libreaseedreader' AS `login`, 'reader@seed.librea.invalid' AS `email`, 'A Small Ritual for Big Reading Goals' AS `title`, '<p>Choose a comfortable place, set aside a little time, and let one page lead to the next.</p><p>This fictional sample post is here to make the local demo feed feel lived in. Keep a note of a detail that surprised you, and return to it after the chapter.</p>' AS `text`
  UNION ALL SELECT 'libreaseedreader02', 'reader02@seed.librea.invalid', 'Notes from a Night Train', '<p>The best part of a night train is watching small lights appear and disappear beyond the window.</p><p>This fictional travel note collects a few reading thoughts from a long journey.</p>'
  UNION ALL SELECT 'libreaseedreader03', 'reader03@seed.librea.invalid', 'How to Keep a Reading Journal', '<p>A useful journal does not need to be tidy. Save a question, a surprising image, or a sentence about how a chapter made you feel.</p><p>These are original demo notes for exploring the posts page.</p>'
  UNION ALL SELECT 'libreaseedreader04', 'reader04@seed.librea.invalid', 'Three Books for a Rainy Weekend', '<p>For a rainy weekend, choose one mystery, one quiet story, and one book that takes you somewhere unfamiliar.</p><p>There is no required order; the point is to make room for a good afternoon.</p>'
  UNION ALL SELECT 'libreaseedreader05', 'reader05@seed.librea.invalid', 'The Joy of Rereading', '<p>Returning to a familiar book can reveal how much the reader has changed.</p><p>Try noticing which details feel different this time around.</p>'
  UNION ALL SELECT 'libreaseedreader06', 'reader06@seed.librea.invalid', 'A Shelf for Unfinished Books', '<p>An unfinished book is not a failure. Sometimes it is simply a book for another season.</p><p>This demo post celebrates reading at your own pace.</p>'
  UNION ALL SELECT 'libreaseedreader07', 'reader07@seed.librea.invalid', 'Small Libraries, Big Worlds', '<p>A small shelf can hold an enormous range of places, voices, and ideas.</p><p>Make a list of the settings you have visited through books this year.</p>'
  UNION ALL SELECT 'libreaseedreader08', 'reader08@seed.librea.invalid', 'Reading in Short Sessions', '<p>Ten focused minutes can be enough to return to a story and keep its thread.</p><p>Short sessions count, especially on busy days.</p>'
  UNION ALL SELECT 'libreaseedreader09', 'reader09@seed.librea.invalid', 'A Map of Favorite Characters', '<p>Some characters stay with us because of a choice they made, not because they were perfect.</p><p>Keep a list of the decisions you still think about after finishing a book.</p>'
  UNION ALL SELECT 'libreaseedreader10', 'reader10@seed.librea.invalid', 'What Makes a Good Book Club?', '<p>A welcoming book club makes room for different readings of the same story.</p><p>Good questions are often more useful than quick answers.</p>'
) AS s
JOIN `users` AS u ON u.`login` = s.`login` AND u.`email` = s.`email`
WHERE NOT EXISTS (
  SELECT 1 FROM `posts` AS p
  WHERE p.`title` = s.`title` AND p.`user` = s.`login`
);

-- Ten collections with three books apiece.
INSERT INTO `collections` (`user`, `name`, `books`, `description`, `private`)
SELECT u.`login`, s.`name`,
       CONCAT('[{"id":', b1.`id`, '},{"id":', b2.`id`, '},{"id":', b3.`id`, '}]'),
       s.`description`, 0
FROM (
  SELECT 'libreaseedreader' AS `login`, 'reader@seed.librea.invalid' AS `email`, 'Seed Reading List' AS `name`, 'A small fictional reading list added by the local demo seed.' AS `description`, 'The Lantern Archive' AS `title1`, 'Mira Vale' AS `author1`, 'A Map of Quiet Moons' AS `title2`, 'Mira Vale' AS `author2`, 'The Last Orchard Train' AS `title3`, 'Elias North' AS `author3`
  UNION ALL SELECT 'libreaseedreader02', 'reader02@seed.librea.invalid', 'Night Sky Shelf', 'Stories for looking up at the night sky.', 'The Lantern Archive', 'Mira Vale', 'A Garden for Comets', 'Cora Finch', 'The Glasswing Atlas', 'Elara Voss'
  UNION ALL SELECT 'libreaseedreader03', 'reader03@seed.librea.invalid', 'Rainy Day Mysteries', 'Fictional mysteries for a quiet afternoon.', 'The Last Orchard Train', 'Elias North', 'The Northbound Signal', 'Soren Pike', 'The Blue Hour Ledger', 'Dorian Lake'
  UNION ALL SELECT 'libreaseedreader04', 'reader04@seed.librea.invalid', 'Quiet Worlds', 'Gentle journeys through imagined places.', 'A Map of Quiet Moons', 'Mira Vale', 'The Quiet Engine', 'Ivo Calder', 'The Glasswing Atlas', 'Elara Voss'
  UNION ALL SELECT 'libreaseedreader05', 'reader05@seed.librea.invalid', 'Letters and Seasons', 'Stories shaped by weather, distance, and letters.', 'Winterglass Letters', 'Lena Frost', 'Under Cedar Rain', 'Tamsin Reed', 'The Last Page in June', 'Theo Marlow'
  UNION ALL SELECT 'libreaseedreader06', 'reader06@seed.librea.invalid', 'Maps and Memory', 'Books about places that remember their past.', 'The Orchard of Maps', 'Rowan March', 'The Museum of Small Stars', 'Juniper Hale', 'The Observatory of Lost Hours', 'Mira Vale'
  UNION ALL SELECT 'libreaseedreader07', 'reader07@seed.librea.invalid', 'River Stories', 'Fictional journeys beside and beneath rivers.', 'The House Above the River', 'Ansel Wren', 'The River Beneath Stone', 'Bram Alder', 'A Field of Echoes', 'Iris Fen'
  UNION ALL SELECT 'libreaseedreader08', 'reader08@seed.librea.invalid', 'Unusual Machines', 'Inventive stories about machines and their makers.', 'The Tidal Clock', 'Orin Bell', 'The Quiet Engine', 'Ivo Calder', 'The Northbound Signal', 'Soren Pike'
  UNION ALL SELECT 'libreaseedreader09', 'reader09@seed.librea.invalid', 'Gardens After Dark', 'Gardens with a hint of mystery and magic.', 'The Moonlit Conservatory', 'Selene Hart', 'The Hollow Lantern', 'Maeve Hollow', 'The Seed Library', 'Cora Finch'
  UNION ALL SELECT 'libreaseedreader10', 'reader10@seed.librea.invalid', 'Long Journeys', 'Stories for the long way home.', 'A Mile Beyond the Station', 'Elias North', 'The Snowbound Observatory', 'Callum Snow', 'Paper Bridges', 'Nora Fielding'
) AS s
JOIN `users` AS u ON u.`login` = s.`login` AND u.`email` = s.`email`
JOIN `books` AS b1 ON b1.`tytul` = s.`title1` AND b1.`autor` = s.`author1`
JOIN `books` AS b2 ON b2.`tytul` = s.`title2` AND b2.`autor` = s.`author2`
JOIN `books` AS b3 ON b3.`tytul` = s.`title3` AND b3.`autor` = s.`author3`
WHERE NOT EXISTS (
  SELECT 1 FROM `collections` AS c
  WHERE c.`user` = s.`login` AND c.`name` = s.`name`
);

-- Twenty original sample quotes, associated with seeded users and books.
INSERT INTO `quotes` (`user`, `book`, `text`)
SELECT u.`login`, b.`id`, s.`text`
FROM (
  SELECT 'libreaseedreader' AS `login`, 'reader@seed.librea.invalid' AS `email`, 'The Lantern Archive' AS `title`, 'Mira Vale' AS `author`, 'At dawn, the archive returned one star to the sky.' AS `text`
  UNION ALL SELECT 'libreaseedreader', 'reader@seed.librea.invalid', 'A Map of Quiet Moons', 'Mira Vale', 'Every blank space on a map is an invitation.'
  UNION ALL SELECT 'libreaseedreader02', 'reader02@seed.librea.invalid', 'The Last Orchard Train', 'Elias North', 'The orchard had kept the station lights long after the trains stopped.'
  UNION ALL SELECT 'libreaseedreader02', 'reader02@seed.librea.invalid', 'Paper Bridges', 'Nora Fielding', 'A letter can be a bridge small enough to fold and carry.'
  UNION ALL SELECT 'libreaseedreader03', 'reader03@seed.librea.invalid', 'Under Cedar Rain', 'Tamsin Reed', 'The rain made every path sound like a story beginning.'
  UNION ALL SELECT 'libreaseedreader03', 'reader03@seed.librea.invalid', 'The Tidal Clock', 'Orin Bell', 'The clock was never late; the sea was simply early.'
  UNION ALL SELECT 'libreaseedreader04', 'reader04@seed.librea.invalid', 'The Moonlit Conservatory', 'Selene Hart', 'Some flowers open only when no one is asking them to.'
  UNION ALL SELECT 'libreaseedreader04', 'reader04@seed.librea.invalid', 'The Orchard of Maps', 'Rowan March', 'Every tree marked a place someone had promised to return to.'
  UNION ALL SELECT 'libreaseedreader05', 'reader05@seed.librea.invalid', 'The Quiet Engine', 'Ivo Calder', 'The quietest machines leave the most room for thought.'
  UNION ALL SELECT 'libreaseedreader05', 'reader05@seed.librea.invalid', 'Winterglass Letters', 'Lena Frost', 'Winter kept the letters safe until spring could read them.'
  UNION ALL SELECT 'libreaseedreader06', 'reader06@seed.librea.invalid', 'The House Above the River', 'Ansel Wren', 'The house remembered every crossing, even the ones made alone.'
  UNION ALL SELECT 'libreaseedreader06', 'reader06@seed.librea.invalid', 'A Garden for Comets', 'Cora Finch', 'We planted the seeds before we knew what the sky would bring.'
  UNION ALL SELECT 'libreaseedreader07', 'reader07@seed.librea.invalid', 'The Blue Hour Ledger', 'Dorian Lake', 'At dusk, the missing names returned between the lines.'
  UNION ALL SELECT 'libreaseedreader07', 'reader07@seed.librea.invalid', 'The Hollow Lantern', 'Maeve Hollow', 'A little light is still a kind of answer.'
  UNION ALL SELECT 'libreaseedreader08', 'reader08@seed.librea.invalid', 'The Northbound Signal', 'Soren Pike', 'Someone was calling from a future that had not arrived.'
  UNION ALL SELECT 'libreaseedreader08', 'reader08@seed.librea.invalid', 'The Glasswing Atlas', 'Elara Voss', 'The smallest wings drew the largest maps.'
  UNION ALL SELECT 'libreaseedreader09', 'reader09@seed.librea.invalid', 'The River Beneath Stone', 'Bram Alder', 'The river carried no secrets; only people tried to bury them.'
  UNION ALL SELECT 'libreaseedreader09', 'reader09@seed.librea.invalid', 'The Museum of Small Stars', 'Juniper Hale', 'Ordinary things become extraordinary when someone remembers.'
  UNION ALL SELECT 'libreaseedreader10', 'reader10@seed.librea.invalid', 'The Last Page in June', 'Theo Marlow', 'The ending changed because the reader had changed.'
  UNION ALL SELECT 'libreaseedreader10', 'reader10@seed.librea.invalid', 'A Field of Echoes', 'Iris Fen', 'The wind returned the song with one note missing.'
) AS s
JOIN `users` AS u ON u.`login` = s.`login` AND u.`email` = s.`email`
JOIN `books` AS b ON b.`tytul` = s.`title` AND b.`autor` = s.`author`
WHERE NOT EXISTS (
  SELECT 1 FROM `quotes` AS q
  WHERE q.`user` = u.`login` AND q.`book` = b.`id` AND q.`text` = s.`text`
);

-- Twenty original sample reviews, also safe to re-run.
INSERT INTO `reviews` (`user`, `book`, `text`, `spoiler`)
SELECT u.`login`, b.`id`, s.`text`, 0
FROM (
  SELECT 'libreaseedreader' AS `login`, 'reader@seed.librea.invalid' AS `email`, 'The Lantern Archive' AS `title`, 'Mira Vale' AS `author`, 'A gentle, imaginative story with a lovely sense of wonder. The observatory setting makes the quiet moments memorable.' AS `text`
  UNION ALL SELECT 'libreaseedreader', 'reader@seed.librea.invalid', 'A Map of Quiet Moons', 'Mira Vale', 'A thoughtful science-fiction adventure that rewards taking the time to notice its small details.'
  UNION ALL SELECT 'libreaseedreader02', 'reader02@seed.librea.invalid', 'The Last Orchard Train', 'Elias North', 'A compact mystery with a memorable setting and a satisfying sense of place.'
  UNION ALL SELECT 'libreaseedreader02', 'reader02@seed.librea.invalid', 'Paper Bridges', 'Nora Fielding', 'A warm story about patient communication and the small choices that reconnect people.'
  UNION ALL SELECT 'libreaseedreader03', 'reader03@seed.librea.invalid', 'Under Cedar Rain', 'Tamsin Reed', 'The village and greenhouse are vividly imagined, and the story moves at a calming pace.'
  UNION ALL SELECT 'libreaseedreader03', 'reader03@seed.librea.invalid', 'The Tidal Clock', 'Orin Bell', 'A clever premise supported by charming details about craft and invention.'
  UNION ALL SELECT 'libreaseedreader04', 'reader04@seed.librea.invalid', 'The Moonlit Conservatory', 'Selene Hart', 'A dreamy setting and a thoughtful main character make this an easy recommendation.'
  UNION ALL SELECT 'libreaseedreader04', 'reader04@seed.librea.invalid', 'The Orchard of Maps', 'Rowan March', 'A layered family story with a setting that feels full of history.'
  UNION ALL SELECT 'libreaseedreader05', 'reader05@seed.librea.invalid', 'The Quiet Engine', 'Ivo Calder', 'The unusual journey gives the characters plenty of room to surprise the reader.'
  UNION ALL SELECT 'libreaseedreader05', 'reader05@seed.librea.invalid', 'Winterglass Letters', 'Lena Frost', 'The letter format makes the changing seasons feel personal and immediate.'
  UNION ALL SELECT 'libreaseedreader06', 'reader06@seed.librea.invalid', 'The House Above the River', 'Ansel Wren', 'An atmospheric story about home, memory, and the meaning of belonging.'
  UNION ALL SELECT 'libreaseedreader06', 'reader06@seed.librea.invalid', 'A Garden for Comets', 'Cora Finch', 'A hopeful, original premise with many small details worth remembering.'
  UNION ALL SELECT 'libreaseedreader07', 'reader07@seed.librea.invalid', 'The Blue Hour Ledger', 'Dorian Lake', 'A moody archival mystery that keeps its central question intriguing.'
  UNION ALL SELECT 'libreaseedreader07', 'reader07@seed.librea.invalid', 'The Hollow Lantern', 'Maeve Hollow', 'Folklore and everyday village life come together in a lively way.'
  UNION ALL SELECT 'libreaseedreader08', 'reader08@seed.librea.invalid', 'The Northbound Signal', 'Soren Pike', 'An engaging science-fiction mystery with a strong sense of atmosphere.'
  UNION ALL SELECT 'libreaseedreader08', 'reader08@seed.librea.invalid', 'The Glasswing Atlas', 'Elara Voss', 'The natural-history details make this imagined expedition especially vivid.'
  UNION ALL SELECT 'libreaseedreader09', 'reader09@seed.librea.invalid', 'The River Beneath Stone', 'Bram Alder', 'A well-paced adventure with an appealing mix of history and discovery.'
  UNION ALL SELECT 'libreaseedreader09', 'reader09@seed.librea.invalid', 'The Museum of Small Stars', 'Juniper Hale', 'A quiet collection of human stories that makes ordinary objects feel significant.'
  UNION ALL SELECT 'libreaseedreader10', 'reader10@seed.librea.invalid', 'The Last Page in June', 'Theo Marlow', 'A playful reading-group mystery with a lovely reflection on how stories change us.'
  UNION ALL SELECT 'libreaseedreader10', 'reader10@seed.librea.invalid', 'A Field of Echoes', 'Iris Fen', 'The soundscape and landscape make this reflective story stand out.'
) AS s
JOIN `users` AS u ON u.`login` = s.`login` AND u.`email` = s.`email`
JOIN `books` AS b ON b.`tytul` = s.`title` AND b.`autor` = s.`author`
WHERE NOT EXISTS (
  SELECT 1 FROM `reviews` AS r
  WHERE r.`user` = u.`login` AND r.`book` = b.`id` AND r.`text` = s.`text`
);

COMMIT;

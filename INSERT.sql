INSERT INTO Genres (name) VALUES
('Pop'), ('Rock'), ('Jazz');

INSERT INTO Artists (name) VALUES
('Artist One'), ('Artist Two'), ('Artist Three'), ('SoloArtist');

INSERT INTO Artist_Genres (artist_id, genre_id) VALUES
(1, 1), (1, 2),
(2, 3),
(3, 1),
(4, 2), (4, 3);

INSERT INTO Albums (title, release_year) VALUES
('Album 2019', 2019),
('Album 2020', 2020),
('Album 2018', 2018),
('Album 2021', 2021);

INSERT INTO Album_Artists (album_id, artist_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4);

INSERT INTO Tracks (title, duration, album_id) VALUES
('Track A', '00:03:45', 1),
('Track B', '00:04:20', 2),
('Track C', '00:05:10', 3),
('Track D', '00:02:50', 4),
('Track E', '00:04:00', 1),
('Track F', '00:03:30', 2);

INSERT INTO Compilation (name, release_year) VALUES
('Compilation 2019', 2019),
('Compilation 2020', 2020),
('Compilation 2021', 2021),
('Exclusive Collection', 2020);

INSERT INTO Compilation_Tracks (compilation_id, track_id) VALUES
(1, 1),
(1, 3),
(2, 2),
(2, 5),
(3, 4),
(4, 6);


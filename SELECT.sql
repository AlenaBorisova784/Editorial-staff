SELECT title, duration
FROM Tracks
ORDER BY duration DESC
LIMIT 1;

SELECT title
FROM Tracks
WHERE EXTRACT(EPOCH FROM duration) >= 210;

SELECT name
FROM Compilation
WHERE release_year BETWEEN 2018 AND 2020;

SELECT name
FROM Artists
WHERE POSITION(' ' IN name) = 0;

SELECT title
FROM Tracks
WHERE LOWER(title) ILIKE 'my'
   OR LOWER(title) ILIKE 'my %'
   OR LOWER(title) ILIKE '% my'
   OR LOWER(title) ILIKE '% my %';

SELECT g.name AS genre, COUNT(DISTINCT ag.artist_id) AS artist_count
FROM Genres g
LEFT JOIN Artist_Genres ag ON g.id = ag.genre_id
GROUP BY g.name;

SELECT COUNT(*) AS tracks_in_2019_2020
FROM Tracks t
JOIN Albums a ON t.album_id = a.id
WHERE a.release_year BETWEEN 2019 AND 2020;

SELECT a.title AS album_title,
       AVG(EXTRACT(EPOCH FROM t.duration) / 60) AS avg_duration_minutes
FROM Tracks t
JOIN Albums a ON t.album_id = a.id
GROUP BY a.title;

SELECT a.name
FROM Artists a
LEFT JOIN Album_Artists aa ON a.id = aa.artist_id
LEFT JOIN Albums al ON aa.album_id = al.id
WHERE a.id NOT IN (
    SELECT aa2.artist_id
    FROM Album_Artists aa2
    JOIN Albums al2 ON aa2.album_id = al2.id
    WHERE al2.release_year = 2020
)
GROUP BY a.id, a.name;

SELECT DISTINCT c.name
FROM Compilation c
JOIN Compilation_Tracks ct ON c.id = ct.compilation_id
JOIN Tracks t ON ct.track_id = t.id
JOIN Track_Artists at ON t.id = at.track_id
JOIN Artists a ON at.artist_id = a.id
WHERE a.name = 'Artist One';
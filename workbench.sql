-- Trace a tournament bracket
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.bracket (id TEXT PRIMARY KEY, parent TEXT);

INSERT INTO unishop.bracket VALUES ('GameA', 'Semi'), ('GameB', 'Semi'), ('Semi', 'Final'), ('GameC', 'Final'), ('Final', NULL);

SELECT id
FROM unishop.bracket
WHERE parent = 'Final'
ORDER BY id;

SELECT a.id, b.parent
FROM unishop.bracket a
JOIN unishop.bracket b ON a.parent = b.id
WHERE b.parent = 'Final'
ORDER BY a.id;

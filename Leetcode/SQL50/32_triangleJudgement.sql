SELECT
    x,
    y,
    z,
    CASE
        WHEN x + y > z
         AND x + z > y
         AND y + z > x
        THEN 'Yes'
        ELSE 'No'
    END AS triangle
FROM Triangle;




-- since only largest side matter
SELECT
    x,
    y,
    z,
    CASE
        WHEN x + y + z - GREATEST(x, y, z) > GREATEST(x, y, z)
        THEN 'Yes'
        ELSE 'No'
    END AS triangle
FROM Triangle;
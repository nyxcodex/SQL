SELECT 
    d.name AS Department,
    e.name AS Employee,
    e.salary AS Salary
FROM (
    SELECT 
        name,
        salary,
        departmentId,
        DENSE_RANK() OVER (
            PARTITION BY departmentId
            ORDER BY salary DESC
        ) AS rnk
    FROM Employee
) e
JOIN Department d
    ON e.departmentId = d.id
WHERE e.rnk <= 3;



-- DENSE_RANK() is a SQL window function that assigns a rank to rows based on a specified ordering.
-- The important thing is: same values get the same rank, and the next rank does not skip.

-- Example

-- Suppose salaries in one department are:

-- Employee	    Salary	        DENSE_RANK
-- A	        100000	        1
-- B	        90000	        2
-- C	        90000	        2
-- D	        80000	        3
-- E	        70000	        4
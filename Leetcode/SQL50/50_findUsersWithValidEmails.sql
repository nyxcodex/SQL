SELECT 
    user_id, 
    name, 
    mail
FROM users
WHERE 
    -- Check the overall email format:
    -- 1. First character must be a letter
    -- 2. Remaining characters can be letters, digits, _, ., or -
    -- 3. Email must end with @leetcode.com
    mail REGEXP '^[a-zA-Z][a-zA-Z0-9_.-]*@leetcode\\.com$' 
    
    -- Ensure @leetcode.com is in exact lowercase
    -- BINARY makes the comparison case-sensitive
    AND mail LIKE BINARY '%@leetcode.com';
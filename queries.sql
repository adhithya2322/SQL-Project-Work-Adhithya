-- Creating a table for storing posts
CREATE TABLE posts (
    post_id INT PRIMARY KEY,
    user_id INT,
    content TEXT,
    sentiment VARCHAR(20)
);

-- Count posts per user
SELECT user_id, COUNT(post_id) AS total_posts
FROM posts
GROUP BY user_id;

-- Filter negative / depressive posts
SELECT * 
FROM posts
WHERE sentiment = 'negative';

-- Join posts with user details
SELECT p.post_id, p.content, u.age, u.gender
FROM posts p
JOIN users u ON p.user_id = u.user_id;

-- Find users with most negative posts
SELECT user_id, COUNT(*) AS negative_count
FROM posts
WHERE sentiment = 'negative'
GROUP BY user_id
ORDER BY negative_count DESC;

-- Search posts containing specific keywords
SELECT *
FROM posts
WHERE content LIKE '%sad%' OR content LIKE '%depressed%';

-- Delete duplicate posts
DELETE FROM posts
WHERE post_id NOT IN (
    SELECT MIN(post_id)
    FROM posts
    GROUP BY content, user_id
);

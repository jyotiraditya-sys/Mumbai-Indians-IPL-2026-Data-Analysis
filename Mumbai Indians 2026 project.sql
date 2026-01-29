create database Cricket;
use Cricket;
CREATE TABLE Mumbai_Indians_2026 (
    Jersey_No INT,
    Name VARCHAR(255),
    Role VARCHAR(255),
    Country VARCHAR(255),
    Matches_Played INT,
    Runs INT,
    Wickets INT,
    Batting_Avg FLOAT,
    Bowling_Avg FLOAT,
    50s INT,
    100s INT,
    Total_Runs INT,
    Strike_Rate FLOAT,
    Economy_Rate FLOAT,
    High_Score INT,
    Best_Bowling VARCHAR(255),
    Batting_Position VARCHAR(255),
    Bowling_Position VARCHAR(255),
    Image_URL VARCHAR(255)
);

-- Q1. Retrieve all players who are classified as 'Batsman'.
SELECT Name, Country, Runs 
FROM Mumbai_Indians_2026 
WHERE Role = 'Batsman';

-- Q2. List all international players (Non-Indian) in the squad.
SELECT Name, Country, Role 
FROM Mumbai_Indians_2026 
WHERE Country <> 'India';

-- Q3. Find players who have a Strike Rate greater than 140.
SELECT Name, Strike_Rate 
FROM Mumbai_Indians_2026 
WHERE Strike_Rate > 140 
ORDER BY Strike_Rate DESC;

-- Q4. Calculate the average Batting Average for each Role.
SELECT Role, ROUND(AVG(Batting_Avg), 2) AS Average_Batting_Avg
FROM Mumbai_Indians_2026
GROUP BY Role;

-- Q5. Identify players who have scored at least one Century (100s) or more than five Half-Centuries (50s).
SELECT Name, "100s", "50s"
FROM Mumbai_Indians_2026
WHERE "100s" >= 1 OR "50s" > 5;

-- Q6. Find the top 3 bowlers with the lowest Economy Rate who have played more than 10 matches.
SELECT Name, Economy_Rate, Matches_Played
FROM Mumbai_Indians_2026
WHERE Wickets > 0 AND Matches_Played > 10
ORDER BY Economy_Rate ASC
LIMIT 3;

-- Q7. Rank players within their respective Roles based on their Total Runs using a Window Function.
SELECT 
    Name, 
    Role, 
    Total_Runs,
    RANK() OVER (PARTITION BY Role ORDER BY Total_Runs DESC) as Rank_In_Role
FROM Mumbai_Indians_2026;

-- Q8. Create a "Performance Status" column using a CASE statement based on Batting Average.
SELECT Name, Batting_Avg,
CASE 
    WHEN Batting_Avg >= 40 THEN 'Elite'
    WHEN Batting_Avg >= 30 AND Batting_Avg < 40 THEN 'Great'
    WHEN Batting_Avg >= 20 AND Batting_Avg < 30 THEN 'Average'
    ELSE 'Needs Improvement'
END AS Performance_Category
FROM Mumbai_Indians_2026
WHERE Role IN ('Batsman', 'All-Rounder', 'WK-Batsman');
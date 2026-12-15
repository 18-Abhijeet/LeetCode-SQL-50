SELECT contest_id,
    ROUND
        (COUNT(User_id) * 100.0 / (SELECT COUNT(*) FROM Users),2) AS Percentage

        FROM Register
        GROUP BY contest_id
        ORDER BY percentage DESC, contest_id ASC;







   

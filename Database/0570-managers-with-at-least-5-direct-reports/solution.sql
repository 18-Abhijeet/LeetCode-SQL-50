-- Write your PostgreSQL query statement below
SELECT name FROM Employee
WHERE id IN(
    SELECT managerID FROM Employee
    WHERE managerID IS NOT null
    GROUP BY managerID
    HAVING COUNT(*)>=5
);






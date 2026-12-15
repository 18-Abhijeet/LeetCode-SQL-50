-- Write your PostgreSQL query statement below
SELECT unique_id ,name 
FROM employees E
LEFT JOIN EmployeeUNI U
on E.id = U.id;

/*SELECT m1.machine_id , AVG(m2.timestamp - m1.timestamp) AS processing_time
from Activity m1
JOIN Activity m2
on m1.machine_id = m2.machine_id AND m1.process_id = m2.process_id
AND m1.activity_type='start' AND m2.activity_type='end'
GROUP BY m1.machine_id;
*/

SELECT 
    m1.machine_id, 
    ROUND(CAST(AVG(m2.timestamp - m1.timestamp) AS numeric), 3) AS processing_time
FROM Activity m1
JOIN Activity m2
  ON m1.machine_id = m2.machine_id 
 AND m1.process_id = m2.process_id
 AND m1.activity_type = 'start' 
 AND m2.activity_type = 'end'
GROUP BY m1.machine_id;

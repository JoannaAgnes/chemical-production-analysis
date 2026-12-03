
WITH qr AS (SELECT pb.batch_id,
       pb.product_id,
       (SELECT p.product_name
        FROM products AS p
        WHERE p.product_id=pb.product_id) AS product_name,
       pb.production_date,
       qt.test_parameter,
       qt.measured_value,
       CASE WHEN qt.measured_value<qt.min_limit OR qt.measured_value>qt.max_limit THEN 'FAIL'
       ELSE 'PASS'END AS test_status
FROM production_batches AS pb 
LEFT JOIN quality_tests AS qt 
ON pb.batch_id=qt.batch_id
WHERE production_date >= '2026-01-01'
AND production_date < '2026-04-01')

SELECT
    EXTRACT(MONTH FROM production_date) AS month_number,
    TRIM(TO_CHAR(production_date, 'Month')) AS month,
    COUNT(qr.test_parameter) AS total_test,
    COUNT(CASE WHEN test_status = 'FAIL' THEN 1 END) AS failed_tests,
    ROUND((COUNT(CASE WHEN test_status='FAIL' THEN 1 END)*100.0/COUNT(qr.test_parameter)),2) AS pc_fail
FROM qr
GROUP BY EXTRACT(MONTH FROM production_date),
         TRIM(TO_CHAR(production_date, 'Month'))
ORDER BY month_number ASC;
       

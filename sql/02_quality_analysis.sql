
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
AND production_date < '2026-04-01'),

monthly_report AS (SELECT qr.product_name, 
       qr.product_id,
        COUNT(CASE WHEN test_status='FAIL' 
        AND production_date >= '2026-01-01'
        AND production_date < '2026-02-01' THEN 1 END) AS Jan_Fail_quality_test,
        COUNT(DISTINCT CASE WHEN test_status='FAIL' 
        AND production_date>= '2026-01-01'
        AND production_date< '2026-02-01' THEN qr.batch_id END) AS Jan_fail_batches, 
        COUNT(CASE WHEN test_status='FAIL'
        AND production_date >= '2026-02-01'
        AND production_date < '2026-03-01' THEN 1 END) AS Feb_Fail_quality_test,
        COUNT(DISTINCT CASE WHEN test_status='FAIL' 
        AND production_date>= '2026-02-01'
        AND production_date< '2026-03-01' THEN qr.batch_id END) AS Feb_fail_batches,
        COUNT(CASE WHEN test_status='FAIL'
        AND production_date >= '2026-03-01'
        AND production_date < '2026-04-01' THEN 1 END) AS Mar_Fail_quality_test,
        COUNT(DISTINCT CASE WHEN test_status='FAIL' 
        AND production_date>= '2026-03-01'
        AND production_date< '2026-04-01' THEN qr.batch_id END) AS Mar_fail_batches,
        COUNT(qr.test_parameter) AS total_tests,
        COUNT(DISTINCT qr.batch_id) AS total_batches 
        FROM qr
        GROUP BY qr.product_id, qr.product_name),

quality_report AS (
       SELECT monthly_report.*,
       Jan_Fail_quality_test+Mar_Fail_quality_test+Feb_Fail_quality_test AS total_test_fail,
       Jan_fail_batches+Feb_fail_batches+Mar_fail_batches AS total_batches_fail
       FROM monthly_report)

SELECT quality_report.*,
       ROUND((total_test_fail*100.0/total_tests),2) AS pc_tests,
       ROUND((total_batches_fail*100.0/total_batches),2) AS pc_batches 
FROM quality_report;

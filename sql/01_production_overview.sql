
WITH production_Jan AS (
    SELECT
        product_id,
        SUM(quantity_kg) AS jan_quantity
    FROM production_batches
    WHERE production_date >= '2026-01-01'
      AND production_date < '2026-02-01'
    GROUP BY product_id
),

production_Feb AS (
    SELECT
        product_id,
        SUM(quantity_kg) AS feb_quantity
    FROM production_batches
    WHERE production_date >= '2026-02-01'
      AND production_date < '2026-03-01'
    GROUP BY product_id
),

production_Mar AS (
    SELECT
        product_id,
        SUM(quantity_kg) AS mar_quantity
    FROM production_batches
    WHERE production_date >= '2026-03-01'
      AND production_date < '2026-04-01'
    GROUP BY product_id
),

production_report AS (
    SELECT
        CAST(p.product_id AS VARCHAR),
        p.product_category,
        p.product_name,
        COALESCE(pJ.jan_quantity, 0) AS january_kg,
        COALESCE(pF.feb_quantity, 0) AS february_kg,
        COALESCE(pM.mar_quantity, 0) AS march_kg,
        COALESCE(pJ.jan_quantity, 0)
            + COALESCE(pF.feb_quantity, 0)
            + COALESCE(pM.mar_quantity, 0) AS total_q1_kg
    FROM products AS p
    LEFT JOIN production_Jan AS pJ
        ON p.product_id = pJ.product_id
    LEFT JOIN production_Feb AS pF
        ON p.product_id = pF.product_id
    LEFT JOIN production_Mar AS pM
        ON p.product_id = pM.product_id
    ORDER BY total_q1_kg DESC
)

SELECT *
FROM production_report

UNION ALL

SELECT
    'TOTAL Q1',
    NULL,
    NULL,
    SUM(january_kg),
    SUM(february_kg),
    SUM(march_kg),
    SUM(total_q1_kg)
FROM production_report;

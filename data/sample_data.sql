
-- =====================================================
-- CHEMICAL PRODUCTION & QUALITY ANALYSIS
-- Sample database
-- PostgreSQL
-- =====================================================

-- 1. DROP TABLES
-- Allows the script to be executed again from scratch

DROP TABLE IF EXISTS quality_tests;
DROP TABLE IF EXISTS batch_materials;
DROP TABLE IF EXISTS production_batches;
DROP TABLE IF EXISTS materials;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;


-- 2. CREATE TABLES

CREATE TABLE suppliers (
    supplier_id INTEGER PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    country VARCHAR(50)
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    product_category VARCHAR(100)
);

CREATE TABLE materials (
    material_id INTEGER PRIMARY KEY,
    material_name VARCHAR(100) NOT NULL,
    supplier_id INTEGER REFERENCES suppliers(supplier_id),
    unit_cost NUMERIC(10,2) NOT NULL
);

CREATE TABLE production_batches (
    batch_id INTEGER PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    production_date DATE NOT NULL,
    quantity_kg NUMERIC(10,2) NOT NULL,
    production_status VARCHAR(30)
);

CREATE TABLE batch_materials (
    batch_material_id INTEGER PRIMARY KEY,
    batch_id INTEGER REFERENCES production_batches(batch_id),
    material_id INTEGER REFERENCES materials(material_id),
    quantity_used_kg NUMERIC(10,2) NOT NULL
);

CREATE TABLE quality_tests (
    test_id INTEGER PRIMARY KEY,
    batch_id INTEGER REFERENCES production_batches(batch_id),
    test_parameter VARCHAR(100) NOT NULL,
    measured_value NUMERIC(10,2),
    min_limit NUMERIC(10,2),
    max_limit NUMERIC(10,2),
    unit VARCHAR(20)
);


-- 3. INSERT SUPPLIERS

INSERT INTO suppliers VALUES
(1, 'ChemSupply Polska', 'Poland'),
(2, 'EuroChem GmbH', 'Germany'),
(3, 'Nordic Raw Materials', 'Sweden'),
(4, 'GlobalChem Ltd', 'UK');


-- 4. INSERT PRODUCTS

INSERT INTO products VALUES
(1, 'Sulfuric Acid', 'Inorganic Chemicals'),
(2, 'Sodium Hydroxide', 'Inorganic Chemicals'),
(3, 'Copper Sulfate', 'Metal Salts'),
(4, 'Sodium Chloride', 'Industrial Salts');


-- 5. INSERT MATERIALS

INSERT INTO materials VALUES
(1, 'Sulfur', 1, 4.50),
(2, 'Oxygen', 2, 2.80),
(3, 'Sodium Chloride Raw', 3, 1.20),
(4, 'Copper Oxide', 4, 12.50),
(5, 'Sulfuric Acid Raw', 1, 5.20),
(6, 'Sodium Carbonate', 2, 3.40);


-- 6. INSERT PRODUCTION BATCHES

INSERT INTO production_batches VALUES
(101, 1, '2026-01-10', 1200, 'Completed'),
(102, 1, '2026-02-12', 1500, 'Completed'),
(103, 1, '2026-03-15', 1100, 'Completed'),

(104, 2, '2026-01-14', 1800, 'Completed'),
(105, 2, '2026-02-16', 1600, 'Completed'),
(106, 2, '2026-03-18', 2000, 'Completed'),

(107, 3, '2026-01-17', 900, 'Completed'),
(108, 3, '2026-02-19', 1000, 'Completed'),
(109, 3, '2026-03-21', 850, 'Completed'),

(110, 4, '2026-01-20', 2500, 'Completed'),
(111, 4, '2026-02-22', 2300, 'Completed'),
(112, 4, '2026-03-24', 2700, 'Completed');


-- 7. INSERT BATCH MATERIAL CONSUMPTION

INSERT INTO batch_materials VALUES
(1, 101, 1, 110),
(2, 101, 2, 450),
(3, 102, 1, 140),
(4, 102, 2, 570),
(5, 103, 1, 105),
(6, 103, 2, 420),

(7, 104, 3, 300),
(8, 104, 6, 120),
(9, 105, 3, 280),
(10, 105, 6, 110),
(11, 106, 3, 350),
(12, 106, 6, 140),

(13, 107, 4, 180),
(14, 107, 5, 100),
(15, 108, 4, 210),
(16, 108, 5, 120),
(17, 109, 4, 170),
(18, 109, 5, 95),

(19, 110, 3, 400),
(20, 110, 6, 150),
(21, 111, 3, 370),
(22, 111, 6, 145),
(23, 112, 3, 430),
(24, 112, 6, 160);


-- 8. INSERT QUALITY TEST RESULTS

INSERT INTO quality_tests VALUES
(1, 101, 'Purity', 98.50, 98.00, 100.00, '%'),
(2, 101, 'Density', 1.84, 1.80, 1.85, 'g/cm3'),

(3, 102, 'Purity', 97.20, 98.00, 100.00, '%'),
(4, 102, 'Density', 1.79, 1.80, 1.85, 'g/cm3'),

(5, 103, 'Purity', 98.90, 98.00, 100.00, '%'),
(6, 103, 'Density', 1.82, 1.80, 1.85, 'g/cm3'),

(7, 104, 'Purity', 99.10, 98.00, 100.00, '%'),
(8, 104, 'pH', 13.20, 12.00, 14.00, 'pH'),

(9, 105, 'Purity', 96.80, 98.00, 100.00, '%'),
(10, 105, 'pH', 11.50, 12.00, 14.00, 'pH'),

(11, 106, 'Purity', 99.30, 98.00, 100.00, '%'),
(12, 106, 'pH', 13.50, 12.00, 14.00, 'pH'),

(13, 107, 'Purity', 99.00, 98.00, 100.00, '%'),
(14, 107, 'Moisture', 0.40, 0.00, 0.50, '%'),

(15, 108, 'Purity', 96.50, 98.00, 100.00, '%'),
(16, 108, 'Moisture', 0.70, 0.00, 0.50, '%'),

(17, 109, 'Purity', 98.70, 98.00, 100.00, '%'),
(18, 109, 'Moisture', 0.30, 0.00, 0.50, '%'),

(19, 110, 'Purity', 99.50, 98.00, 100.00, '%'),
(20, 110, 'Moisture', 0.20, 0.00, 0.50, '%'),

(21, 111, 'Purity', 97.50, 98.00, 100.00, '%'),
(22, 111, 'Moisture', 0.60, 0.00, 0.50, '%'),

(23, 112, 'Purity', 99.20, 98.00, 100.00, '%'),
(24, 112, 'Moisture', 0.25, 0.00, 0.50, '%');


-- =====================================================
-- END OF SAMPLE DATABASE
-- =====================================================

-- =====================================================
-- PROJECT: E-COMMERCE PRODUCT BEHAVIOR ANALYSIS
-- FILE: 01_DATA_EXPLORATION
-- TOOL: MySQL + DBeaver
-- =====================================================


-- STEP 01: TOTAL RECORDS
-- Purpose: Count the total number of records in the dataset.

SELECT COUNT(*) AS total_records
FROM mydata.item_properties_part1;


-- STEP 02: TABLE STRUCTURE
-- Purpose: Check column names, data types and table structure.

DESCRIBE mydata.item_properties_part1;


-- STEP 03: NULL VALUES ANALYSIS
-- Purpose: Identify NULL values in all four columns.

SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN timestamp IS NULL THEN 1 ELSE 0 END) AS null_timestamp,
    SUM(CASE WHEN itemid IS NULL THEN 1 ELSE 0 END) AS null_itemid,
    SUM(CASE WHEN property IS NULL THEN 1 ELSE 0 END) AS null_property,
    SUM(CASE WHEN value IS NULL THEN 1 ELSE 0 END) AS null_value
FROM mydata.item_properties_part1;


-- STEP 04: UNIQUE PRODUCTS COUNT
-- Purpose: Count the number of distinct products.

SELECT
    COUNT(DISTINCT itemid) AS unique_products
FROM mydata.item_properties_part1;


-- STEP 05: UNIQUE PROPERTIES COUNT
-- Purpose: Count the number of distinct product properties.

SELECT
    COUNT(DISTINCT property) AS unique_properties
FROM mydata.item_properties_part1;


-- STEP 06: PROPERTY-WISE RECORD COUNT
-- Purpose: Calculate the total records for each property.

SELECT
    property,
    COUNT(*) AS total_records
FROM mydata.item_properties_part1
GROUP BY property
ORDER BY total_records DESC;


-- STEP 07: DATA VALUE QUALITY ANALYSIS
-- Purpose: Identify blank values in property and value columns.

SELECT
    SUM(CASE WHEN TRIM(property) = '' THEN 1 ELSE 0 END) AS blank_property,
    SUM(CASE WHEN TRIM(value) = '' THEN 1 ELSE 0 END) AS blank_value
FROM mydata.item_properties_part1;


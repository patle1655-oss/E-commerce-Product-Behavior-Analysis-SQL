
-- E-commerce Product Behavior Analysis
-- Project: Data Exploration
-- Database: mydata

-- 1. Total Records
SELECT COUNT(*) AS total_records
FROM mydata.item_properties_part1;

-- 2. Unique Products
SELECT COUNT(DISTINCT itemid) AS unique_products
FROM mydata.item_properties_part1;

-- 3. Unique Properties
SELECT COUNT(DISTINCT property) AS unique_properties
FROM mydata.item_properties_part1;

-- 4. Table Structure
DESCRIBE mydata.item_properties_part1;

-- 5. NULL Value Check
SELECT
    SUM(CASE WHEN timestamp IS NULL THEN 1 ELSE 0 END) AS null_timestamp,
    SUM(CASE WHEN itemid IS NULL THEN 1 ELSE 0 END) AS null_itemid,
    SUM(CASE WHEN property IS NULL THEN 1 ELSE 0 END) AS null_property,
    SUM(CASE WHEN value IS NULL THEN 1 ELSE 0 END) AS null_value
FROM mydata.item_properties_part1;

-- 6. Blank Value Check
SELECT
    SUM(CASE WHEN TRIM(property) = '' THEN 1 ELSE 0 END) AS blank_property,
    SUM(CASE WHEN TRIM(value) = '' THEN 1 ELSE 0 END) AS blank_value
FROM mydata.item_properties_part1;

-- 7. Unique Timestamps
SELECT COUNT(DISTINCT timestamp) AS unique_timestamps
FROM mydata.item_properties_part1;

-- 8. First and Last Date
SELECT
    FROM_UNIXTIME(MIN(timestamp) / 1000) AS first_date,
    FROM_UNIXTIME(MAX(timestamp) / 1000) AS last_date
FROM mydata.item_properties_part1;

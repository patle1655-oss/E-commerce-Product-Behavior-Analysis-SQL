

-- =====================================================
-- PROJECT: E-COMMERCE PRODUCT BEHAVIOR ANALYSIS
-- FILE: 02_PRODUCT_ANALYSIS
-- TOOL: MySQL + DBeaver
-- =====================================================

-- STEP 01: TOTAL UNIQUE PRODUCTS
-- Purpose: Count the total number of unique products.
SELECT COUNT(DISTINCT itemid) AS unique_products
FROM mydata.item_properties_part1;


-- STEP 02: TOP 10 PRODUCTS BY NUMBER OF RECORDS
-- Purpose: Find the 10 products with the highest number of records.
SELECT
    itemid,
    COUNT(*) AS total_records
FROM mydata.item_properties_part1
GROUP BY itemid
ORDER BY total_records DESC
LIMIT 10;


-- STEP 03: TOP 10 MOST COMMON PROPERTIES
-- Purpose: Identify the 10 most frequently recorded properties.
SELECT
    property,
    COUNT(*) AS total_records
FROM mydata.item_properties_part1
GROUP BY property
ORDER BY total_records DESC
LIMIT 10;


-- STEP 04: PRODUCT AVAILABILITY
-- Purpose: Count records for each product availability status.
SELECT
    value AS availability_status,
    COUNT(*) AS total_records
FROM mydata.item_properties_part1
WHERE property = 'available'
GROUP BY value
ORDER BY total_records DESC;


-- STEP 05: TOP 10 CATEGORIES
-- Purpose: Find the 10 categories with the highest number of records.
SELECT
    value AS category_id,
    COUNT(*) AS total_records
FROM mydata.item_properties_part1
WHERE property = 'categoryid'
GROUP BY value
ORDER BY total_records DESC
LIMIT 10;


-- STEP 06: PRODUCTS WITH MOST DISTINCT PROPERTIES
-- Purpose: Find products that have the highest number of different properties.
SELECT
    itemid,
    COUNT(DISTINCT property) AS total_properties
FROM mydata.item_properties_part1
GROUP BY itemid
ORDER BY total_properties DESC
LIMIT 10;


-- STEP 07: PRODUCT COUNT BY NUMBER OF PROPERTIES
-- Purpose: Count how many products have each number of distinct properties.
SELECT
    total_properties,
    COUNT(*) AS total_products
FROM (
    SELECT
        itemid,
        COUNT(DISTINCT property) AS total_properties
    FROM mydata.item_properties_part1
    GROUP BY itemid
) AS product_summary
GROUP BY total_properties
ORDER BY total_properties;

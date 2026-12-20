-- 1. Check total records in core and public

SELECT
    (SELECT COUNT(*) FROM public.customers) AS source_records,
    (SELECT COUNT(*) FROM core.customers) AS core_records;

-- 2. Check total records, unique customer_id, and missing customer_id
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT customer_id) AS unique_customer_ids,
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS missing_customer_ids
FROM core.customers;

-- 3. Check for duplicate customer_id

SELECT
    customer_id,
    COUNT(*) AS record_count
FROM core.customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- 1. Check total policy count by product line

SELECT
    product_line,
    COUNT(*) AS policy_count
FROM core.policies
GROUP BY product_line
ORDER BY product_line;


-- 2. Check total and unique policy IDs

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT policy_id) AS unique_policy_ids,
    COUNT(*) FILTER (
        WHERE policy_id IS NULL
    ) AS missing_policy_ids
FROM core.policies;


-- 3. Check missing or unmatched customers

SELECT
    COUNT(*) AS invalid_customer_records
FROM core.policies p
LEFT JOIN core.customers c
    ON p.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


-- 4. Check product-line classifications

SELECT
    product_line,
    COUNT(*) AS record_count
FROM core.policies
WHERE product_line NOT IN ('motor', 'buildings', 'contents')
   OR product_line IS NULL
GROUP BY product_line;

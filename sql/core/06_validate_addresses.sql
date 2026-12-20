
-- 1. Compare source and destination row counts

SELECT
    (SELECT COUNT(*) FROM public.addresses) AS source_count,
    (SELECT COUNT(*) FROM core.addresses) AS core_count;

-- 2. Check primary key uniqueness

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT address_id) AS unique_address_ids,
    COUNT(*) FILTER (WHERE address_id IS NULL) AS missing_address_ids
FROM core.addresses;

-- 3. Check for duplicate address IDs

SELECT
    address_id,
    COUNT(*) AS record_count
FROM core.addresses
GROUP BY address_id
HAVING COUNT(*) > 1;

-- 1. check total records in core and public

SELECT
    (SELECT COUNT(*) FROM public.weather) AS source_count,
    (SELECT COUNT(*) FROM core.weather) AS core_count,
    (SELECT COUNT(DISTINCT (address_id, year))
        FROM core.weather) AS unique_key_count;


-- 2. check unmatched records

SELECT COUNT(*) AS unmatched_addresses
FROM core.weather w
LEFT JOIN core.addresses a
    ON w.address_id = a.address_id
WHERE a.address_id IS NULL;
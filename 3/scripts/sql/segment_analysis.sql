SELECT
    gp_segment_id,
    COUNT(*) AS row_count
FROM sales_pipeline
GROUP BY gp_segment_id
ORDER BY gp_segment_id;

COPY (
    SELECT
        gp_segment_id,
        COUNT(*) AS row_count,
        ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percent
    FROM sales_pipeline
    GROUP BY gp_segment_id
    ORDER BY gp_segment_id
) TO '/tmp/segment_distribution.csv' CSV HEADER;

WITH dist AS (
    SELECT COUNT(*) AS cnt
    FROM sales_pipeline
    GROUP BY gp_segment_id
)
SELECT
    MAX(cnt) * 1.0 / MIN(cnt) AS skew_ratio
FROM dist;
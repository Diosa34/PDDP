EXPLAIN ANALYZE SELECT
    sp.product,
    st.manager,
    SUM(sp.close_value) AS total_sales
FROM sales_pipeline sp
JOIN sales_teams st
    ON sp.sales_agent = st.sales_agent
GROUP BY sp.product, st.manager
ORDER BY total_sales DESC;

EXPLAIN ANALYZE SELECT
    a.sector,
    p.series,
    SUM(sp.close_value) AS total_sales,
    COUNT(DISTINCT sp.account) AS unique_accounts
FROM sales_pipeline sp
JOIN accounts a
    ON sp.account = a.account
JOIN products p
    ON sp.product = p.product
GROUP BY a.sector, p.series
ORDER BY total_sales DESC;

EXPLAIN ANALYZE SELECT
    st.regional_office,
    sp.deal_stage,
    DATE_TRUNC('month', sp.engage_date) AS month,
    COUNT(*) AS deals_count,
    SUM(sp.close_value) AS total_sales
FROM sales_pipeline sp
JOIN sales_teams st
    ON sp.sales_agent = st.sales_agent
GROUP BY st.regional_office, sp.deal_stage, DATE_TRUNC('month', sp.engage_date)
ORDER BY month, st.regional_office;
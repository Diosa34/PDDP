CREATE TABLE sales_pipeline_dist (
    LIKE sales_pipeline INCLUDING ALL
)
DISTRIBUTED BY (sales_agent);

INSERT INTO sales_pipeline_dist
SELECT * FROM sales_pipeline;



CREATE TABLE sales_teams_dist (
    LIKE sales_teams INCLUDING ALL
)
DISTRIBUTED BY (sales_agent);

INSERT INTO sales_teams_dist
SELECT * FROM sales_teams;
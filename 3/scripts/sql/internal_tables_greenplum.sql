CREATE TABLE products (
    product TEXT PRIMARY KEY,
    series TEXT,
    sales_price INT
)
DISTRIBUTED BY (product);

CREATE TABLE accounts (
    account TEXT PRIMARY KEY,
    sector TEXT,
    year_established INT,
    revenue NUMERIC,
    employees INT,
    office_location TEXT,
    subsidiary_of TEXT
)
DISTRIBUTED BY (account);

CREATE TABLE sales_teams (
    sales_agent TEXT PRIMARY KEY,
    manager TEXT,
    regional_office TEXT
)
DISTRIBUTED BY (sales_agent);

CREATE TABLE sales_pipeline (
    opportunity_id TEXT PRIMARY KEY,
    sales_agent TEXT,
    product TEXT,
    account TEXT,
    deal_stage TEXT,
    engage_date DATE,
    close_date DATE,
    close_value INT
)
DISTRIBUTED BY  (sales_agent, account);

INSERT INTO products SELECT * FROM ext_products;
INSERT INTO accounts SELECT * FROM ext_accounts;
INSERT INTO sales_teams SELECT * FROM ext_sales_teams;
INSERT INTO sales_pipeline SELECT * FROM ext_sales_pipeline;
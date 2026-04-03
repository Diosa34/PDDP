CREATE TABLE products (
    product NVARCHAR(100) PRIMARY KEY,
    series NVARCHAR(50),
    sales_price INT
);

BULK INSERT products
FROM '/data/products.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',  -- ROWTERMINATOR = '0x0a'
    TABLOCK
);

CREATE TABLE accounts (
    account NVARCHAR(255) PRIMARY KEY,
    sector NVARCHAR(100),
    year_established INT,
    revenue DECIMAL(18,2),
    employees INT,
    office_location NVARCHAR(100),
    subsidiary_of NVARCHAR(255) NULL,

    CONSTRAINT FK_accounts_parent
        FOREIGN KEY (subsidiary_of)
        REFERENCES accounts(account)
);

BULK INSERT accounts
FROM '/data/accounts.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    TABLOCK
);

CREATE TABLE sales_teams (
    sales_agent NVARCHAR(255) PRIMARY KEY,
    manager NVARCHAR(255),
    regional_office NVARCHAR(50)
);

BULK INSERT sales_teams
FROM '/data/sales_teams.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    TABLOCK
);

CREATE TABLE sales_pipeline (
    opportunity_id NVARCHAR(50) PRIMARY KEY,

    sales_agent NVARCHAR(255),
    product NVARCHAR(255),
    account NVARCHAR(255),

    deal_stage NVARCHAR(50),
    engage_date DATE,
    close_date DATE NULL,
    close_value INT NULL,

    CONSTRAINT FK_pipeline_agent
        FOREIGN KEY (sales_agent)
        REFERENCES sales_teams(sales_agent),

    CONSTRAINT FK_pipeline_product
        FOREIGN KEY (product)
        REFERENCES products(product),

    CONSTRAINT FK_pipeline_account
        FOREIGN KEY (account)
        REFERENCES accounts(account)
);

BULK INSERT sales_pipeline
FROM '/data/sales_pipeline.csv'
WITH (
    FIRSTROW = 2,
    LASTROW = 101,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    TABLOCK
);

SELECT TOP 3 * FROM accounts;
SELECT TOP 3 * FROM data_dictionary;
SELECT TOP 3 * FROM sales_teams;
SELECT COUNT(*) FROM sales_pipeline;
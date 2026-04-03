CREATE EXTERNAL TABLE ext_products (
    product TEXT,
    series TEXT,
    sales_price INT
)
LOCATION ('pxf://products?PROFILE=Jdbc&SERVER=mssql')
FORMAT 'CUSTOM' (FORMATTER='pxfwritable_import');

CREATE EXTERNAL TABLE ext_accounts (
    account TEXT,
    sector TEXT,
    year_established INT,
    revenue NUMERIC,
    employees INT,
    office_location TEXT,
    subsidiary_of TEXT
)
LOCATION ('pxf://accounts?PROFILE=Jdbc&SERVER=mssql')
FORMAT 'CUSTOM' (FORMATTER='pxfwritable_import');

CREATE EXTERNAL TABLE ext_sales_teams (
    sales_agent TEXT,
    manager TEXT,
    regional_office TEXT
)
LOCATION ('pxf://sales_teams?PROFILE=Jdbc&SERVER=mssql')
FORMAT 'CUSTOM' (FORMATTER='pxfwritable_import');

CREATE EXTERNAL TABLE ext_sales_pipeline (
    opportunity_id TEXT,
    sales_agent TEXT,
    product TEXT,
    account TEXT,
    deal_stage TEXT,
    engage_date DATE,
    close_date DATE,
    close_value INT
)
LOCATION ('pxf://sales_pipeline?PROFILE=Jdbc&SERVER=mssql')
FORMAT 'CUSTOM' (FORMATTER='pxfwritable_import');

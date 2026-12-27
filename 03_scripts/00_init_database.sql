/*
=============================================================
Create Database and Schemas
=============================================================
Script Purpose:
    Creates the DataWarehouseAnalytics database, gold schema, and tables,
    then loads the gold CSV files.

WARNING:
    Running this script drops and recreates the entire
    DataWarehouseAnalytics database. All data in that database will be deleted.

Run this psql script from the project root so the relative CSV paths resolve:
    psql -d postgres -f 03_scripts/00_init_database.sql
*/

\set ON_ERROR_STOP on
\connect postgres

DROP DATABASE IF EXISTS datawarehouseanalytics;
CREATE DATABASE datawarehouseanalytics;
\connect datawarehouseanalytics

CREATE SCHEMA gold;

CREATE TABLE gold.dim_customers(
    customer_key int,
    customer_id int,
    customer_number varchar(50),
    first_name varchar(50),
    last_name varchar(50),
    country varchar(50),
    marital_status varchar(50),
    gender varchar(50),
    birthdate date,
    create_date date
);

CREATE TABLE gold.dim_products(
    product_key int,
    product_id int,
    product_number varchar(50),
    product_name varchar(50),
    category_id varchar(50),
    category varchar(50),
    subcategory varchar(50),
    maintenance varchar(50),
    cost int,
    product_line varchar(50),
    start_date date
);

CREATE TABLE gold.fact_sales(
    order_number varchar(50),
    product_key int,
    customer_key int,
    order_date date,
    shipping_date date,
    due_date date,
    sales_amount int,
    quantity smallint,
    price int
);

\copy gold.dim_customers FROM '01_datasets/csv-files/gold.dim_customers.csv' WITH (FORMAT csv, HEADER true)
\copy gold.dim_products FROM '01_datasets/csv-files/gold.dim_products.csv' WITH (FORMAT csv, HEADER true)
\copy gold.fact_sales FROM '01_datasets/csv-files/gold.fact_sales.csv' WITH (FORMAT csv, HEADER true)

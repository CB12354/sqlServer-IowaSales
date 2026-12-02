/* Create and set up DB for  */
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'iowa_sales_data') 
    CREATE DATABASE iowa_sales_data;
GO

USE iowa_sales_data; --Default context is master
GO

-- Create schemas in iowa sales data DB
-- Raw data tables
IF NOT EXISTS (SELECT name FROM sys.schemas WHERE name = 'stage')
    EXECUTE ('CREATE SCHEMA stage;');
GO
-- Lookup tables
IF NOT EXISTS (SELECT name FROM sys.schemas WHERE name = 'ref')
    EXECUTE ('CREATE SCHEMA ref;');
GO
-- Cleaned data tables
IF NOT EXISTS (SELECT name FROM sys.schemas WHERE name = 'core')
    EXECUTE ('CREATE SCHEMA core;');
GO
-- Data mart tables
IF NOT EXISTS (SELECT name FROM sys.schemas WHERE name = 'mart')
    EXECUTE ('CREATE SCHEMA mart;');
GO
-- Workspace for data modification for testing purposes
IF NOT EXISTS (SELECT name FROM sys.schemas WHERE name = 'sandbox')
    EXECUTE ('CREATE SCHEMA sandbox;');
GO
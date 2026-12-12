/*
*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwt_s3_ba.sql
PURPOSE: Step 3 - Research notes and add LastModifiedDate and LastModifiedBy columns if missing.
SOURCE:  Microsoft Learn - ALTER TABLE, CREATE TRIGGER, and SUSER_NAME (Transact-SQL)
*****************************************************************************************************************
*/
USE EC_IT143_DA;
GO

IF COL_LENGTH('dbo.t_w3_schools_customers', 'LastModifiedDate') IS NULL
BEGIN
    ALTER TABLE dbo.t_w3_schools_customers
      ADD LastModifiedDate DATETIME2 NULL;
END;

IF COL_LENGTH('dbo.t_w3_schools_customers', 'LastModifiedBy') IS NULL
BEGIN
    ALTER TABLE dbo.t_w3_schools_customers
      ADD LastModifiedBy NVARCHAR(128) NULL;
END;
GO

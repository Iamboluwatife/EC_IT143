/*
*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_s4_ba.sql
PURPOSE: Step 4 - Record reference notes and test handling of NULL/empty/single-word names.
SOURCE:  Microsoft Learn - CHARINDEX (Transact-SQL) and LEFT (Transact-SQL)
*****************************************************************************************************************
*/
USE EC_IT143_DA;
GO

SELECT TOP 15
       ContactName
     , CASE
           WHEN ContactName IS NULL OR LTRIM(RTRIM(ContactName)) = '' THEN NULL
           WHEN CHARINDEX(' ', LTRIM(RTRIM(ContactName))) = 0 THEN LTRIM(RTRIM(ContactName))
           ELSE LEFT(LTRIM(RTRIM(ContactName)), CHARINDEX(' ', LTRIM(RTRIM(ContactName))) - 1)
       END AS TestedFirstName
  FROM dbo.t_w3_schools_customers;
GO

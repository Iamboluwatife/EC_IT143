/*
*****************************************************************************************************************
NAME:    EC_IT143_W6.3_performance_analysis_ba.sql
AUTHOR:  Boluwatife Ajayi (ba)
PURPOSE: IT 143 6.3 Performance Analysis - Two queries across two AdventureWorks tables
         (Person.Address and Sales.SalesOrderHeader), named index creation, and re-testing.
*****************************************************************************************************************
*/

USE AdventureWorks2022;
GO

-- ==============================================================================================================
-- QUERY 1 (Table 1: Person.Address) - Filter on character column City
-- Turn on Include Actual Execution Plan (Ctrl + M) before running to inspect plan & subtree cost.
-- ==============================================================================================================
SELECT pa.AddressID
     , pa.AddressLine1
     , pa.City
     , pa.StateProvinceID
     , pa.PostalCode
  FROM Person.Address AS pa
 WHERE pa.City = N'Bothell';
GO

-- Make index creation repeatable without "already exists" errors:
IF EXISTS (
    SELECT 1
      FROM sys.indexes
     WHERE name = N'IX_Person_Address_City_InclStatePostal'
       AND object_id = OBJECT_ID(N'Person.Address')
)
BEGIN
    DROP INDEX IX_Person_Address_City_InclStatePostal ON Person.Address;
END;
GO

CREATE NONCLUSTERED INDEX IX_Person_Address_City_InclStatePostal
    ON Person.Address (City)
    INCLUDE (AddressLine1, StateProvinceID, PostalCode);
GO

-- Re-run Query 1 with Actual Execution Plan enabled to compare plan & cost after indexing:
SELECT pa.AddressID
     , pa.AddressLine1
     , pa.City
     , pa.StateProvinceID
     , pa.PostalCode
  FROM Person.Address AS pa
 WHERE pa.City = N'Bothell';
GO


-- ==============================================================================================================
-- QUERY 2 (Table 2: Sales.SalesOrderHeader) - Filter on character column PurchaseOrderNumber
-- Replace @SamplePO with an actual non-null PurchaseOrderNumber from Sales.SalesOrderHeader if needed.
-- ==============================================================================================================
DECLARE @SamplePO NVARCHAR(25) = (
    SELECT TOP 1 PurchaseOrderNumber
      FROM Sales.SalesOrderHeader
     WHERE PurchaseOrderNumber IS NOT NULL
     ORDER BY SalesOrderID
);

SELECT soh.SalesOrderID
     , soh.OrderDate
     , soh.CustomerID
     , soh.PurchaseOrderNumber
     , soh.TotalDue
  FROM Sales.SalesOrderHeader AS soh
 WHERE soh.PurchaseOrderNumber = @SamplePO;
GO

IF EXISTS (
    SELECT 1
      FROM sys.indexes
     WHERE name = N'IX_Sales_SalesOrderHeader_PurchaseOrderNumber_InclCustomerTotal'
       AND object_id = OBJECT_ID(N'Sales.SalesOrderHeader')
)
BEGIN
    DROP INDEX IX_Sales_SalesOrderHeader_PurchaseOrderNumber_InclCustomerTotal ON Sales.SalesOrderHeader;
END;
GO

CREATE NONCLUSTERED INDEX IX_Sales_SalesOrderHeader_PurchaseOrderNumber_InclCustomerTotal
    ON Sales.SalesOrderHeader (PurchaseOrderNumber)
    INCLUDE (OrderDate, CustomerID, TotalDue);
GO

DECLARE @SamplePOAfter NVARCHAR(25) = (
    SELECT TOP 1 PurchaseOrderNumber
      FROM Sales.SalesOrderHeader
     WHERE PurchaseOrderNumber IS NOT NULL
     ORDER BY SalesOrderID
);

SELECT soh.SalesOrderID
     , soh.OrderDate
     , soh.CustomerID
     , soh.PurchaseOrderNumber
     , soh.TotalDue
  FROM Sales.SalesOrderHeader AS soh
 WHERE soh.PurchaseOrderNumber = @SamplePOAfter;
GO

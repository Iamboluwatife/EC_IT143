USE EC_IT143_DA;
GO

DECLARE @TargetId INT = (SELECT TOP 1 CustomerID FROM dbo.t_w3_schools_customers ORDER BY CustomerID);
DECLARE @OriginalCity NVARCHAR(100) = (SELECT City FROM dbo.t_w3_schools_customers WHERE CustomerID = @TargetId);

-- Perform a real update, verify trigger output, then restore original City value
UPDATE dbo.t_w3_schools_customers
   SET City = N'Audit Test City'
 WHERE CustomerID = @TargetId;

SELECT CustomerID
     , ContactName
     , City
     , LastModifiedDate
     , LastModifiedBy
  FROM dbo.t_w3_schools_customers
 WHERE CustomerID = @TargetId;

UPDATE dbo.t_w3_schools_customers
   SET City = @OriginalCity
 WHERE CustomerID = @TargetId;
GO

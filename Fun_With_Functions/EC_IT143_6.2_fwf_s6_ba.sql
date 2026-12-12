USE EC_IT143_DA;
GO

SELECT ContactName
     , CASE
           WHEN ContactName IS NULL OR LTRIM(RTRIM(ContactName)) = '' THEN NULL
           WHEN CHARINDEX(' ', LTRIM(RTRIM(ContactName))) = 0 THEN LTRIM(RTRIM(ContactName))
           ELSE LEFT(LTRIM(RTRIM(ContactName)), CHARINDEX(' ', LTRIM(RTRIM(ContactName))) - 1)
       END AS AdHocFirstName
     , dbo.udf_GetFirstName(ContactName) AS UdfFirstName
  FROM dbo.t_w3_schools_customers;
GO

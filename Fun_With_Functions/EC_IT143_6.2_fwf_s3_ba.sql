USE EC_IT143_DA;
GO

SELECT ContactName
     , CASE
           WHEN CHARINDEX(' ', LTRIM(RTRIM(ContactName))) > 0
               THEN LEFT(LTRIM(RTRIM(ContactName)), CHARINDEX(' ', LTRIM(RTRIM(ContactName))) - 1)
           ELSE LTRIM(RTRIM(ContactName))
       END AS AdHocFirstName
  FROM dbo.t_w3_schools_customers;
GO

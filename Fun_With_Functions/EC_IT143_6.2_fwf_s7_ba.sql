USE EC_IT143_DA;
GO

-- Expected result: 0 rows returned if dbo.udf_GetFirstName matches the ad hoc expression for all rows.
WITH FirstNameComparison AS
(
    SELECT ContactName
         , CASE
               WHEN ContactName IS NULL OR LTRIM(RTRIM(ContactName)) = '' THEN NULL
               WHEN CHARINDEX(' ', LTRIM(RTRIM(ContactName))) = 0 THEN LTRIM(RTRIM(ContactName))
               ELSE LEFT(LTRIM(RTRIM(ContactName)), CHARINDEX(' ', LTRIM(RTRIM(ContactName))) - 1)
           END AS ExpectedFirstName
         , dbo.udf_GetFirstName(ContactName) AS ActualFirstName
      FROM dbo.t_w3_schools_customers
)
SELECT *
  FROM FirstNameComparison
 WHERE ISNULL(ExpectedFirstName, '') <> ISNULL(ActualFirstName, '');
GO

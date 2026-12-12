USE EC_IT143_DA;
GO

-- Next Question: How do I set "last modified by" to the server user?
-- Answer: SUSER_NAME() returns the SQL Server / Windows login executing the statement.
SELECT SUSER_NAME() AS ServerUser
     , SYSUTCDATETIME() AS UtcTimeNow;
GO

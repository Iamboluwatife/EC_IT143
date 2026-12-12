USE EC_IT143_DA;
GO

-- Next Question: How do I extract the last name from ContactName?
CREATE OR ALTER FUNCTION dbo.udf_GetLastName
(
    @FullName VARCHAR(255)
)
RETURNS VARCHAR(100)
AS
BEGIN
    /*
    *************************************************************************************************************
    OBJECT:  dbo.udf_GetLastName
    AUTHOR:  Boluwatife Ajayi (ba)
    PURPOSE: Scalar function that extracts and returns the last name/token from a full contact name.
    *************************************************************************************************************
    */
    DECLARE @CleanName VARCHAR(255) = LTRIM(RTRIM(@FullName));
    DECLARE @RevSpacePos INT;
    DECLARE @LastName VARCHAR(100);

    IF @CleanName IS NULL OR @CleanName = ''
        RETURN NULL;

    SET @RevSpacePos = CHARINDEX(' ', REVERSE(@CleanName));

    IF @RevSpacePos > 0
        SET @LastName = RIGHT(@CleanName, @RevSpacePos - 1);
    ELSE
        SET @LastName = @CleanName;

    RETURN @LastName;
END;
GO

SELECT TOP 15
       ContactName
     , dbo.udf_GetFirstName(ContactName) AS FirstName
     , dbo.udf_GetLastName(ContactName) AS LastName
  FROM dbo.t_w3_schools_customers;
GO

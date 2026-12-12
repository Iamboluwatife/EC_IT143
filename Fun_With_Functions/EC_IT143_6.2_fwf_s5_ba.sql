USE EC_IT143_DA;
GO

CREATE OR ALTER FUNCTION dbo.udf_GetFirstName
(
    @FullName VARCHAR(255)
)
RETURNS VARCHAR(100)
AS
BEGIN
    /*
    *************************************************************************************************************
    OBJECT:  dbo.udf_GetFirstName
    AUTHOR:  Boluwatife Ajayi (ba)
    PURPOSE: Scalar function that extracts and returns the first name from a full contact name.
    *************************************************************************************************************
    */
    DECLARE @CleanName VARCHAR(255) = LTRIM(RTRIM(@FullName));
    DECLARE @SpacePos INT;
    DECLARE @FirstName VARCHAR(100);

    IF @CleanName IS NULL OR @CleanName = ''
        RETURN NULL;

    SET @SpacePos = CHARINDEX(' ', @CleanName);

    IF @SpacePos > 0
        SET @FirstName = LEFT(@CleanName, @SpacePos - 1);
    ELSE
        SET @FirstName = @CleanName;

    RETURN @FirstName;
END;
GO

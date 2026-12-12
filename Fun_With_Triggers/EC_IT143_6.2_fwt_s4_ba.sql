USE EC_IT143_DA;
GO

CREATE OR ALTER TRIGGER dbo.trg_t_w3_schools_customers_AfterUpdate
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    /*
    *************************************************************************************************************
    OBJECT:  dbo.trg_t_w3_schools_customers_AfterUpdate
    AUTHOR:  Boluwatife Ajayi (ba)
    PURPOSE: Automatically records LastModifiedDate and LastModifiedBy when rows are updated.
    *************************************************************************************************************
    */
    UPDATE tgt
       SET tgt.LastModifiedDate = SYSUTCDATETIME()
         , tgt.LastModifiedBy = SUSER_NAME()
      FROM dbo.t_w3_schools_customers AS tgt
     INNER JOIN inserted AS ins
        ON tgt.CustomerID = ins.CustomerID;
END;
GO

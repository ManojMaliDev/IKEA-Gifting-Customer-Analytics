USE EcommerceCustomerAnalytics;
-- Remove duplicates and produce the final cleaned table
WITH Deduplicated AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country
            ORDER BY(SELECT NULL)
        ) AS RowNum
    FROM dbo.RetailCombined
)
SELECT
    Invoice,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    Price,
    Customer_ID,
    Country,
    SourceSheet
INTO dbo.RetailCleaned
FROM Deduplicated
WHERE RowNum = 1;

-- data export
SELECT * FROM dbo.RetailCleaned;
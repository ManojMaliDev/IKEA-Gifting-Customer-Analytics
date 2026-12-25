
USE EcommerceCustomerAnalytics;
-- check 1: Missing Customer ID
SELECT COUNT(*) AS Missing_CustomerID FROM dbo.RetailCombined WHERE Customer_ID IS NULL;

-- Check 2 negative or 0 quantity
SELECT COUNT(*) AS Negative_Qty FROM dbo.RetailCombined WHERE Quantity <=0;

--  CHECK 3 Missing Description
SELECT COUNT(*) AS Missing_Description FROM dbo.RetailCombined WHERE Description IS NULL;

--CHECK 4  EXACT DUPLICATE ROW
SELECT Invoice,Stockcode,Description, Quantity, InvoiceDate, Price, Customer_id, Country, 
COUNT(*) AS ExactDupeCount
FROM dbo.RetailCombined
GROUP BY Invoice,Stockcode, Description, Quantity, InvoiceDate, Price, Customer_Id, Country
HAVING COUNT(*)>1;

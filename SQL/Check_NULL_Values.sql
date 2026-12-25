
USE EcommerceCustomerAnalytics;

-- Check total rows and null values after union all
SELECT COUNT(*) AS Total_rows FROM dbo.RetailCombined;
SELECT COUNT(*) AS Failed_Dates FROM dbo.RetailCombined WHERE InvoiceDate IS NULL;
SELECT COUNT(*) AS Failed_Price FROM dbo.RetailCombined WHERE Price IS NULL;
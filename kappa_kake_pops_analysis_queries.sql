-- 1. Total revenue
SELECT ROUND(SUM(Total_Amount), 2) AS Total_Revenue
FROM Sales;

-- 2. Total expenses
SELECT ROUND(SUM(Price), 2) AS Total_Expenses
FROM Expenses;

-- 3. Payment method preferences
SELECT Payment_Method,
       COUNT(*) AS Number_of_Sales,
       ROUND(SUM(Total_Amount), 2) AS Total_Amount,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM Sales), 1) AS Percent_of_Sales
FROM Sales
GROUP BY Payment_Method
ORDER BY Number_of_Sales DESC;

-- 4. Inventory Analysis
SELECT
  (SELECT SUM(Quantity_Prepared) FROM Products) AS Pops_Made,
  (SELECT SUM(Quantity_Purchased) FROM Sales) AS Pops_Sold,
  (SELECT SUM(Quantity_Prepared) FROM Products) -
  (SELECT SUM(Quantity_Purchased) FROM Sales) AS Pops_Left_Unaccounted_For;

 -- 5. Average amonunt of products bought
SELECT 
 ROUND((SELECT AVG (Quantity_Purchased)FROM Sales),2) AS Average_Quantity_Purchased;

 -- 6. Median products bought
SELECT Quantity_Purchased
FROM Sales
ORDER BY Quantity_Purchased
LIMIT 1 OFFSET 53;
 
-- 6. Net amount raised
SELECT
  ROUND((SELECT SUM(Total_Amount) FROM Sales), 2) AS Total_Revenue,
  ROUND((SELECT SUM(Price) FROM Expenses), 2) AS Total_Expenses,
  ROUND((SELECT SUM(Total_Amount) FROM Sales) -
        (SELECT SUM(Price) FROM Expenses), 2) AS Net_Amount_Raised;

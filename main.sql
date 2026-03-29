
CREATE DATABASE IF NOT EXISTS retail_inventory;


USE retail_inventory;


  Product_ID INT,
  Product_Name VARCHAR(100),
  Category VARCHAR(50),
  Stock_Quantity INT,
  Units_Sold_Last_Month INT,
  Price DECIMAL(10,2),
  Cost DECIMAL(10,2),
  Reorder_Level INT
);


SET GLOBAL local_infile = 1;


LOAD DATA LOCAL INFILE 'D:/resume_projects/Power-BI/Inventory-Optimization/Inventory_Dataset.csv'
INTO TABLE Inventory_Dataset
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


SELECT COUNT(*) AS Total_Rows FROM Inventory_Dataset;

SELECT * FROM Inventory_Dataset LIMIT 10;


SELECT
  SUM(CASE WHEN Product_ID IS NULL THEN 1 ELSE 0 END) AS Null_Product_ID,
  SUM(CASE WHEN Product_Name IS NULL THEN 1 ELSE 0 END) AS Null_Product_Name,
  SUM(CASE WHEN Category IS NULL THEN 1 ELSE 0 END) AS Null_Category,
  SUM(CASE WHEN Stock_Quantity IS NULL THEN 1 ELSE 0 END) AS Null_Stock_Quantity,
  SUM(CASE WHEN Units_Sold_Last_Month IS NULL THEN 1 ELSE 0 END) AS Null_Units_Sold,
  SUM(CASE WHEN Price IS NULL THEN 1 ELSE 0 END) AS Null_Price,
  SUM(CASE WHEN Cost IS NULL THEN 1 ELSE 0 END) AS Null_Cost,
  SUM(CASE WHEN Reorder_Level IS NULL THEN 1 ELSE 0 END) AS Null_Reorder_Level
FROM Inventory_Dataset;


SELECT Product_ID, COUNT(*) AS Occurrences
FROM Inventory_Dataset
GROUP BY Product_ID
HAVING COUNT(*) > 1;


SELECT *
FROM Inventory_Dataset
WHERE Stock_Quantity < 0
   OR Units_Sold_Last_Month < 0
   OR Price < 0
   OR Cost < 0
   OR Reorder_Level < 0;


SELECT *
FROM Inventory_Dataset
WHERE Stock_Quantity <= 0 AND Units_Sold_Last_Month > 0;


SELECT *
FROM Inventory_Dataset
WHERE Stock_Quantity > 100 AND Units_Sold_Last_Month < 20;


SELECT *
FROM Inventory_Dataset
ORDER BY Units_Sold_Last_Month DESC
LIMIT 10;


SELECT *
FROM Inventory_Dataset
WHERE Stock_Quantity < Reorder_Level;


SELECT
  Product_ID,
  Product_Name,
  Price,
  Cost,
  (Price - Cost) AS Profit_Per_Unit,
  ROUND(((Price - Cost) / NULLIF(Cost, 0)) * 100, 2) AS Profit_Margin_Percent
FROM Inventory_Dataset
ORDER BY Profit_Margin_Percent DESC;
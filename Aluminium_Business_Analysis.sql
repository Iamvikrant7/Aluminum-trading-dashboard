
select * from Aluminium_Purchase
select * from Aluminium_Sales

--Total Purchase Quantity

SELECT SUM(Net_Weight_KG) AS Total_Purchase_Qty
FROM Aluminium_Purchase

--Total Sales Quantity

SELECT SUM(Net_Weight_KG) AS Total_Sales_Qty
FROM Aluminium_Sales

--Total Revenue

SELECT SUM(Total_Sales_Value) AS Total_Revenue
FROM Aluminium_Sales

--Top 5 Customers

SELECT TOP 5 Customer_Name,
SUM(Total_Sales_Value) AS Revenue
FROM Aluminium_Sales
GROUP BY Customer_Name
ORDER BY Revenue DESC

--Top Suppliers

SELECT Supplier_Name,
SUM(Net_Weight_KG) AS Total_Quantity
FROM Aluminium_Purchase
GROUP BY Supplier_Name
ORDER BY Total_Quantity DESC

--Monthly Sales Trend

SELECT MONTH(Date) AS Month_Number,
SUM(Total_Sales_Value) AS Monthly_Revenue
FROM Aluminium_Sales
GROUP BY MONTH(Date)
ORDER BY Month_Number

--Highest Revenue Customer

SELECT TOP 1 Customer_Name,
SUM(Total_Sales_Value) AS Revenue
FROM Aluminium_Sales
GROUP BY Customer_Name
ORDER BY Revenue DESC

--Average Selling Rate

SELECT AVG(Selling_Rate_Per_KG) AS Avg_Selling_Rate
FROM Aluminium_Sales


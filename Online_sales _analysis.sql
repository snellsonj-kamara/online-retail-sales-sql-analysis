create database online_sales;
use online_sales;
select * from salesdata;
select count(*)
from salesdata;
SELECT Customer_Name, City, Total_Amount
FROM salesdata;
SELECT * FROM salesdata LIMIT 10;
SELECT * FROM salesdata WHERE Total_Amount > 10000;
SELECT * FROM salesdata WHERE City = 'Delhi';
SELECT * FROM salesdata ORDER BY Total_Amount DESC LIMIT 5;
SELECT * FROM salesdata ORDER BY Total_Amount ASC LIMIT 5;
SELECT * FROM salesdata
ORDER BY STR_TO_DATE(Order_Date, '%Y-%m-%d') DESC;
SELECT Customer_Name, SUM(Total_Amount) AS Total_Spent
FROM salesdata
GROUP BY Customer_Name
ORDER BY Total_Spent DESC
LIMIT 10;
SELECT * FROM salesdata ORDER BY Quantity DESC;
SELECT COUNT(*) AS Total_Orders FROM salesdata;
SELECT SUM(Total_Amount) AS Total_Revenue FROM salesdata;
SELECT AVG(Total_Amount) AS Avg_Order_Value FROM salesdata;
SELECT MAX(Total_Amount) AS Highest_Order_Value FROM salesdata;
SELECT MIN(Total_Amount) AS Lowest_Order_Value FROM salesdata;
SELECT Payment_Mode, COUNT(*) AS Total_Orders FROM salesdata GROUP BY Payment_Mode;
SELECT Category, SUM(Total_Amount) AS Revenue FROM salesdata GROUP BY Category ORDER BY Revenue DESC;
SELECT City, COUNT(*) AS Total_Orders FROM salesdata GROUP BY City ORDER BY Total_Orders DESC;
SELECT Category, ROUND(AVG(Rating), 2) AS Avg_Rating FROM salesdata GROUP BY Category;
SELECT Product_Name, SUM(Quantity) AS Total_Quantity FROM salesdata GROUP BY Product_Name ORDER BY Total_Quantity DESC;
SELECT City, COUNT(*) AS Total_Orders FROM salesdata GROUP BY City HAVING COUNT(*) > 100;
SELECT Category, SUM(Total_Amount) AS Revenue FROM salesdata GROUP BY Category HAVING SUM(Total_Amount) > 500000;
SELECT * FROM salesdata WHERE Delivery_Status = 'Cancelled';
SELECT * FROM salesdata WHERE Delivery_Status = 'Delivered' AND Rating = 5;
SELECT * FROM salesdata WHERE Payment_Mode = 'Card' AND Total_Amount > 8000;
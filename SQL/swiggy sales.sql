DROP TABLE IF EXISTS Sales;
CREATE TABLE SwiggySales (
Order_ID INT,
Customer VARCHAR(50),
Restaurant VARCHAR(50),
City VARCHAR(50),
Food_Category VARCHAR(50),
Order_Value INT
);
INSERT INTO SwiggySales VALUES
(1,'Rahul','Biryani House','Hyderabad','Biryani',450),
(2,'Sita','Pizza Hub','Bangalore','Pizza',600),
(3,'Ravi','Burger Point','Chennai','Burger',300),
(4,'Priya','Pizza Hub','Bangalore','Pizza',700),
(5,'Meena','Biryani House','Hyderabad','Biryani',550),
(6,'Anu','Burger Point','Chennai','Burger',250),
(7,'Ramesh','Pizza Hub','Bangalore','Pizza',650),
(8,'Arun','Biryani House','Hyderabad','Biryani',500),
(9,'Kiran','Burger Point','Chennai','Burger',350),
(10,'Pooja','Pizza Hub','Bangalore','Pizza',750);
SELECT Restaurant,
SUM(Order_Value) AS Revenue
FROM SwiggySales
GROUP BY Restaurant
ORDER BY Revenue DESC;
SELECT City,
SUM(Order_Value) AS Revenue
FROM SwiggySales
GROUP BY City
ORDER BY Revenue DESC;
SELECT Food_Category,
SUM(Order_Value) AS Revenue
FROM SwiggySales
GROUP BY Food_Category
ORDER BY Revenue DESC;

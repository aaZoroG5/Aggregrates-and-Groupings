
# 1) How many suppliers are there?
SELECT 
	COUNT(SupplierID)
FROM 
	northwind.suppliers;

# 2)  What is the sum of all the employee's salaries?
SELECT 
	SUM(Salary) AS Total_Employee_Salaries 
FROM 
	northwind.employees;

# 3) What is the price of the cheapest item that Northwind sells? 
SELECT 
    MIN(UnitPrice) AS Cheapest_Item_Price
FROM 
	northwind.products;

# 4)  What is the average price of items that Northwind sells? 
SELECT 
    AVG(UnitPrice) AS Average_Price_of_Items
FROM 
	northwind.products;

# 5) What is the price of the most expensive item that Northwind sells?
SELECT 
    MAX(UnitPrice) AS Most_Expensive_Item_Price
FROM 
	northwind.products;

# 6)  What is the supplier ID of each supplier and the number of items they supply?
SELECT 
	SUpplierID,
    ProductName,
    UnitsInStock
FROM 
	northwind.products;
# 7) What is the category ID of each category and the average price of each item in the category?
SELECT
	CategoryID,
	AVG(UnitPrice)
FROM 
	northwind.products
GROUP BY
	CategoryID;
# 8) For suppliers that provide at least 5 items to Northwind, what is the supplier ID of each supplier and the number of items they supply?
SELECT
	SupplierID,
    ProductName,
	UnitsInStock
FROM 
	northwind.products
WHERE
	UnitsInStock >= 5;
# 9) List the product id, product name, and inventory value (calculated by
# multiplying unit price by the number of units on hand). Sort the results in
# descending order by value.
SELECT
	ProductID,
    ProductName,
    (UnitPrice * UnitsInStock) AS Inventory_Value
FROM
	products
ORDER BY
	Inventory_Value DESC,
    ProductName;

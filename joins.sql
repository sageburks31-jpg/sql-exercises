USE northwind;

-- 1. List the product id, product name, unit price and category name of all products.-
-- -Order by category name and within that, by product name.

SELECT ProductID, ProductName, UnitPrice, CategoryName
FROM Products
JOIN Categories
    ON products.CategoryID = categories.CategoryID
ORDER BY CategoryName, UnitPrice, ProductName;


-- 2. List the product id, product name, unit price and supplier name of all products-
-- -that cost more than $75. Order by product name.

SELECT ProductID, ProductName, UnitPrice, CompanyName
FROM Products
Join Suppliers
    ON products.SupplierID = Suppliers.SupplierID
WHERE (UnitPrice >= 75)
ORDER BY ProductName;


-- 3. List the product id, product name, unit price, category name, and supplier name-
-- -of every product. Order by product name.

SELECT ProductID, ProductName, UnitPrice, CategoryName, CompanyName
FROM Products
JOIN Categories
    ON products.CategoryID = categories.CategoryID
JOIN Suppliers
    ON products.SupplierID = Suppliers.SupplierID
ORDER BY ProductName;


-- 4.(optional) What is the product name(s) and categories of the most expensive products?
-- -HINT: Find the max price in a subquery and then use that in your more complex
-- -query that joins products with categories.

-- skip


-- -5. List the order id, ship name, ship address, and shipping company name of every
-- -order that shipped to Germany.

SELECT OrderID, ShipName, ShipAddress, CompanyName
FROM Orders
JOIN Customers
    ON Customers.CustomerID = Orders.CustomerID
ORDER BY ShipCountry = "Germany";


-- 6. List the order id, order date, ship name, ship address of all orders that ordered
-- -"Sasquatch Ale"

SELECT Orders.OrderID, Orders.OrderDate, Orders.ShipName, Orders.ShipAddress
FROM Orders
JOIN `Order Details`
ON Orders.OrderID = `Order Details`.OrderID
JOIN Products
ON `Order Details`.ProductID = Products.ProductID
WHERE Products.ProductName = "Sasquatch Ale";


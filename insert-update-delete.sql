USE northwind;

SELECT * FROM Suppliers WHERE SupplierID = 16511210;
DELETE FROM Suppliers
WHERE SupplierID = 16511210;

-- 1. Add a new supplier.

INSERT INTO Suppliers (SupplierID, CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone, Fax, HomePage)
VALUES (16511210, "bobs band", "bob", "bob the third", "123 fork st", "austion", "texas", 78701, "usa", "310-555-0142", "131", "dhmo.org");
SELECT * FROM Suppliers WHERE SupplierID = 16511210;


-- 2. Add a new product provided by that supplier

SELECT * FROM Products WHERE SupplierID = 16511210;
DELETE FROM Products
WHERE SupplierID = 16511210;

INSERT INTO Products (ProductID, ProductName, SupplierID, CategoryID, QuantityPerUnit,UnitPrice,UnitsInStock,UnitsOnOrder,ReorderLevel,Discontinued)
VALUES (16511210, "blue can candy", 16511210, 27622321, 3, 3.99,TRUE ,FALSE ,0, FALSE);
SELECT * FROM Products WHERE SupplierID = 16511210;

-- 3. List all products and their suppliers.

SELECT ProductID, ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice, UnitsInStock, UnitsOnOrder, ReorderLevel, Discontinued
FROM Products;


-- 4. Raise the price of your new product by 15%.

UPDATE products
SET UnitPrice = UnitPrice + (UnitPrice * 0.15)
WHERE ProductID = 16511210;


-- 5. List the products and prices of all products from that supplier.

SELECT ProductID, ProductName, UnitPrice
FROM products
WHERE SupplierID = 16511210;


-- 6. Delete the new product.

DELETE FROM Products
WHERE SupplierID = 16511210;
SELECT * FROM Products WHERE SupplierID = 16511210;


-- 7. Delete the new supplier.

DELETE FROM Suppliers
WHERE SupplierID = 16511210;
SELECT * FROM Suppliers WHERE SupplierID = 16511210;


-- 8. List all products.

SELECT *
FROM products;


-- 9. List all suppliers.

SELECT *
FROM suppliers;


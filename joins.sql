USE northwind;
/*1. List the product id, product name, unit price and category name of all products.
Order by category name and within that, by product name.*/
select ProductID,ProductName,UnitPrice,categories.CategoryName
FROM products
inner JOIN categories
ON products.CategoryID = categories.CategoryID
ORDER BY categories.CategoryName ASC,ProductName ASC;


/*2. List the product id, product name, unit price and supplier name of all products
that cost more than $75.  Order by product name. */
select ProductID, ProductName, UnitPrice,suppliers.CompanyName
FROM products
Inner JOIN suppliers
ON Products.SupplierID = suppliers.SupplierID
where UnitPrice > 75
ORDer BY ProductName ASC;



/*3. List the product id, product name, unit price, category name, and supplier name
of every product.  Order by product name. */
select ProductID,ProductName,UnitPrice,categories.CategoryName,suppliers.CompanyName
From products
inner JOIN suppliers
ON Products.SupplierID = suppliers.SupplierID
inner JOIN categories
ON products.CategoryID = categories.CategoryID
Order by ProductName ASC;


/*4. What is the product name(s) and categories of the most expensive products?
HINT:  Find the max price in a subquery and then use that in your more complex
query that joins products with categories.*/

select ProductName,categories.CategoryName,UnitPrice
From products
inner JOIN categories
ON products.CategoryID = categories.CategoryID
where UnitPrice = (select MAX(UnitPrice) FROM products);



/*5. List the order id, ship name, ship address, and shipping company name of every
order that shipped to Germany.*/
select OrderID,shipName,ShipAddress,shippers.CompanyName,orders.ShipCountry
from orders
inner JOIN shippers
ON orders.ShipVia = shippers.ShipperID
where orders.ShipCountry = 'Germany';


/*6. List the order id, order date, ship name,, ship address of all orders that ordered
"Sasquatch Ale*/
SELECT orders.OrderID, orders.OrderDate, orders.ShipName, orders.ShipAddress
FROM orders
         JOIN `order details` AS od ON orders.OrderID = od.OrderID
         JOIN products AS p ON od.ProductID = p.ProductID
WHERE p.ProductName = 'Sasquatch Ale';




#ShipVia
select *
from products
where ;
select *
from shippers;

select *
from categories;

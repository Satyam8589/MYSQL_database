USE FurnitureDB;

-- ALL TABLES
SELECT * FROM Product;
SELECT * FROM Customer;
SELECT * FROM Orders;
SELECT * FROM Requests;

-- ==============================
-- 1. Product Table
-- ==============================
CREATE TABLE Product (
    productno INT PRIMARY KEY,
    productdesc VARCHAR(50),
    productfinish VARCHAR(50),
    unitprice DECIMAL(10,2),
    qtyonhand INT
);

INSERT INTO Product (productno, productdesc, productfinish, unitprice, qtyonhand) VALUES
(1, 'End table', 'Cherry', 175.00, 8),
(2, 'Coffee table', 'Birch', 200.00, 4),
(3, 'Computer desk', 'Oak', 375.00, 5),
(4, 'Entertainment Center', 'Maple', 650.00, 3),
(5, 'Writer''s desk', 'Oak', 325.00, 0),
(6, '8-Drawer dresser', 'Birch', 750.00, 5),
(7, '48" Bookcase', 'Walnut', 150.00, 5),
(8, '48" Bookcase', 'Oak', 175.00, 2),
(9, '96" Bookcase', 'Walnut', 225.00, 4),
(10, '96" Bookcase', 'Oak', 200.00, 4),
(11, '4-Drawer dresser', 'Oak', 500.00, 3),
(12, '8-Drawer dresser', 'Oak', 800.00, 2),
(13, 'Nightstand', 'Cherry', 150.00, 5),
(14, "Writer's desk", 'Birch', 300.00, 2);

-- ==============================
-- 2. Customer Table
-- ==============================
CREATE TABLE Customer (
    customerid INT PRIMARY KEY,
    customername VARCHAR(50),
    caddress VARCHAR(100),
    ccity VARCHAR(50),
    cstate VARCHAR(5),
    czip INT
);

INSERT INTO Customer (customerid, customername, caddress, ccity, cstate, czip) VALUES
(1, 'Contemporary Casuals', '1355 S. Avenue', 'Kolkata', 'WB', 700019),
(2, 'Value furniture', '151 Lake Terrace', 'Cuttack', 'OR', 560002),
(3, 'Home Furnishings', '1900 Ashram Road', 'Ahmedabad', 'GU', 380015),
(4, 'Eastern Furniture', '1925 Belview Road', 'Bangalore', 'KA', 600207),
(5, 'Impressions', '5585 M. G. Road', 'Chennai', 'CH', 300016),
(6, 'Furniture Gallery', '325 Marine Dr.', 'Mumbai', 'MU', 400004);

-- ==============================
-- 3. Orders Table
-- ==============================
CREATE TABLE Orders (
    orderno INT PRIMARY KEY,
    orderdate DATE,
    customerid INT,
    FOREIGN KEY (customerid) REFERENCES Customer(customerid)
);

INSERT INTO Orders (orderno, orderdate, customerid) VALUES
(1, '2021-10-29', 2),
(2, '2021-11-01', 3),
(3, '2021-10-15', 1),
(4, '2021-10-04', 6),
(5, '2021-11-02', 4);

-- ==============================
-- 4. Requests Table
-- ==============================
CREATE TABLE Requests (
    orderno INT,
    productno INT,
    quantity INT,
    FOREIGN KEY (orderno) REFERENCES Orders(orderno),
    FOREIGN KEY (productno) REFERENCES Product(productno)
);

INSERT INTO Requests (orderno, productno, quantity) VALUES
(1, 4, 1),
(1, 5, 10),
(1, 10, 2),
(2, 3, 1),
(2, 8, 2),
(3, 1, 5),
(3, 5, 10),
(3, 6, 2),
(4, 3, 1),
(4, 8, 2),
(5, 6, 3),
(5, 10, 1);


-- 1.List all products
SELECT * FROM Product;

-- 2. List all product names and prices (unitprice)
SELECT productdesc, unitprice
FROM Product;

-- 3. List all product names whose product prices > Rs.200
SELECT productdesc
FROM Product 
WHERE unitprice > 200;

-- 4. List all product names whose product prices > Rs.200 and qty_on_hand > 5
SELECT productdesc
FROM Product
WHERE unitprice > 200 AND qtyonhand > 5;

-- 5. List all product names whose product prices > Rs.200 and qty_on_hand between 1 and 5
SELECT productdesc
FROM Product
WHERE unitprice > 200 AND (qtyonhand > 1 OR qtyonhand < 5);

-- 6. List all products with finish = "Oak"
SELECT *
FROM Product 
WHERE productfinish = 'Oak';

-- 7. List all products with finish = "Oak" or "Walnut"
SELECT *
FROM Product
WHERE productfinish IN ('Oak', 'Walnut');

-- 8. List all products with finish = "Oak" or unitprice >= 300
SELECT *
FROM Product
WHERE productfinish = 'Oak' OR unitprice >= 300;

-- 9. List all product names and prices arranged by prices
SELECT productdesc, unitprice
FROM Product
ORDER BY unitprice;

-- 10. List all product names and prices whose finish is "Oak" arranged by names in reverse order
SELECT productdesc, unitprice
FROM Product
WHERE productfinish = 'Oak'
ORDER BY productdesc DESC;

-- 11. List all distinct Bookcases.
SELECT DISTINCT(productdesc)
FROM Product
WHERE productdesc LIKE '%Bookcase';

-- 12. List the product prices if they are increased by 10%.
SELECT productno, productdesc, unitprice AS uP, unitprice*1.1 AS incPrice
FROM Product;

-- 13. How many products are there?
SELECT COUNT(productno) AS numberofproduct
FROM Product;

-- 14. For every product finish, find out the total quantity of products
SELECT productfinish, SUM(qtyonhand) AS sumQty
FROM Product
GROUP BY productfinish
ORDER BY sumQty DESC;

-- 15. List every product finish having unit price > 200 and whose average of qtyonhand greater than 3.
SELECT productfinish
FROM Product
WHERE unitprice > 200
GROUP BY productfinish
HAVING AVG(qtyonhand) > 3;

-- 16. List product name(s) having maximum quantity on hand
SELECT productdesc, qtyonhand
FROM Product
ORDER BY qtyonhand DESC
LIMIT 1;

-- 17. Find out value of inventory for every product finish
SELECT productfinish, SUM(unitprice*qtyonhand) AS inventory
FROM Product
GROUP BY productfinish;

-- 18.
-- a. List all products whose unitprice is same as some made of ‘Oak’
SELECT *
FROM Product
WHERE unitprice = ANY (
	SELECT unitprice
    FROM Product
    WHERE productfinish = 'Oak'
);

-- b. List all products whose unitprice is same as some made of ‘Oak’
SELECT *
FROM Product
WHERE unitprice = ANY (
	SELECT unitprice
    FROM Product
    WHERE productfinish = 'Oak'
)
AND productfinish <> 'Oak';

-- 19. List product name(s) having qty on hand more than the average qty on hand of products
SELECT productdesc, qtyonhand
FROM Product
WHERE qtyonhand > (
	SELECT AVG(qtyonhand)
    FROM Product
);

-- 20. List products whose unit price is greater than every unitprice of different productfinish
SELECT *
FROM Product A
WHERE A.unitprice > ALL (
	SELECT B.unitprice
    FROM Product B
    WHERE B.productfinish <> A.productfinish
);

-- 21. List all products which are either made of “Oak” or which has qtyonhand > 2
SELECT *
FROM Product
WHERE productfinish = 'Oak' OR qtyonhand > 2;

-- 22. How many products are there whose finish is of "Oak"?
SELECT COUNT(productfinish) AS cntPro
FROM Product
WHERE productfinish = 'Oak';

-- 23. List every productfinish whose total qtyonhand is greater than 3.
SELECT productfinish
FROM Product
GROUP BY productfinish
HAVING SUM(qtyonhand) > 3;

-- 24. List every productfinish having unit price > 200 and average of qtyonhand greater than 3
-- arranged in reversed order of productfinish.
SELECT productfinish
FROM Product
WHERE unitprice > 200 
GROUP BY productfinish
HAVING AVG(qtyonhand) > 3
ORDER BY productfinish DESC;

-- 25. Find out the total value of inventory (unitprice * qtyonhand) summed over all products
SELECT SUM(unitprice * qtyonhand) AS sum_inv
FROM Product;

-- 26. List all products whose unitprice is more than unitprice of products made of ‘Oak”
SELECT *
FROM Product 
WHERE unitprice > ALL (
	SELECT unitprice
    FROM Product 
    WHERE productfinish = 'Oak'
);

-- 27. If the unitprice is increased by 10% for every product, find out the total increase of unitprice
-- for every productfinish (without updating tables)
SELECT productfinish, SUM(unitprice*0.10) AS totInc
FROM Product
GROUP BY productfinish;

-- 28. List all products whose unitprice is same as some other product.
SELECT *
FROM Product
WHERE unitprice IN (
	SELECT unitprice
    FROM Product
    GROUP BY unitprice
    HAVING COUNT(*) > 1
);

-- 29. List the products which are not made of “Oak” or “Walnut”
SELECT *
FROM Product
WHERE productfinish NOT IN (
	SELECT productfinish
    FROM Product
    WHERE productfinish IN ('Oak', 'Walnut')
);

-- 30. List names of products whose finish is ‘Oak’ and having minimum qtyonhand
-- 
SELECT productdesc, qtyonhand
FROM Product
WHERE productfinish = 'Oak' AND qtyonhand = (
	SELECT MIN(qtyonhand)
    FROM Product
);

-- 
-- 36.List all product descriptions ordered in orderno1
SELECT productdesc
FROM Product P
JOIN Requests R ON P.productno = R.productno
WHERE orderno = 1;

-- 37.List every request where qty ordered is more than the average quantity ordered for the product
SELECT *
FROM Requests R
WHERE quantity > (
	SELECT AVG(quantity)
    FROM Requests
    WHERE productno = R.productno
);

-- 38.List the names of all customers who have placed an order
SELECT customername
FROM Customer C
JOIN Orders O ON C.customerid = O.customerid;

-- 39.List the product descriptions which are ordered by customer named "Contemporary Casuals"
SELECT productdesc
FROM Product P
JOIN Requests R ON P.productno = R.productno
JOIN Orders O ON R.orderno = O.orderno
JOIN Customer C ON O.customerid = C.customerid
WHERE customername = 'Contemporary Casuals';

-- 40.List the order dates for every order made by customer "Value Furniture"
SELECT orderdate
FROM Orders O
JOIN Customer C ON O.customerid = C.customerid
WHERE customername = 'Value furniture';

-- 41. List every order which includes a request for a product made of "Oak"
SELECT DISTINCT orderno
FROM Requests R
JOIN Product P ON R.productno = P.productno
WHERE productfinish = 'Oak'
ORDER BY orderno;

-- 42. List every order which includes request only for products made of “Oak”
SELECT O.orderno
FROM Orders O
WHERE O.orderno NOT IN (
    SELECT R.orderno
    FROM Requests R
    JOIN Product P ON R.productno = P.productno
    WHERE P.productfinish <> 'Oak'
);

-- 43. List the names of customers who have ordered a product of “Birch” finish
SELECT customername
FROM Customer C
JOIN Orders O ON C.customerid = O.customerid
JOIN Requests R ON O.orderno = R.orderno
JOIN Product P ON R.productno = P.productno
WHERE productfinish = 'Birch';

-- 44. List the names of customers who have not ordered any product of “Maple” finish
SELECT C.customername
FROM Customer C
WHERE C.customerid NOT IN (
	SELECT O.orderno
    FROM Orders O
    JOIN Requests R ON O.orderno = R.orderno
    JOIN Product P ON R.productno = P.productno
    WHERE productfinish = 'Maple'
);

-- 45 List the total quantity ordered for every product finish
SELECT productfinish, SUM(quantity) AS sumQty
FROM Requests R
JOIN Product P ON R.productno = P.productno
GROUP BY productfinish;

-- 46.List the customers who have not ordered products made of “Birch”
SELECT C.customername
FROM Customer C
WHERE C.customerid NOT IN (
	SELECT O.orderno
    FROM Orders O
    JOIN Requests R ON O.orderno = R.orderno
    JOIN Product P ON R.productno = P.productno
    WHERE productfinish = 'Birch'
);

-- OR

SELECT DISTINCT C.customername
FROM Customer C
JOIN Orders O ON C.customerid = O.customerid
JOIN Requests R ON O.orderno = R.orderno
JOIN Product P ON R.productno = P.productno
WHERE productfinish <> 'Birch';

-- 47.List quantity on hand and quantity ordered for every product
SELECT P.productdesc, P.qtyonhand, COALESCE(SUM(R.quantity), 0) AS totalQtyOrdered
FROM Product P
LEFT JOIN Requests R ON P.productno  = R.productno
GROUP BY P.productdesc, P.qtyonhand;

-- 48.List the products which have not been ordered
SELECT *
FROM Product P
WHERE P.productno NOT IN (
	SELECT R.productno
    FROM Requests R
);

-- 49.List the customers who have not placed any order
SELECT customername
FROM Customer C
WHERE C.customerid NOT IN (
	SELECT O.customerid
    FROM Orders O
);

-- 50.List the products whose total ordered quantity is more than qtyonhand.
SELECT productdesc
FROM Product P
WHERE qtyonhand < (
    SELECT SUM(R.quantity)
    FROM Requests R
    WHERE R.productno = P.productno
    GROUP BY R.productno
);

-- OR

SELECT P.productdesc
FROM Product P
JOIN Requests R ON P.productno = R.productno
GROUP BY p.productno,p.productdesc,p.qtyonhand
HAVING SUM(R.quantity) > P.qtyonhand;

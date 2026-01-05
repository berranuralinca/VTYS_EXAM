/* 1. Çalýþan bazýnda sipariþ ve satýþ */
CREATE VIEW vw_EmployeeOrderSummary AS
SELECT 
    e.EmployeeID,
    e.FirstName + ' ' + e.LastName AS EmployeeName,
    COUNT(DISTINCT o.OrderID) AS TotalOrders,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS TotalSales
FROM Employees e
LEFT JOIN Orders o ON e.EmployeeID = o.EmployeeID
LEFT JOIN [Order Details] od ON o.OrderID = od.OrderID
GROUP BY e.EmployeeID, e.FirstName, e.LastName;
GO

/* 2. Müþteri sipariþ özeti */
CREATE VIEW vw_CustomerOrderSummary AS
SELECT 
    c.CustomerID,
    c.CompanyName,
    COUNT(DISTINCT o.OrderID) AS OrderCount,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS TotalSpent,
    MAX(o.OrderDate) AS LastOrderDate
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
LEFT JOIN [Order Details] od ON o.OrderID = od.OrderID
GROUP BY c.CustomerID, c.CompanyName;
GO

/* 3. Kategori bazlý satýþ */
CREATE VIEW vw_CategorySales AS
SELECT 
    c.CategoryName,
    SUM(od.Quantity) AS TotalQuantity,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS TotalRevenue
FROM Categories c
JOIN Products p ON c.CategoryID = p.CategoryID
JOIN [Order Details] od ON p.ProductID = od.ProductID
GROUP BY c.CategoryName;
GO

/* 4. Stokta olan ürünler */
CREATE VIEW vw_ProductsInStock AS
SELECT 
    p.ProductName,
    c.CategoryName,
    s.CompanyName AS SupplierName,
    p.UnitsInStock
FROM Products p
JOIN Categories c ON p.CategoryID = c.CategoryID
JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE p.UnitsInStock > 0;
GO

/* 5. Yýllýk satýþ */
CREATE VIEW vw_YearlySales AS
SELECT 
    YEAR(o.OrderDate) AS OrderYear,
    COUNT(DISTINCT o.OrderID) AS OrderCount,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS TotalSales
FROM Orders o
JOIN [Order Details] od ON o.OrderID = od.OrderID
GROUP BY YEAR(o.OrderDate);
GO

/* 6. Sipariþ vermemiþ müþteriler */
CREATE VIEW vw_CustomersWithoutOrders AS
SELECT 
    c.CustomerID,
    c.CompanyName
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;
GO

/* 7. Çalýþan bazýnda ciro */
CREATE VIEW vw_EmployeeRevenue AS
SELECT 
    e.EmployeeID,
    e.FirstName + ' ' + e.LastName AS EmployeeName,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS TotalRevenue
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
JOIN [Order Details] od ON o.OrderID = od.OrderID
GROUP BY e.EmployeeID, e.FirstName, e.LastName;
GO

/* 8. En çok satýlan 5 ürün */
CREATE VIEW vw_Top5Products AS
SELECT TOP 5
    p.ProductName,
    SUM(od.Quantity) AS TotalSold
FROM Products p
JOIN [Order Details] od ON p.ProductID = od.ProductID
GROUP BY p.ProductName
ORDER BY TotalSold DESC;
GO

/* 9. Kargo firmasý istatistik */
CREATE VIEW vw_ShipperStats AS
SELECT 
    s.CompanyName AS ShipperName,
    COUNT(o.OrderID) AS OrderCount,
    AVG(o.Freight) AS AvgFreight
FROM Shippers s
JOIN Orders o ON s.ShipperID = o.ShipVia
GROUP BY s.CompanyName;
GO

/* 10. Aylýk satýþ */
CREATE VIEW vw_MonthlySales AS
SELECT 
    YEAR(o.OrderDate) AS OrderYear,
    MONTH(o.OrderDate) AS OrderMonth,
    COUNT(DISTINCT o.OrderID) AS OrderCount,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS TotalSales
FROM Orders o
JOIN [Order Details] od ON o.OrderID = od.OrderID
GROUP BY YEAR(o.OrderDate), MONTH(o.OrderDate);
GO


---En pahalý 5 ürün
GO
ALTER VIEW VW_EN_PAHALI
AS
SELECT TOP 5 PRODUCTNAME,UNITPRICE
FROM PRODUCTS
ORDER BY UNITPRICE DESC
GO
SELECT * FROM VW_EN_PAHALI


ALTER VIEW vw_100BirimAlti
AS
   SELECT PRODUCTNAME, UNITPRICE FROM PRODUCTS
   WHERE UNITPRICE<100
   WITH CHECK OPTION

INSERT INTO vw_100Birimalti(PRODUCTNAME, UnitPrice) VALUES ('kitap', 60)

SELECT * FROM vw_100BirimAlti

GO
CREATE VIEW vw_Northwind_OrderCustomer AS
SELECT
    o.OrderID,
    o.OrderDate,
    c.CustomerID,
    c.CompanyName
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID

GO
CREATE TRIGGER trg_vw_Northwind_OrderCustomer_Update
ON vw_Northwind_OrderCustomer
INSTEAD OF UPDATE
AS
BEGIN
    -- Orders tablosu
    UPDATE o
    SET o.OrderDate = i.OrderDate
    FROM Orders o
    JOIN inserted i ON o.OrderID = i.OrderID;

    -- Customers tablosu
    UPDATE c
    SET c.CompanyName = i.CompanyName
    FROM Customers c
    JOIN inserted i ON c.CustomerID = i.CustomerID;
END

UPDATE vw_Northwind_OrderCustomer
SET 
    OrderDate = '1998-01-01',
    CompanyName = 'Yeni Musteri A.S.'
WHERE OrderID = 10248

SELECT * from vw_Northwind_OrderCustomer
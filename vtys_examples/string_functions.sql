/* ============================
   NORTHWIND STRING FUNCTIONS
   ALIÞTIRMALAR
   ============================ */

--------------------------------------------------------
-- 1) Employees: Ad ve soyadý birleþtir (FirstName LastName)

SELECT firstname,lastname,CONCAT(firstname,' ',lastname) as Name
FROM Employees

SELECT firstname,lastname,firstname+' '+lastname as Name
FROM Employees

SELECT firstname,lastname,CONCAT_WS(' ',FirstName,LastName) as Name
FROM Employees
--------------------------------------------------------
-- 2) Customers: Þirket adlarýný küçük harfe çevir
SELECT CompanyName,LOWER(CompanyName) as lower_name
FROM Customers
--------------------------------------------------------
-- 3) Suppliers: Telefon numaralarýndaki boþluklarý kaldýr
SELECT phone, REPLACE(Phone,' ','') as pho
FROM Suppliers
--------------------------------------------------------
-- 4) Products: Ürün adlarýnýn ilk 5 harfini getir

SELECT ProductName,SUBSTRING(PRODUCTNAME,1,5) as first_5 FROM Products

SELECT ProductName,LEFT(PRODUCTNAME,5) as first_5 FROM Products

--------------------------------------------------------
SELECT FIRSTNAME,ASCII(FIRSTNAME) AS first_char
FROM Employees

--------------------------------------------------------
-- 2) Customers: CompanyName içinde
--    'A' harfinin geçtiði ilk pozisyonu bulun
--------------------------------------------------------
SELECT COMPANYNAME,CHARINDEX('A',COMPANYNAME,1) AS char_index
FROM Customers
--------------------------------------------------------
--------------------------------------------------------
-- 4) ASCII kodu 65 olan karakteri döndürün
--    (65 = 'A')
--------------------------------------------------------
SELECT CHAR(65) AS Ascii65Char;

--------------------------------------------------------
-- 1) Customers: CompanyName alanýnýn byte cinsinden uzunluðu
--    (LEN karakter sayýsýný, DATALENGTH byte uzunluðunu verir)
--------------------------------------------------------
SELECT Companyname,DATALENGTH(COMPANYNAME) AS BYTE_LENGTH,LEN(COMPANYNAME)
FROM CUSTOMERS

--------------------------------------------------------
-- 4) DIFFERENCE: Benzer isimleri bul — 
--    ContactName 'Maria' ile ne kadar benziyor?
--    Difference 0–4 arasý skor döndürür, 4 en yakýn eþleþmedir.
--------------------------------------------------------
SELECT CONTACTNAME,DIFFERENCE('Maria',contactname) 
FROM CUSTOMERS
--------------------------------------------------------
-- 7) FORMAT: Orders tablosunda OrderDate tarihini
--    'dd-MM-yyyy' formatýna çevir
--------------------------------------------------------
SELECT ORDERDATE,FORMAT(ORDERDATE,'dd-MM-yyyy')
FROM ORDERS
-----------------------------------------------

-- 1) Products: Ortalama ürün fiyatýný (UnitPrice) hesapla
--------------------------------------------------------
SELECT AVG(UNITPRICE)
FROM PRODUCTS

--------------------------------------------------------
-- 2) Products: En pahalý ürünlerin toplam fiyatýný bul (SUM)
--------------------------------------------------------
SELECT SUM(UNITPRICE)
FROM PRODUCTS
--------------------------------------------------------
-- 3) Customers: Toplam müþteri sayýsýný hesapla (COUNT)
--------------------------------------------------------
SELECT COUNT(*)
FROM CUSTOMERS

SELECT COUNT(ContactTitle)
FROM CUSTOMERS


-- Tarih

--DATEPART()
SELECT TOP 1
	GETDATE(),
	DATEPART(YEAR,GETDATE()) AS YEAR,
	DATEPART(MONTH,GETDATE()) AS MONTH,
	DATEPART(DAY,GETDATE()) AS DAY,
	DATEPART(WEEK,GETDATE()) AS WEEK,
	DATEPART(QUARTER,GETDATE()) AS QUARTER,
	DATEPART(HOUR,GETDATE()) AS HOUR,
	DATEPART(MINUTE,GETDATE()) AS MINUTE


--DATENAME()
SELECT TOP 1
	GETDATE(),
	DATENAME(YEAR,GETDATE()) AS YEAR,
	DATENAME(MONTH,GETDATE()) AS MONTH,
	DATENAME(DAY,GETDATE()) AS DAY,
	DATENAME(WEEKDAY,GETDATE()) AS WEEK,
	DATENAME(QUARTER,GETDATE()) AS QUARTER,
	DATENAME(HOUR,GETDATE()) AS HOUR,
	DATENAME(MINUTE,GETDATE()) AS MINUTE


--DATEDIFF()
SELECT TOP 1
	GETDATE(),
	DATEDIFF(YEAR,'2003-08-11',GETDATE()) AS YEAR,
	DATEDIFF(MONTH,'2003-08-11',GETDATE()) AS MONTH,
	DATEDIFF(DAY,'2003-08-11',GETDATE()) AS DAY,
	DATEDIFF(WEEKDAY,'2003-08-11',GETDATE()) AS WEEK,
	DATEDIFF(QUARTER,'2003-08-11',GETDATE()) AS QUARTER,
	DATEDIFF(HOUR,'2003-08-11',GETDATE()) AS HOUR,
	DATEDIFF(MINUTE,'2003-08-11',GETDATE()) AS MINUTE


--DATEADD()
SELECT TOP 1
	GETDATE(),
	DATEADD(YEAR,1,GETDATE()) AS YEAR,
	DATEADD(MONTH,1,GETDATE()) AS MONTH,
	DATEADD(DAY,1,GETDATE()) AS DAY,
	DATEADD(WEEK,1,GETDATE()) AS WEEK,
	DATEADD(QUARTER,1,GETDATE()) AS QUARTER,
	DATEADD(HOUR,1,GETDATE()) AS HOUR,
	DATEADD(MINUTE,1,GETDATE()) AS MINUTE
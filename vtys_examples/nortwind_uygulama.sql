--1.	PRODUCTS tablosundan productname alanýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT ProductName FROM PRODUCTS;
--2.	PRODUCTS tablosundan ProductID, ProductName, UnitPrice alanlarýndkai verileri listeleyen sorguyu yapýnýz.
SELECT ProductID,ProductName,UnitPrice FROM PRODUCTS;
--3.	PRODUCTS tablosundaki tüm alanlarý ve tüm verileri listeleyen sorguyu yapýnýz.
SELECT * FROM PRODUCTS;
--4.	PRODUCTS tablosundaki Productname alanýndaki verileri, Productname alanýna göre artan þekilde sýralayarak listeleyen sorguyu yapýnýz. 
SELECT ProductName FROM PRODUCTS 
ORDER BY ProductName ASC;
--5.	PRODUCTS tablosundaki ProductName, UnitPrice alanlarýndaki verileri önce Unitprice sonra Productname alanlarýna göre artan þekilde sýralayarak listeleyen sorguyu yapýnýz.
SELECT ProductName,UnitPrice FROM PRODUCTS
ORDER BY UnitPrice ASC,
ProductName ASC;
--6.	PRODUCTS tablosundaki ProductID, ProductName, UnitPrice alanlarýndaki verileri ProductName,
-- UnitPrice alanlarýna göre artan þekilde sýralama yapan sorguyu, sýralama bloðunu rakamsal olarak yazarak yapýnýz. 
SELECT ProductID, ProductName, UnitPrice FROM PRODUCTS
ORDER BY 3 ASC ;
--7.	PRODUCTS tablosundaki ProductID, UnitPrice, ProductName alanlarýndaki verileri Unitprice alanýna göre azalan þekilde sýralayarak yapan sorguyu yapýnýz. 
SELECT ProductID,UnitPrice,ProductName FROM PRODUCTS
ORDER BY 2 DESC ;
--8.	PRODUCTS tablosundaki ProductID, UnitPrice, ProductName alanlarýndaki verileri Unitprice alanýna göre azalan, Productname alanýna göre artan þekilde sýralayan sorguyu yapýnýz. 
SELECT ProductID, UnitPrice,ProductName FROM PRODUCTS
ORDER BY 2 DESC,3 ASC ;
--9.	PRODUCTS tablosundaki Unitprice deðeri 2,5 olan kayýtlarýn ProductName, UnitPrice alanlarýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT ProductName, UnitPrice FROM PRODUCTS
WHERE UnitPrice=2.5;
--10.	PRODUCTS tablosundaki Unitprice deðeri 5’den küçük olan kayýtlarýn ProductName, UnitPrice alanlarýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT  ProductName, UnitPrice FROM PRODUCTS
WHERE UnitPrice < 5;
--11.	PRODUCTS tablosundaki Unitprice deðeri 10 ve üzerinde olan kayýtlarýn ProductName, UnitPrice alanlarýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT ProductName, UnitPrice FROM PRODUCTS
WHERE UnitPrice >=10 ;
--12.	PRODUCTS tablosundaki SupplierID deðeri 4 haricinde olan kayýtlarýn SupplierID, ProductName alanlarýndaki kayýtlarý listeleyen sorguyu yapýnýz. 
SELECT SupplierID, ProductName FROM PRODUCTS
WHERE SupplierID<>4 ;
--13.	PRODUCTS tablosundaki kayýtlardan Productname alaný “Chang” haricinde olan kayýtlarýn Productname alanýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT ProductName, UnitPrice FROM PRODUCTS
WHERE ProductName<>'Chang' ;
--14.	PRODUCTS tablosundaki kayýtlardan Unitprice alanýndaki deðeri 10 ile 20 arasýndaki 
--kayýtlarýn ProductName, UnitPrice alanlarýndaki verileri listeleyen sorguyu yapýnýz. (10 ve 20 dahil)
SELECT ProductName, UnitPrice FROM PRODUCTS
WHERE UnitPrice BETWEEN 10 AND 20;
--15.	PRODUCTS tablosundaki kayýtlardan Productname alanýndaki deðerleri
--“Chang” ve “LongLife Tofu” arasýndaki kayýtlarýn Productname ve Unitprice alanlarýndaki verileri listeleyen sorguyu yapýnýz. (“Chang” ve “LongLife Tofu” dahil )
SELECT ProductName, UnitPrice FROM PRODUCTS
WHERE ProductName BETWEEN 'Chang' AND 'LongLife Tofu' ;
--16.	PRODUCTS tablosundaki kayýtlardan SupplierID deðeri 8 ve Unitprice deðeri 40’dan küçük olan kayýtlarýn SupplierID,
--ProductName, UnitPrice alanlarýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT SupplierID,ProductName, UnitPrice FROM PRODUCTS
WHERE SupplierID=8 AND UnitPrice<40;
--17.	PRODUCTS tablosundaki kayýtlardan SupplierID deðeri 8 veya 10 olan kayýtlarýn SupplierID,
--ProductName, UnitPrice alanlarýdaki verileri listeleyen sorguyu yapýnýz. 
SELECT SupplierID,ProductName, UnitPrice FROM PRODUCTS
WHERE SupplierID=8 OR SupplierID=10;
--18.	PRODUCTS tablosundaki kayýtlardan SupplierID deðeri 8 veya 10 ve Unitprice deðeri 20 
--ve üzerinde olan kayýtlarýn  SupplierID, ProductName, UnitPrice alanlarýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT SupplierID,ProductName, UnitPrice FROM PRODUCTS
WHERE SupplierID=8 OR SupplierID=10 AND UnitPrice >=20;
--19.	PRODUCTS tablosundaki kayýtlardan SupplierID deðer 8 veya 10 olan kayýtlarýn SupplierID, ProductName, 
--UnitPrice alanlarýndaki verileri Productname alanýna göre artan þekilde sýralayarak listeleyen sorguyu yapýnýz.
SELECT SupplierID,ProductName, UnitPrice FROM PRODUCTS
WHERE SupplierID=8 OR SupplierID=10
ORDER BY ProductName ASC;
--20.	PRODUCTS tablosundaki kayýtlardan SupplierID deðeri 8 olmayan kayýtlarýn SupplierID, ProductName
--alanlarýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT SupplierID,ProductName FROM PRODUCTS
WHERE SupplierID<>8;
--21.	PRODUCTS tablosundaki kayýtlardan Productname’i “R” harfi ile baþlayan kayýtlarýn Productname 
--alanýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT ProductName FROM PRODUCTS
WHERE ProductName LIKE 'R%';
--22.	PRODUCTS tablosundaki kayýtlardan Productname’in içerisinde “chef” geçen kayýtlarýn Productname
--alanýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT ProductName FROM PRODUCTS
WHERE ProductName LIKE '%CHEF%';
--23.	PRODUCTS tablosundaki kayýtlardan Productname’i “S” harfi ile baþlayýp “s” harfi ile 
--baþlayan kayýtlarýn Productname alanýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT ProductName FROM PRODUCTS
WHERE ProductName LIKE 'S%' AND ProductName LIKE '%S';
--24.	PRODUCTS tablosundaki kayýtlardan Productname alanýnda 4 karakterli veri bulunan 
--ve ilk 3 karakteri “Tof” olan kayýtlarýn Productname alanýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT ProductName FROM PRODUCTS
WHERE len(ProductName)=4 AND ProductName LIKE 'TOF%';
--25.	PRODUCTS tablosundaki kayýtlardan Productname alanýnda 5 karakterli veri bulunan ve 2. karakterden 
--itibaren “kur” verisi olan kayýtlarýn Productname alanýndaki verileri listeleyen sorguyu yapýnýz.
SELECT ProductName FROM PRODUCTS
WHERE len(ProductName)=5 AND ProductName LIKE '_KUR%';
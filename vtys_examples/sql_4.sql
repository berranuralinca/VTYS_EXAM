
-------------------------------------------------------------------------------
--------------Aþaðidaki sorularda Northwind veritabaný kullanýlacaktýr. 
--2-Customers tablosuna “RegistrationDate” isminde içine sadece tarih girilebilecek, 
--sistem saattarih deðerinden büyük olamayacak ve veri giriþi yapýlmazsa sistem saattarih 
--deðeri otomatik yazýlacak olan bir alan için gerekli SQL kodunu yazýnýz. 

ALTER TABLE CUSTOMERS
ADD REGISTRATION_DATE DATE 
	CONSTRAINT CK_DATE CHECK(REGISTRATION_DATE<GETDATE())
	CONSTRAINT CK_DF_DATE DEFAULT GETDATE()


--3-Hiç satýþý yapýlmamýþ olan ürünlerin isimleri (Products-ProductName) ve
--tedarikçilerinin (Suppliers-CompanyName) isimleri listesini “Hic_Satilmayan_Urunler”
--isimli bir tablo oluþturup içine atacak olan SQL ifadesini yazýnýz. (Select ile tablo oluþturulacaktýr.) 

SELECT 
    ProductName,
    CompanyName
INTO Hic_Satilmayan_Urunler
FROM Products P
JOIN Suppliers S ON S.SupplierID = P.SupplierID
WHERE P.ProductID NOT IN (
    SELECT ProductID
    FROM [Order Details]
)

SELECT * FROM Hic_Satilmayan_Urunler

--4-Çalýþan personellerin (Employees) doðum günlerinin (Birthdate) aylara göre dökümünü þekildeki gibi veren SQL ifadesini yazýnýz.

SELECT DATENAME(MONTH,BirthDate) AS AY_ADI,COUNT(EmployeeID) AS BU_AYDA_DOGAN_SAYISI FROM Employees
GROUP BY DATENAME(MONTH,BirthDate)

---5-Her sipariþin (OrderID) hangi müþteri (Customers-ContactName) tarafýndan alýndýðý ve 
--hangi kargo þirketiyle (Shippers-CompanyName) gönderileceði dökümünü veren SQL ifadesini yazýnýz. 

SELECT 
    O.OrderID,
    C.ContactName,
    S.CompanyName AS ShipperCompany
FROM Orders O
JOIN Customers C ON C.CustomerID = O.CustomerID
JOIN Shippers S ON S.ShipperID = O.ShipVia

-----6-En az (sipariþ sayýsý olarak) hangi “ülkedeki” müþteriler (Customers-Country) tarafýndan
--sipariþ verildiði bilgisini veren SQL ifadesini yazýnýz. (Sadece ülke ismi listelenecektir.) 

SELECT C.Country
FROM Customers C
JOIN Orders O ON O.CustomerID = C.CustomerID
GROUP BY C.Country
HAVING COUNT(O.OrderID) = (
    SELECT MIN(SiparisSayisi)
    FROM (
        SELECT COUNT(OrderID) AS SiparisSayisi
        FROM Orders O
        JOIN Customers C ON C.CustomerID = O.CustomerID
        GROUP BY C.Country
    ) T
)
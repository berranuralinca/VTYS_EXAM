-- 1.companyname,siparis yýl girdi parametresine ait siparis id lerini lsiteleyen proc
USE Nortwind

GO
CREATE PROC SP_SIPARISLISTELE(@SIRKETISMI VARCHAR(25)='UNKNOWN',@YIL DATE ='2023')
AS
BEGIN
	SELECT O.OrderID AS SIPARIS_NUMARALARI
	FROM Orders O
	JOIN [Order Details] OD ON OD.OrderID=O.OrderID
	JOIN Products P ON P.ProductID=OD.ProductID
	JOIN Suppliers S ON S.SupplierID=P.SupplierID
	WHERE CompanyName=@SIRKETISMI AND YEAR(OrderDate)=YEAR(@YIL)

END

--3.Orders tablosundan herhangi bir sipariþ silindiðinde, silinen sipariþ numarasý,
--silinme tarihi 
--SilinenSiparisler isimli tabloya kaydeden trigger’ý yazýnýz.

GO
CREATE TRIGGER tr_SilinenSiparisler
ON Orders
AFTER DELETE
AS
BEGIN
    INSERT INTO SILINENSIPARISLER(SIPARISNO,SILINMETARIHI)
    SELECT 
        OrderID,
		GETDATE()
    FROM DELETED;
END
GO

CREATE TABLE SILINENSIPARISLER(
	KAYITNO INT IDENTITY,
	SIPARISNO INT,
	SILINMETARIHI DATE,
)

DELETE FROM Orders
WHERE OrderID=10248


--Products tablosundaki ürünlerin ortalama birim fiyatýna (UnitPrice) göre
--ALTINDA KALAN URUNLERI BIRIM FIYAT VE URUNADI BELÝRTEREK VÝEW

GO
CREATE VIEW VW_UrunOrtalamaALTINDA
AS
SELECT 
    ProductName AS URUN_AD,
    UnitPrice AS BIRIM_FIYAT
FROM Products
WHERE UnitPrice <(SELECT AVG(UNITPRICE) FROM Products)	
GO

SELECT * FROM VW_UrunOrtalamaALTINDA

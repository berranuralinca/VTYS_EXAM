-- A. DEĞİŞKEN TANIMLAMA + IF

--Bir @CustomerID ve @ToplamSatis değişkeni tanımlayınız.
--İlgili müşterinin toplam satış tutarını hesaplayınız.
--IF yapısı ile:
--10.000’den büyükse “Altın Müşteri”
--Değilse “Standart Müşteri”
--yazdırınız.

CREATE PROCEDURE SP_TOPLAM_SATIS_KONTROL
    @CUSTOMERID NCHAR(5)
AS
BEGIN
    DECLARE @TOPLAMSATIS MONEY
    SELECT @TOPLAMSATIS = SUM(OD.UnitPrice * OD.Quantity)
    FROM Orders O
    JOIN [Order Details] OD ON O.OrderID = OD.OrderID
    WHERE O.CustomerID = @CUSTOMERID

    IF (@TOPLAMSATIS > 10000)
        PRINT 'ALTIN MUSTERI'
    ELSE
        PRINT 'STANDART MUSTERI'
END
GO

EXEC SP_TOPLAM_SATIS_KONTROL ANATR



--Bir @ProductID ve @Stok değişkeni tanımlayınız.
--Ürünün stok miktarını değişkene atayınız.
--IF–ELSE ile stok durumunu kontrol ediniz.

GO
ALTER PROCEDURE SP_STOK_DURUMU
    @PRODUCTID INT
AS
BEGIN
    DECLARE @STOK INT
    SELECT @STOK = UnitsInStock
    FROM PRODUCTS P
    WHERE P.ProductID = @PRODUCTID
    IF @STOK > 0
        PRINT 'STOK VAR'

    ELSE
        PRINT 'STOK YOK'
END
GO

EXEC SP_STOK_DURUMU 6
EXEC SP_STOK_DURUMU 5


------------------------------
---B. CASE KULLANIMI

--Products tablosundaki ürünleri CASE yapısı kullanarak:
--Stok = 0 → “Yok”
--Stok 1–10 → “Az”
--Stok > 10 → “Yeterli”
--şeklinde sınıflandıran bir sorgu yazınız.

SELECT PRODUCTNAME,STOK = CASE 
WHEN UnitsInStock = 0 THEN 'YOK'
WHEN UnitsInStock BETWEEN 1 AND 10 THEN 'AZ'
WHEN UnitsInStock > 10 THEN 'YETERLI'
END
FROM PRODUCTS

--Orders tablosunda sipariş tarihine göre CASE kullanarak:
--1996 → “Eski Sipariş”
--1997 → “Orta”
--1998 → “Yeni”
--etiketi oluşturunuz.

SELECT ORDERID,SİPARİS_DURUM = CASE 
WHEN YEAR(OrderDate)=1996 THEN 'ESKI'
WHEN YEAR(OrderDate)=1997 THEN 'ORTA'
WHEN YEAR(OrderDate)=1998 THEN 'YENI'
END
FROM ORDERS


--------------------------------------------
---🔹 C. TABLO TİPİ DEĞİŞKEN (@TABLE)
--Bir tablo tipi değişken tanımlayınız.
--Bu tabloda:
--ProductID
--ProductName
--UnitsInStock
--alanları olsun.
--Stok miktarı 20’den az olan ürünleri bu tabloya ekleyiniz.
--Müşteri ID ve toplam sipariş sayısını tutan bir tablo tipi değişken tanımlayınız ve doldurunuz.

DECLARE @TABLODEGISKEN TABLE(
    PRODUCTID INT IDENTITY,
    PRODUCTNAME VARCHAR(20),
    UNITSINSTOCK INT
)

DECLARE @UNITSINSTOCK INT = 21
IF @UNITSINSTOCK < 30
    BEGIN 
        INSERT INTO @TABLODEGISKEN(PRODUCTNAME,UNITSINSTOCK) VALUES('KALEM',@UNITSINSTOCK)
    END

SELECT * FROM @TABLODEGISKEN

---------------------------------------------------------
----🔹 D. WHILE DÖNGÜSÜ
--WHILE döngüsü ile Products tablosundaki ilk 5 ürünün adını yazdırınız.

DECLARE @Counter INT = 1
WHILE (@Counter <= 5)
BEGIN
    SELECT ProductName
    FROM Products
    WHERE ProductID = @Counter
    SET @Counter += 1
END

--1996 yılından başlayarak 1998 yılına kadar WHILE döngüsü ile her yılın sipariş sayısını hesaplayınız.

DECLARE @YIL INT = 1996;
DECLARE @SIPARIS_SAYISI INT;

WHILE (@YIL <= 1998)
BEGIN
    SELECT @SIPARIS_SAYISI = COUNT(OrderID)
    FROM Orders
    WHERE YEAR(OrderDate) = @YIL;

    PRINT CAST(@YIL AS NVARCHAR) 
          + ' YILINDAKI SIPARIS SAYISI: ' 
          + CAST(@SIPARIS_SAYISI AS NVARCHAR);

    SET @YIL = @YIL + 1;
END

---------------------------------------------
🔹 E. IF + CASE + TABLO TİPİ DEĞİŞKEN (ZOR ⭐)

Bir tablo tipi değişkende:

EmployeeID

TotalSales
alanlarını tutunuz.

CASE kullanarak:

Satış > 15.000 → “Çok Başarılı”

Satış 5.000–15.000 → “Başarılı”

Diğer → “Orta”
şeklinde sınıflandırma yapınız.

🔹 F. WHILE + IF + TABLO TİPİ DEĞİŞKEN (ÇOK ZOR 🔥)

Tüm müşterileri tablo tipi değişkene aktarınız.
WHILE döngüsü ile her müşterinin toplam satışını hesaplayınız.
IF–ELSE ile:

20.000 → “Platin”

10.000–20.000 → “Altın”

< 10.000 → “Gümüş”
olarak etiketleyiniz.

🔹 G. TÜM YAPILAR BİRLİKTE (SINAVLIK ⭐⭐⭐)

Bir tablo tipi değişkende ürünleri tutunuz.
WHILE döngüsü ile ürünleri dolaşınız.
CASE ile stok durumunu belirleyiniz.
IF ile:

“Yok” stok varsa ekrana uyarı veriniz.

🔹 H. KLASİK SINAV SORULARI

Northwind veritabanında:

Değişken tanımlama

CASE

IF

WHILE

Tablo tipi değişken
kullanılan tek bir senaryo oluşturunuz.

CASE ile yapılan bir sınıflandırmanın IF–ELSE ile neden zor olduğunu açıklayınız ve örnekleyiniz.
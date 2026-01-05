---- FONKSIYONLAR

CREATE TABLE KISILER (
    Ad    VARCHAR(50),
    Soyad VARCHAR(50)
)

INSERT INTO KISILER (Ad, Soyad) VALUES
('Ali', 'AK'),
('cAn', 'KaRa'),
('mUrAt', 'TopRAk')


--1-Adýn baþ harfi büyük, devamýndaki karakterler küçük olacak,
--2-Soyadýn tüm karakterleri büyük olacak,
--3-Adýn baþ harfi büyük, kalanlarý küçük ve araya bir « - » karakteri eklendikten sonra Soyadýn baþ harfi büyük, kalanlarý küçük olacak,
--4-Ad ve Soyadlarýn baþ harfleri büyütülerek birleþtirilecek,
--5-1,2,3 ve 4 nolu sütunlardaki istenilen biçimlendirmelerin her birini ayrý ayrý yapacak olan  fonksiyonlarý oluþturup kullanýnýz.
USE SQL_UYG_1
GO

SELECT AD,SOYAD,
    UPPER(LEFT(AD,1))+LOWER(SUBSTRING(AD,2,LEN(AD)-1)) AS AD_1 ,
    UPPER(SOYAD) AS SOYAD_2 ,
    UPPER(LEFT(AD,1))+LOWER(SUBSTRING(AD,2,LEN(AD)-1))+'-'+UPPER(LEFT(SOYAD,1))+LOWER(SUBSTRING(SOYAD,2,LEN(SOYAD)-1)) AS AD_SOYAD_3 ,
    UPPER(LEFT(AD,1))+UPPER(LEFT(SOYAD,1)) AS BAS_HARF
FROM KISILER  

-- 1-AdSoyad’dan boþluktan önceki kýsým Ad olarak ayrýlarak baþ harfi büyük, kalanlar küçük þekilde yazýlacak,
-- 2-AdSoyad’dan boþluktan sonraki kýsým Soyad olarak ayrýlýp baþ harfi büyük, kalanlar küçük olarak yazýlacak
-- 3-Ad ve Soyadýn’ýn ilk iki harfleri sütunda görüldüðü gibi yazýlýp sonrasýna 5’er tane * konularak yazýlacak
-- 4-1,2 ve 3 nolu sütunlardaki istenilen biçimlendirmelerin her birini ayrý ayrý yapacak olan  fonksiyonlarý oluþturup kullanýnýz. 

ALTER TABLE KISILER
ADD AD_SOYAD VARCHAR(50)

UPDATE KISILER
SET AD_SOYAD = ISNULL(AD,'') + ' ' + ISNULL(SOYAD,'')

SELECT AD_SOYAD,
    UPPER(LEFT(AD_SOYAD,1)) +LOWER(SUBSTRING(AD_SOYAD,2,LEN(AD_SOYAD) - CHARINDEX(' ', REVERSE(AD_SOYAD))-1)) AS AD_2,
    UPPER(
        LEFT(
            RIGHT(Ad_Soyad, CHARINDEX(' ', REVERSE(Ad_Soyad)) - 1),
            1
        )
    ) +
    LOWER(
        SUBSTRING(
            RIGHT(Ad_Soyad, CHARINDEX(' ', REVERSE(Ad_Soyad)) - 1),
            2,
            LEN(Ad_Soyad)
        )
    ) AS Soyad,
    UPPER(LEFT(AD_SOYAD,1))+LOWER(SUBSTRING(AD_SOYAD,2,1)) + '***' +' '+UPPER(LEFT(RIGHT(Ad_Soyad, CHARINDEX(' ', REVERSE(Ad_Soyad)) - 1),1))+LOWER(SUBSTRING(RIGHT(AD_SOYAD,CHARINDEX(' ',REVERSE(AD_SOYAD),1)-1),2,1))+'***' AS SIFRELI

FROM KISILER


CREATE TABLE PersonelTarih (
    Perno INT PRIMARY KEY,
    DogumTarihi DATE,
    IseGirisTarihi DATE,
    OdemeTarihi DATE
)

INSERT INTO PersonelTarih (Perno, DogumTarihi, IseGirisTarihi, OdemeTarihi)
VALUES
(1,  '1990-01-15', '2015-03-01', '2025-01-01'),
(2,  '1988-02-20', '2012-06-10', '2024-12-30'),
(3,  '1995-03-05', '2020-01-15', '2025-01-02'),
(4,  '2000-04-18', '2022-07-01', '2024-12-25'),
(5,  '1992-05-30', '2016-09-12', '2024-12-28'),
(6,  '1985-06-10', '2008-11-20', '2024-12-20'),
(7,  '1998-07-22', '2019-02-05', '2025-01-03'),
(8,  '1993-08-14', '2014-05-25', '2024-12-27'),
(9,  '1980-09-01', '2005-04-18', '2024-12-15'),
(10, '2001-10-09', '2023-08-01', '2025-01-04')

-- 1-Sistem tarihi itibariyle 40 yaþýndan küçük olanlarýn listelenmesi/sayýsý,
SELECT PERNO FROM PersonelTarih
WHERE DATEDIFF(YEAR,DogumTarihi,GETDATE()) < 40
-- 2-Sistem tarihi itibariyle ayný hafta içinde doðmuþ olanlarýn listesi/sayýsý,
SELECT PERNO,DATENAME(WEEK,DogumTarihi) FROM PersonelTarih
WHERE DATENAME(WEEK,GETDATE())=DATENAME(WEEK,DogumTarihi)
-- 3-Sistem tarihi itibariyle ÖdemeTarihi 3 günden fazla geçmiþ olanlarýn listelenmesi/sayýsý,
-- 4-Sistem tarihi itibariyle 10 yýldan daha uzun süredir iþ yerinde çalýþmakta olanlarýn listelenmesi/sayýsý
-- 5-1,2,3 ve 4 nolu uygulamalarda istenilenlerin her birini ayrý ayrý yapacak olan fonksiyonlarý oluþturup kullanýnýz. 





-- USER_DEFÝNED_FUNCTÝON
USE SQL_UYG_1
GO

--1
CREATE FUNCTION fn_Ad (@Ad VARCHAR(50))
RETURNS VARCHAR(50)
AS
BEGIN
    RETURN UPPER(LEFT(@Ad,1)) + LOWER(SUBSTRING(@Ad,2,LEN(@Ad)-1))
END

GO
SELECT dbo.fn_Ad('mUrAt')
 
--2
USE SQL_UYG_1
GO

CREATE FUNCTION fn_BuyukHarfliKisiler()
RETURNS TABLE
AS
RETURN
(
    SELECT
        Ad,
        UPPER(Soyad) AS Soyad
    FROM KISILER
)

GO
SELECT * FROM dbo.fn_BuyukHarfliKisiler()


USE Nortwind
GO

---1
--Doðum tarihine göre çalýþanýn hafta numarasýný döndüren bir USER DEFINED FUNCTION yazýnýz.
--Bu fonksiyonu kullanarak ayný haftada doðmuþ çalýþanlarýn sayýsýný hafta numarasýna göre listeleyiniz.

CREATE FUNCTION fn_haftanumarasi(@birthdate DATE)
RETURNS INT
AS
BEGIN
    RETURN DATEPART(WEEK,@birthdate)
END

GO

SELECT dbo.fn_haftanumarasi(BIRTHDATE) AS HAFTA_NO,COUNT(EMPLOYEEID) AS CALISAN_SAYISI
FROM EMPLOYEES
GROUP BY dbo.fn_haftanumarasi(BIRTHDATE)


---2
--Bir çalýþanýn yaþýný hesaplayan bir scalar function yazýnýz.
GO

CREATE FUNCTION YAS(@BIRTHDATE DATE)
RETURNS INT
AS
BEGIN
    RETURN DATEDIFF(YEAR,@BIRTHDATE,GETDATE())
END

GO
--Bu fonksiyonu kullanarak 66 yaþýndan küçük çalýþanlarýn ülkelere göre sayýsýný bulunuz.

SELECT COUNTRY ,COUNT(EMPLOYEEID)
FROM EMPLOYEES
WHERE dbo.YAS(BIRTHDATE) < 66
GROUP BY COUNTRY

---3
--Sipariþ tarihi ile gönderim tarihi arasýndaki gün farkýný hesaplayan bir USER DEFINED FUNCTION yazýnýz.
GO
CREATE FUNCTION TESLIM(@ORDERDATE DATE,@SHIPPEDDATE DATE)
RETURNS INT
AS
BEGIN
    RETURN DATEDIFF(DAY,@ORDERDATE,@SHIPPEDDATE)
END
GO

--Bu fonksiyonu kullanarak 30 günden fazla geciken sipariþlerin ülkelere göre sayýsýný listeleyiniz.

SELECT SHIPCOUNTRY,COUNT(ORDERID)
FROM ORDERS
WHERE DBO.TESLIM(ORDERDATE,SHIPPEDDATE) > 30
GROUP BY SHIPCOUNTRY


---7

--Ürün adýný ilk harfi büyük, geri kalaný küçük hale getiren ve isim uzunluðunu hesaplayan bir USER DEFINED FUNCTION yazýnýz.
GO
CREATE FUNCTION DEGISTIR(@URUNAD VARCHAR(20))
RETURNS TABLE
AS
RETURN (
    SELECT
    UPPER(LEFT(@URUNAD,1))+LOWER(SUBSTRING(@URUNAD,2,LEN(@URUNAD)-1)) AS BUYUK_HARF,
    LEN(@URUNAD) AS ISIM_UZUNLUK
)

GO

--Bu fonksiyonu kullanarak adý 10 karakterden uzun ürünlerin kategori bazýnda sayýsýný listeleyiniz.

SELECT CATEGORYNAME ,COUNT(PRODUCTID)
FROM Categories C
JOIN PRODUCTS P ON P.CATEGORYID=C.CATEGORYID
CROSS APPLY dbo.DEGISTIR(P.ProductName) F
WHERE F.ISIM_UZUNLUK > 10
GROUP BY CategorYNAME





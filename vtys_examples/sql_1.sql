--------- SQL UYGULAMALARI 1 ------------------------------
-----------------------------------------------------------

--A. Aþaðýda belirtilen özelliklerdeki tablolarý oluþturunuz. 

CREATE DATABASE SQL_UYG_1
USE SQL_UYG_1

--1.	Tablo adý : OGRENCILER
CREATE TABLE OGRENCILER(
    ogrno INT PRIMARY KEY IDENTITY(100,1) ,      --a.	ogrno : 100’den itibaren 1’er artan sayý
    ograd VARCHAR(5) ,        --b.	ograd : Max 5 karakterlik metin bilgisi 
    ogrsoyad  VARCHAR(15)  ,  --c.	ogrsoyad : Max 15 karakterlik metin bilgisi
    veliadsoyad VARCHAR(20) , --d.	veliadsoyad : Max 20 karakterlik metin bilgisi
    adres VARCHAR(50),        --e.	adres : Max 50 karakterlik metin bilgisi 
    sinif CHAR(3) CHECK ( SUBSTRING(Sinif, 1, 2) IN ('10','11','12')
    AND SUBSTRING(Sinif, 3, 1) IN ('A','B','C')) , --f.	sýnýf : (10/11/12 A,B,C deðerleri girilebilir. Örn: 10A, 12C… vb.)
    dogumtar DATE , --g.	dogumtar : Doðum tarihi  bilgisi (zaman kýsmý olmasýn)
    alan VARCHAR(3) CHECK(alan IN('FEN','TM','SOS'))--h.	alan : FEN/TM/SOS deðerlerinden biri girilebilir 
    )


--.	Tablo adý : URUNLER
CREATE TABLE URUNLER(
    urunno INT IDENTITY(1,1) PRIMARY KEY,   ---a.	urunno : 1’den itibaren 1’er 1’er artan sayý
    urunad VARCHAR(15),                     --b.	urunad : Max 15 karakterlik metin bilgisi
    uruntanim VARCHAR(50),                  --c.	uruntaným : Max 50 karakterlik ürün tanýmý
    maliyetfiyat MONEY CHECK (maliyetfiyat >= 0),                     --d.	maliyetfiyat : Üretim maliyeti parasal büyüklüðü
    karoran DECIMAL(4,2) CHECK(karoran BETWEEN 0.05 AND 0.25), --e.	karoran : karoraný (%5 ile %25 arasý)
    kdvorani DECIMAL(4,2) CHECK(kdvorani BETWEEN 0.03 AND 0.25), --f.	KDV : kdv oraný (%3 ile %25 arasý)
    kolisekli VARCHAR(10) CHECK(kolisekli IN('ADET','KG','DESTE','LITRE','SERI')) --g.	kolisekli : ADET/KG/DESTE/LITRE/SERI
)

--3.	Tablo adý: ARABALAR
CREATE TABLE ARABALAR(
    aracno CHAR(4) PRIMARY KEY CHECK(SUBSTRING(aracno,1,1) IN ('O','R','F') AND SUBSTRING(aracno, 2, 3) LIKE '[0-9][0-9][0-9]' ),--a.	aracno :O/R/F harflerinden biri ile baþlayan ve toplam 4 karakterlik uzunluða sahip, birincil anahtar (R100, F281..)
    marka VARCHAR(10) CHECK(marka IN('OPEL','RENAULT','FORD')), --b.	marka : OPEL, RENAULT, FORD deðerlerinden biri
    model VARCHAR(10) , --c.	model : Max 10 karakterlik metin bilgisi
    trafikyil DATE DEFAULT '2009' CHECK(YEAR(trafikyil) BETWEEN 2000 AND 2009),--d.	trafikyil : 2000 ile 2009 arasý yýl bilgisi, default “2009”
    renk VARCHAR(10),--e.	renk : max 10 karakterlik metin bilgisi
    yakit VARCHAR(10) CHECK(yakit IN('BENZIN','DIZEL','LPG','KARMA')), --f.	yakit : BENZIN, DIZEL, LPG, KARMA deðerlerinden biri
    kilo DECIMAL(10,2) CHECK(kilo >0)--g.	kilo : Araclarýn kilo deðeri
)

-----------------------------------------------------------------

---B. Yukarýda oluþturulmuþ olan tablolar ile ilgili aþaðýda belirtilen yapýsal deðiþiklik iþlemlerini yapýnýz. 

--1.	OGRENCILER tablosuna “kangurup” alanýný ekleyiniz. (A+, A-, B+, B-, AB+, AB-, O+, O-)
ALTER TABLE OGRENCILER
ADD kangrup VARCHAR(3) CHECK((LEFT(kangrup,2) = 'AB' OR LEFT(kangrup,1) IN('0','A','B')) AND RIGHT(kangrup,1) IN('+','-') )
--2.	OGRENCILER tablosundaki “ograd” alanýnýn uzunluðunu 15 karakterlik hale getiriniz. 
ALTER TABLE OGRENCILER
ALTER COLUMN ograd VARCHAR(15)
--3.	OGRENCILER tablosuna “dogumyer” alanýný ekleyiniz. 
ALTER TABLE OGRENCILER
ADD dogumyer VARCHAR(15)
--4.	URUNLER tablosundaki “uruntaným” alanýnýn uzunluðunu 40 karakterlik hale getiriniz. 
ALTER TABLE URUNLER
ALTER COLUMN uruntanim VARCHAR(40)
--5.	URUNLER tablosundaki “kolisekli” alanýný siliniz. 
ALTER TABLE URUNLER
DROP CONSTRAINT CK__URUNLER__kolisek__6383C8BA

ALTER TABLE URUNLER
DROP COLUMN kolisekli 
--6.	URUNLER tablosuna “renk” ve “kilo” alanlarýný ekleyiniz. (kilo>0 olmalý)
ALTER TABLE URUNLER
ADD renk VARCHAR(20)

ALTER TABLE URUNLER
ADD kilo INT CHECK(kilo>0)
--7.	URUNLER tablosundaki “kilo” alanýný siliniz. 
ALTER TABLE URUNLER
DROP CONSTRAINT CK__URUNLER__kilo__6D0D32F4

ALTER TABLE URUNLER
DROP COLUMN kilo 
--8.	ARABALAR tablosundaki “aracno” alanýna “H” seçeneði de girilebilir hale getiriniz. 
ALTER TABLE ARABALAR
DROP CONSTRAINT CK__ARABALAR__aracno__66603565

ALTER TABLE ARABALAR
add constraint ck_aracno CHECK(SUBSTRING(aracno,1,1) IN ('O','R','F','H') AND SUBSTRING(aracno, 2, 3) LIKE '[0-9][0-9][0-9]' )
--9.	ARABALAR tablosundaki “marka” alanýna “HYUNDAI” seçeneðini de ekleyiniz. 
ALTER TABLE ARABALAR
DROP CONSTRAINT CK__ARABALAR__marka__6754599E

ALTER TABLE ARABALAR
add constraint ck_marka CHECK(marka IN('OPEL','RENAULT','FORD','HYUNDAI'))
--10.	ARABALAR tablosundaki kilo alanýný siliniz. 
ALTER TABLE ARABALAR
DROP CONSTRAINT CK__ARABALAR__kilo__6B24EA82

ALTER TABLE ARABALAR
DROP COLUMN kilo

-----------------------------------------------------------------------------------------------------------------
------C. Yukarýda oluþturulmuþ olan tablolara kayýt giriþi ile ilgili aþaðýda belirtilen iþlemleri yapýnýz. 

--1.	OGRENCILER tablosuna 3 adet tam dolu kayýt giriþi yapýnýz. (Ayrý insert’ler ile ve tek insert ile)
INSERT INTO OGRENCILER
VALUES
('Ali', 'Yilmaz', 'Ahmet Yilmaz', 'Ankara', '10A', '2008-05-12', 'FEN', 'A+', 'Ankara'),
('Ayse', 'Demir', 'Mehmet Demir', 'Istanbul', '11B', '2007-03-20', 'TM', '0-', 'Istanbul'),
('Can', 'Kaya', 'Hasan Kaya', 'Izmir', '12C', '2006-11-02', 'SOS', 'AB+', 'Izmir')

--2.	OGRENCILER tablosuna yeni 2 tam dolu kayýt giriþi yapýnýz. (Her seferinde herhangi 2 alana “null” atamasý yaparak)
INSERT INTO OGRENCILER
VALUES
('Zeynep', 'Kara', NULL, NULL, '12A', '2006-09-18', 'SOS', 'B+', 'Bursa'),
('Emre', 'Aydin', NULL, NULL, '10C', '2009-01-05', 'FEN', 'AB-', 'Eskisehir')
--3.	URUNLER tablosuna 3 adet tam dolu kayýt giriþi yapýnýz. 
INSERT INTO URUNLER
VALUES
('Kalem',  'Tukenmez kalem',        4.50, 0.10, 0.18, 'Mavi'),
('Defter', 'A4 cizgili defter',    18.00, 0.15, 0.18, 'Kirmizi'),
('Dosya',  'Plastik evrak dosyasi', 6.00, 0.12, 0.18, 'Seffaf')
--4.	URUNLER tablosuna yeni 2 tam dolu kayýt giriþi yapýnýz. (Her seferinde herhangi 2 alana “null” atamasý yaparak)
INSERT INTO URUNLER
VALUES
('Kalemlik', NULL, 12.00, 0.20, 0.18, NULL),
('Cetvel',   NULL, 5.00,  0.08, 0.18, NULL)
--5.	ARABALAR tablosuna 3 adet tam dolu kayýt giriþi yapýnýz. 
INSERT INTO ARABALAR
VALUES
('R101', 'RENAULT', 'CLIO',  '2008-01-01', 'BEYAZ',  'BENZIN'),
('F245', 'FORD',    'FOCUS', '2007-01-01', 'SIYAH',  'DIZEL'),
('O389', 'OPEL',    'ASTRA', '2009-01-01', 'GRI',    'LPG')
--6.	ARABALAR tablosuna yeni 2 tam dolu kayýt giriþi yapýnýz. (Her seferinde herhangi 2 alana “null” atamasý yaparak)
INSERT INTO ARABALAR
VALUES
('H112', 'HYUNDAI', NULL, '2006-01-01', NULL, 'BENZIN'),
('R330', 'RENAULT', NULL, '2005-01-01', NULL, 'DIZEL')
--7.	OGRENCILER tablosuna sadece “ograd” alanýna veri giriþi yapýnýz. 
INSERT INTO OGRENCILER (ograd)
VALUES ('Ali');
--8.	OGRENCILER tablosunda sadece “ograd” ve “dogumtar” alanlarýna veri giriþi yapýnýz. 
INSERT INTO OGRENCILER (ograd, dogumtar)
VALUES ('Ayse', '2008-01-01');

--9.	URUNLER tablosuna urunad’ý olarak “kalem” , kolisekli olarak “GRAM” giriþi yapýnýz. 
--INSERT INTO URUNLER (urunad, kolisekli)
--VALUES ('Kalem', 'GRAM');

--10.	URUNLER tablosuna urunno olarak “48”, urunad olarak “SANDALYE” giriþi yapýnýz. 
INSERT INTO URUNLER (urunad)
VALUES ( 'SANDALYE');

--11.	ARABALAR tablosuna sadece “marka” ve “model” alanlarýna veri giriþi yapýnýz. 
INSERT INTO ARABALAR (aracno,marka, model)
VALUES ('H101','FORD', 'FIESTA');

-----------------------------------------------------------------------------------------------------------
---------D. Yukarýda oluþturulmuþ olan tablolara girilmiþ olan verilere göre aþaðýdaki sorgulama iþlemlerini yapýnýz. 

--1.	OGRENCILER tablosundaki tüm verileri listeleyiniz. 
SELECT * FROM OGRENCILER
--2.	OGRENCILER tablosundaki 11B sýnýfýndaki öðrencilerin ad ve numaralarýný listeleyiniz. 
SELECT ogrno,ograd FROM OGRENCILER
WHERE sinif='11B'
--3.	OGRENCILER tablosundaki dogumyer’i “Bursa” olan öðrencileri listeleyiniz. 
SELECT * FROM OGRENCILER
WHERE dogumyer='Bursa'
--4.	OGRENCILER tablosundaki 11. sýnýf öðrencilerinin bilgilerini listeleyiniz. 
SELECT * FROM OGRENCILER
WHERE sinif LIKE '%11%'
--5.	OGRENCILER tablosundaki adý 5 harfli öðrencilerin adlarýný ve sýnýflarýný listeleyiniz. 
SELECT ograd,sinif FROM OGRENCILER
WHERE LEN(ograd)=5
--6.	OGRENCILER tablosundaki 12. sýnýf öðrencilerinden FEN alanýndaki öðrencilerin bilgilerini listeleyiniz.
SELECT * FROM OGRENCILER
WHERE sinif LIKE '12' AND alan='FEN'

--------------------------------------------------------------------------------------------------------------
--------E. Northwind veritabaný ile ilgili aþaðýda belirtilen sorgularý yapýnýz. 

--1.	PRODUCTS tablosundan productname alanýndaki verileri listeleyen sorguyu yapýnýz. 
USE Nortwind
SELECT productname FROM Products
--2.	PRODUCTS tablosundan ProductID, ProductName, UnitPrice alanlarýndkai verileri listeleyen sorguyu yapýnýz.
SELECT ProductID,ProductName,UnitPrice FROM PRODUCTS
--3.	PRODUCTS tablosundaki tüm alanlarý ve tüm verileri listeleyen sorguyu yapýnýz.
SELECT * FROM PRODUCTS
--4.	PRODUCTS tablosundaki Productname alanýndaki verileri, Productname alanýna göre artan þekilde sýralayarak listeleyen sorguyu yapýnýz. 
SELECT ProductName FROM PRODUCTS
ORDER BY ProductName ASC
--5.	PRODUCTS tablosundaki ProductName, UnitPrice alanlarýndaki verileri önce Unitprice sonra Productname alanlarýna göre artan þekilde sýralayarak listeleyen sorguyu yapýnýz.
SELECT ProductName,UnitPrice FROM PRODUCTS
ORDER BY UnitPrice ASC,ProductName ASC
--6.	PRODUCTS tablosundaki ProductID, ProductName, UnitPrice alanlarýndaki verileri ProductName, UnitPrice alanlarýna göre artan þekilde sýralama yapan sorguyu, sýralama bloðunu rakamsal olarak yazarak yapýnýz. 
SELECT PRODUCTID,ProductName,UnitPrice FROM PRODUCTS
ORDER BY 2 ASC,3 ASC
--7.	PRODUCTS tablosundaki ProductID, UnitPrice, ProductName alanlarýndaki verileri Unitprice alanýna göre azalan þekilde sýralayarak yapan sorguyu yapýnýz. 
SELECT PRODUCTID,UnitPrice,ProductName FROM PRODUCTS
ORDER BY UnitPrice DESC
--8.	PRODUCTS tablosundaki ProductID, UnitPrice, ProductName alanlarýndaki verileri Unitprice alanýna göre azalan, Productname alanýna göre artan þekilde sýralayan sorguyu yapýnýz. 
SELECT PRODUCTID,UnitPrice,ProductName FROM PRODUCTS
ORDER BY UnitPrice DESC,PRODUCTNAME ASC
--9.	PRODUCTS tablosundaki Unitprice deðeri 2,5 olan kayýtlarýn ProductName, UnitPrice alanlarýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT ProductName,UnitPrice FROM PRODUCTS
WHERE UnitPrice=2.5
--10.	PRODUCTS tablosundaki Unitprice deðeri 5’den küçük olan kayýtlarýn ProductName, UnitPrice alanlarýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT ProductName,UnitPrice FROM PRODUCTS
WHERE UnitPrice<5
--11.	PRODUCTS tablosundaki Unitprice deðeri 10 ve üzerinde olan kayýtlarýn ProductName, UnitPrice alanlarýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT ProductName,UnitPrice FROM PRODUCTS
WHERE UnitPrice>=10
--12.	PRODUCTS tablosundaki SupplierID deðeri 4 haricinde olan kayýtlarýn SupplierID, ProductName alanlarýndaki kayýtlarý listeleyen sorguyu yapýnýz. 
SELECT SupplierID, ProductName FROM PRODUCTS
WHERE SupplierID<>4
--13.	PRODUCTS tablosundaki kayýtlardan Productname alaný “Chang” haricinde olan kayýtlarýn Productname alanýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT ProductName FROM PRODUCTS
WHERE ProductName<>'Chang'
--14.	PRODUCTS tablosundaki kayýtlardan Unitprice alanýndaki deðeri 10 ile 20 arasýndaki  kayýtlarýn ProductName, UnitPrice alanlarýndaki verileri listeleyen sorguyu yapýnýz. (10 ve 20 dahil)
SELECT ProductName,UnitPrice FROM PRODUCTS
WHERE UnitPrice BETWEEN 10 AND 20
--15.	PRODUCTS tablosundaki kayýtlardan Productname alanýndaki deðerleri “Chang” ve “LongLife Tofu” arasýndaki kayýtlarýn Productname ve Unitprice alanlarýndaki verileri listeleyen sorguyu yapýnýz. (“Chang” ve “LongLife Tofu” dahil )
SELECT ProductName,UnitPrice FROM PRODUCTS
WHERE ProductName BETWEEN 'Chang' AND 'LongLife Tofu'
--16.	PRODUCTS tablosundaki kayýtlardan SupplierID deðeri 8 ve Unitprice deðeri 40’dan küçük olan kayýtlarýn SupplierID, ProductName, UnitPrice alanlarýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT SupplierID, ProductName,UnitPrice FROM PRODUCTS
WHERE SupplierID=8 AND UnitPrice<40
--17.	PRODUCTS tablosundaki kayýtlardan SupplierID deðeri 8 veya 10 olan kayýtlarýn SupplierID, ProductName, UnitPrice alanlarýdaki verileri listeleyen sorguyu yapýnýz. 
SELECT SupplierID, ProductName,UnitPrice FROM PRODUCTS
WHERE SupplierID=8 OR SupplierID=10 
--18.	PRODUCTS tablosundaki kayýtlardan SupplierID deðeri 8 veya 10 ve Unitprice deðeri 20 ve üzerinde olan kayýtlarýn  SupplierID, ProductName, UnitPrice alanlarýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT SupplierID, ProductName,UnitPrice FROM PRODUCTS
WHERE (SupplierID=8 OR SupplierID=10) AND UnitPrice>20
--19.	PRODUCTS tablosundaki kayýtlardan SupplierID deðer 8 veya 10 olan kayýtlarýn SupplierID, ProductName, UnitPrice alanlarýndaki verileri Productname alanýna göre artan þekilde sýralayarak listeleyen sorguyu yapýnýz. 
SELECT SupplierID, ProductName,UnitPrice FROM PRODUCTS
WHERE SupplierID=8 OR SupplierID=10 
ORDER BY ProductName ASC
--20.	PRODUCTS tablosundaki kayýtlardan SupplierID deðeri 8 olmayan kayýtlarýn SupplierID, ProductName alanlarýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT SupplierID, ProductName FROM PRODUCTS
WHERE SupplierID<>8 
--21.	PRODUCTS tablosundaki kayýtlardan Productname’i “R” harfi ile baþlayan kayýtlarýn Productname alanýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT  ProductName FROM PRODUCTS
WHERE ProductName LIKE 'R%'
--22.	PRODUCTS tablosundaki kayýtlardan Productname’in içerisinde “chef” geçen kayýtlarýn Productname alanýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT  ProductName FROM PRODUCTS
WHERE ProductName LIKE '%chef%'
--23.	PRODUCTS tablosundaki kayýtlardan Productname’i “S” harfi ile baþlayýp “s” harfi ile baþlayan kayýtlarýn Productname alanýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT  ProductName FROM PRODUCTS
WHERE ProductName LIKE 'S%s'
--24.	PRODUCTS tablosundaki kayýtlardan Productname alanýnda 4 karakterli veri bulunan ve ilk 3 karakteri “Tof” olan kayýtlarýn Productname alanýndaki verileri listeleyen sorguyu yapýnýz. 
SELECT  ProductName FROM PRODUCTS
WHERE ProductName  LIKE 'TOF_'
--25.	PRODUCTS tablosundaki kayýtlardan Productname alanýnda 5 karakterli veri bulunan ve 2. karakterden itibaren “kur” verisi olan kayýtlarýn Productname alanýndaki verileri listeleyen sorguyu yapýnýz.
SELECT  ProductName FROM PRODUCTS
WHERE ProductName  LIKE '_KUR_'


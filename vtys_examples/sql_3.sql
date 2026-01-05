CREATE DATABASE KUTUPHANE

/*
a.	Tel alanýndaki örnek yapý kontrolü (380-5142789)
b.	Web adresindeki örnek yapý kontrolü (www.pusula.com)
c.	Birim fiyatýn negatif olamamasý kontrolü
d.	Kitap ve yazar adlarýnýn ve müþteri ad/soyadlarýnýn harflerden oluþmasý kontrolü
e.	Ýl kodu alanýnýn pozitif sayýlardan oluþmasý
f.	Tarih alanýndaki verilerin sistem tarihinden büyük olamamasý, boþ geçilirse sistem tarihinin yazýlmasý
g.	Kategori alanýna sadece “Programlama, Grafik-Tasarým, Network, Genel, Veritabaný” verilerinin girilebilmesi
h.	Adet alanýnýn negatif olamamasý kontrolü
*/

CREATE TABLE ILLER(
IL_KODU INT IDENTITY PRIMARY KEY  CHECK (IL_KODU > 0),
IL_ADI VARCHAR(25),
)

CREATE TABLE YAYINEVLERI(
	YAYINEVI_NO INT IDENTITY(1,1) PRIMARY KEY,
	YAYINEVI_ADI VARCHAR(25),
	YETKILI VARCHAR(25),
	IL_KODU INT CHECK (IL_KODU > 0),
	TEL CHAR(11) CHECK(
		LEN(TEL)=11 AND SUBSTRING(TEL,4,1)='-' AND ISNUMERIC(REPLACE(TEL,'-',''))=1
	),
	WEB_ADRES VARCHAR(100) CHECK(
		LEFT(WEB_ADRES,4)='www.' AND RIGHT(WEB_ADRES,4)='.com' AND LEN(WEB_ADRES)>8),
	CONSTRAINT FK_IL_KODU FOREIGN KEY (IL_KODU) REFERENCES ILLER(IL_KODU)
)	


CREATE TABLE KITAPLAR(
	KITAP_NO INT IDENTITY(1,1) PRIMARY KEY,
	KITAP_ADI VARCHAR(100) CHECK (PATINDEX('%[^A-Za-z ]%', KITAP_ADI) = 0),
	YAZAR_ADI VARCHAR(50) CHECK (PATINDEX('%[^A-Za-z ]%', YAZAR_ADI) = 0),
	BIRIM_FIYAT DECIMAL(5,2) CHECK(BIRIM_FIYAT > 0),
	BASIM_YILI DATE ,
	KATEGORI VARCHAR(50) CHECK(KATEGORI IN('Programlama','Grafik-Tasarým','Network','Genel','Veritabaný')),
	YAYINEVI_NO INT,
	CONSTRAINT FK_YAYINEVI_NO FOREIGN KEY (YAYINEVI_NO) REFERENCES YAYINEVLERI(YAYINEVI_NO)
)

CREATE TABLE MUSTERILER(
	MUSTERI_NO INT IDENTITY PRIMARY KEY,
	AD VARCHAR(50)  CHECK (PATINDEX('%[^A-Za-z ]%', AD) = 0),
	SOYAD VARCHAR(50)  CHECK (PATINDEX('%[^A-Za-z ]%', SOYAD) = 0),
	IL_KODU INT CHECK (IL_KODU > 0),
	TEL VARCHAR(11) CHECK(
		LEN(TEL)=11 AND SUBSTRING(TEL,4,1)='-' AND ISNUMERIC(REPLACE(TEL,'-',''))=1
	),
	CONSTRAINT FK_IL_KODU_MUS FOREIGN KEY (IL_KODU) REFERENCES ILLER(IL_KODU)
)

CREATE TABLE SATISLAR(
	SAT_NO INT IDENTITY(1,1) PRIMARY KEY,
	TARIH DATE CHECK(TARIH <= GETDATE()) DEFAULT GETDATE(),
	MUSTERI_NO INT,
	KITAP_NO INT,
	ADET INT CHECK(ADET > 0 ),
	CONSTRAINT FK_SATIS_KITAP FOREIGN KEY (KITAP_NO) REFERENCES KITAPLAR(KITAP_NO),
	CONSTRAINT FK_SATIS_MUSTERI FOREIGN KEY(MUSTERI_NO) REFERENCES MUSTERILER(MUSTERI_NO)
)

/*2.	Oluþturulan her tabloya parçalý ve tam dolu kayýt giriþlerini yapan SQL ifadelerini yazýnýz. (Tekli ve çoklu kayýt giriþleri kullanarak)
a.	4 tane yayýnevi kaydý giriþi
b.	7 tane kitap kaydý giriþi
c.	10 tane satýþ kaydý giriþi
d.	5 tane il kaydý giriþi
e.	3 tane müþteri kaydý giriþi
*/

INSERT INTO ILLER (IL_ADI) VALUES
('Ankara'),
('Ýstanbul'),
('Ýzmir'),
('Bursa'),
('Bolu');

INSERT INTO YAYINEVLERI (YAYINEVI_ADI, YETKILI, IL_KODU, TEL, WEB_ADRES) VALUES
('Alfa Yayýnlarý', 'Ahmet Kaya', 1, '380-5142789', 'www.alfayayin.com'),
('Beta Yayýnlarý', 'Mehmet Demir', 2, '380-5142790', 'www.betayayin.com'),
('Gamma Yayýnlarý', 'Ayþe Yýlmaz', 3, '380-5142791', 'www.gammayayin.com'),
('Delta Yayýnlarý', 'Fatma Ak', 4, '380-5142792', 'www.deltayayin.com');

INSERT INTO KITAPLAR (KITAP_ADI, YAZAR_ADI, BIRIM_FIYAT, BASIM_YILI, KATEGORI, YAYINEVI_NO) VALUES
('Veritabani Sistemleri', 'Ali Veli', 250.50, '2020-01-01', 'Veritabaný', 1),
('Programlama Temelleri', 'Mehmet Can', 300.00, '2019-05-10', 'Programlama', 1),
('Network Guvenligi', 'Ayse Demir', 280.75, '2021-03-15', 'Network', 2),
('Grafik Tasarim', 'Fatma Kaya', 200.00, '2018-07-20', 'Grafik-Tasarým', 2);

INSERT INTO KITAPLAR (KITAP_ADI, YAZAR_ADI, BIRIM_FIYAT, BASIM_YILI, KATEGORI, YAYINEVI_NO) VALUES
('Genel Kultur', 'Kemal Arda', 150.00, '2017-09-01', 'Genel', 3),
('Ileri SQL', 'Ahmet Yilmaz', 320.00, '2022-02-02', 'Veritabaný', 3),
('Web Programlama', 'Can Aksoy', 275.00, '2021-11-11', 'Programlama', 4);

INSERT INTO MUSTERILER (AD, SOYAD, IL_KODU, TEL) VALUES
('Ahmet', 'Yildiz', 1, '380-5143001'),
('Ayse', 'Kara', 2, '380-5143002'),
('Mehmet', 'Demir', 3, '380-5143003');

INSERT INTO SATISLAR (MUSTERI_NO, KITAP_NO, ADET) VALUES
(1, 1, 2),
(1, 2, 1),
(2, 3, 1),
(2, 4, 3),
(3, 5, 1);

INSERT INTO SATISLAR (MUSTERI_NO, KITAP_NO, ADET) VALUES
(1, 6, 2),
(2, 7, 1),
(3, 1, 1),
(3, 2, 2),
(1, 3, 1);

---------------------------------------------------------------------------------------
---3.	Girilmiþ olan kayýtlar üzerinde aþaðýdaki güncellemeleri yapan SQL ifadelerini yazýnýz. 
--a.	Soyadý boþ býrakýlmýþ olan müþterilerin soyad’larýna ‘UNKNOWN’ yazdýrýlmasý
UPDATE MUSTERILER
SET SOYAD = 'UNKNOWN'
WHERE SOYAD IS NULL
--b.	Yayýnevi adlarýnýn ilk harfi büyük, diðer harfleri küçük olacak þekilde yazdýrýlmasý
UPDATE YAYINEVLERI
SET YAYINEVI_ADI = UPPER(LEFT(YAYINEVI_ADI,1))+ LOWER(SUBSTRING(YAYINEVI_ADI,2,LEN(YAYINEVI_ADI)-1))
--c.	Kitap isimlerinin tüm harfleri büyük olacak þekilde yazdýrýlmasý
UPDATE KITAPLAR
SET KITAP_ADI = UPPER(KITAP_ADI)
--d.	“Com” uzantýlý olan web sayfasý adreslerinin “org” uzantýlý hale çevrilmesi
ALTER TABLE YAYINEVLERI
DROP CONSTRAINT  CK__YAYINEVLE__WEB_A__4E88ABD4

UPDATE YAYINEVLERI
SET WEB_ADRES = REPLACE(WEB_ADRES,'com','org')
--e.	Ýsmi 5 harfli ve içinde “Þ” harfi geçen kayýtlarýn silinmesi
DELETE FROM MUSTERILER
WHERE LEN(AD)=5 AND AD LIKE '%Þ%'

--------------------------------------------------------------------------------------------------
---4.	Girilmiþ olan kayýtlar üzerinde aþaðýda belirtilen silme iþlemlerini yapan SQL ifadelerini yazýnýz.
--a.	Ýsmi 5 harfli ve içinde “Þ” harfi geçen kayýtlarýn silinmesi
DELETE FROM MUSTERILER
WHERE LEN(AD)=5 AND AD LIKE '%Þ%'
--b.	Kars ilinden olan müþterilerin silinmesi
DELETE FROM MUSTERILER
WHERE IL_KODU = (SELECT IL_KODU FROM ILLER WHERE IL_ADI='KARS')
--c.	“C#” kitabýný almýþ olan Ankara’lý müþterilere dair kayýtlarýn satýþlar tablosundan silinmesi
DELETE FROM SATISLAR
WHERE KITAP_NO = (SELECT KITAP_NO FROM KITAPLAR WHERE KITAP_ADI='C#') AND 
	MUSTERI_NO=(SELECT MUSTERI_NO FROM MUSTERILER WHERE IL_KODU=(SELECT IL_KODU FROM ILLER WHERE IL_ADI='ANKARA'))
--d.	Belirteceðiniz kiþinin, yetkili kiþisi olduðu yayýnevine ait olan kitaplara ait satýþ kayýtlarýnýn silinmesi
DELETE FROM SATISLAR
WHERE KITAP_NO IN (
    SELECT KITAP_NO
    FROM KITAPLAR
    WHERE YAYINEVI_NO = (
        SELECT YAYINEVI_NO
        FROM YAYINEVLERI
        WHERE YETKILI = 123
    )
)


-------------------------------------------------------------------------------------------------
----5.	Girilmiþ olan kayýtlara göre, aþaðýda istenilen listeleme iþlemlerini yapan SQL ifadelerini yapýnýz. (Çoklu tablo kullanýmý gereken þýklarý önce “alt sorgular” kullanarak, sonra da “Join” çeþitlerinden uygun olanlarý kullanarak yapýnýz.)
--a.	Kendi seçeceðiniz bir “kitap adýna” ait satýþ kayýtlarýný listeleyin
SELECT * FROM SATISLAR WHERE KITAP_NO = (SELECT KITAP_NO FROM KITAPLAR WHERE KITAP_ADI='VERITABANI SISTEMLERI')

SELECT * FROM SATISLAR SA
JOIN KITAPLAR K ON K.KITAP_NO=SA.KITAP_NO
WHERE KITAP_ADI='VERITABANI SISTEMLERI'
--b.	Kendi seçeceðiniz bir “müþteri adýna” dair satýþ kayýtlarýný listeleyin
SELECT * FROM SATISLAR WHERE MUSTERI_NO IN(SELECT MUSTERI_NO FROM MUSTERILER WHERE AD='AHMET')

SELECT * FROM SATISLAR SA
JOIN MUSTERILER M ON M.MUSTERI_NO=SA.MUSTERI_NO
WHERE AD='AHMET'
--c.	Kendi seçeceðiniz bir “kitap adýný” almýþ olan müþteri isimlerini listeleyin
SELECT AD FROM MUSTERILER WHERE MUSTERI_NO IN
	(SELECT MUSTERI_NO FROM SATISLAR WHERE KITAP_NO=
		(SELECT KITAP_NO FROM KITAPLAR WHERE KITAP_ADI='VERITABANI SISTEMLERI'))

SELECT AD FROM MUSTERILER M
JOIN SATISLAR S ON S.MUSTERI_NO=M.MUSTERI_NO
JOIN KITAPLAR K ON K.KITAP_NO=S.KITAP_NO
WHERE KITAP_ADI='VERITABANI SISTEMLERI'

--d.	Kendi seçeceðiniz bir yayýnevi adýna ait olan kitaplarý almýþ olan müþterilerin adlarýný listeleyin
SELECT AD FROM MUSTERILER WHERE MUSTERI_NO
	IN(SELECT MUSTERI_NO FROM SATISLAR WHERE KITAP_NO 
		IN(SELECT KITAP_NO FROM KITAPLAR WHERE YAYINEVI_NO=
			(SELECT YAYINEVI_NO FROM YAYINEVLERI WHERE YAYINEVI_ADI='Alfa yayinlari')))

SELECT DISTINCT AD FROM MUSTERILER M
JOIN SATISLAR S ON S.MUSTERI_NO=M.MUSTERI_NO
JOIN KITAPLAR K ON K.KITAP_NO=S.KITAP_NO
JOIN YAYINEVLERI Y ON Y.YAYINEVI_NO=K.YAYINEVI_NO
WHERE YAYINEVI_ADI='Alfa yayinlari'

--e.	Birim fiyatý, belirteceðiniz rakamdan daha fazla olan kitaplara ait kaç satýþ kaydý olduðunu listeleyin
SELECT 
    (SELECT KITAP_ADI 
     FROM KITAPLAR K 
     WHERE K.KITAP_NO = S.KITAP_NO) AS KITAP_ADI,
    COUNT(S.SAT_NO) AS SATIS_ADEDI
FROM SATISLAR S
WHERE S.KITAP_NO IN (
    SELECT KITAP_NO
    FROM KITAPLAR
    WHERE BIRIM_FIYAT > 200
)
GROUP BY S.KITAP_NO


SELECT COUNT(*) AS SATIS_ADEDI
FROM SATISLAR
WHERE MUSTERI_NO IN (
    SELECT MUSTERI_NO
    FROM MUSTERILER
    WHERE IL_KODU = (
        SELECT IL_KODU FROM ILLER WHERE IL_ADI = 'Ankara'
    )
)
AND KITAP_NO IN (
    SELECT KITAP_NO
    FROM KITAPLAR
    WHERE KATEGORI = 'Programlama'
);

SELECT COUNT(*) AS SATIS_ADEDI
FROM SATISLAR S
JOIN MUSTERILER M ON M.MUSTERI_NO = S.MUSTERI_NO
JOIN ILLER I ON I.IL_KODU = M.IL_KODU
JOIN KITAPLAR K ON K.KITAP_NO = S.KITAP_NO
WHERE I.IL_ADI = 'Ankara'
  AND K.KATEGORI = 'Programlama';


--g.	Hiç kitabý satýlmayan yayýnevi varsa, adýný listeleyin
SELECT YAYINEVI_ADI
FROM YAYINEVLERI
WHERE YAYINEVI_NO NOT IN (
    SELECT K.YAYINEVI_NO
    FROM KITAPLAR K
    WHERE K.KITAP_NO IN (
        SELECT KITAP_NO
        FROM SATISLAR
    )
)

SELECT Y.YAYINEVI_ADI
FROM YAYINEVLERI Y
LEFT JOIN KITAPLAR K ON K.YAYINEVI_NO = Y.YAYINEVI_NO
LEFT JOIN SATISLAR S ON S.KITAP_NO = K.KITAP_NO
WHERE S.SAT_NO IS NULL

--1.	Aþaðýdaki alanlarý ve özellikleri içerecek olan PERSONEL isimli tabloyu oluþturunuz
CREATE TABLE PERSONEL(
	Perno INT IDENTITY(1,1) PRIMARY KEY, --a.	Perno: 1’den itibaren 1’er artan sayý
	Isim VARCHAR(15) CHECK(LEN(Isim)>=3),  --b.	Ýsim: En az 3 harf, en fazla 15 harflik metin
	Soyad VARCHAR(15) CHECK(LEN(soyad)>=2),   --c.	Soyad: en az 2 harf, en fazla 15 karakterlik isim
	Dept CHAR(3) CHECK(dept IN('MUH','SAT','SER','NAK','ARG')), --d.	Dept: MUH / SAT / SER / NAK / ARG bölümlerinden herhangi birisi
	UCRET MONEY CHECK(UCRET>=0 AND UCRET <=10000), --e.	Ucret: 0 ile 10000 arasý parasal deðerler
    BASLAMATARIH DATE CHECK(BASLAMATARIH BETWEEN '01-01-2000' AND GETDATE()),--f.	Baslamatarih: 01.01.2000 ile sistem tarihi arasý deðerler
	UNVAN VARCHAR(10) CHECK(UNVAN IN('MUDUR','SEF','MEMUR','ELEMAN'))--g.	Unvan: MUDUR/SEF/MEMUR/ELEMAN deðerlerinden birisi
)


-------------------------------------------------------------------------------------
---2.	PERSONEL tablosunda aþaðýda belirtilen yapýsal deðiþiklikleri yapýnýz.
--a.	Ýsim alanýný 20 karakterlik hale getiriniz
ALTER TABLE PERSONEL
ALTER COLUMN Isim VARCHAR(20)
--b.	“Memleket” adýnda 15 karakterlik bir alan ve “ogrenim_durumu” olarak tanýmlý deðerlerden birini kabul eden (Ýlköðretim / Lise / Önlisans / Lisans / Lisansüstü) bir alan ekleyiniz.
ALTER TABLE PERSONEL
ADD MEMLEKET VARCHAR(15)

ALTER TABLE PERSONEL
ADD OGRENIM_DURUMU VARCHAR(15) CHECK(OGRENIM_DURUMU IN('Ýlköðretim','Lise','Önlisans','Lisans','Lisansüstü'))
--c.	Boy alanýný ekleyiniz. (>0 olmalý)
ALTER TABLE PERSONEL
ADD BOY INT CONSTRAINT CK_BOY CHECK(BOY>0)
--d.	Boy alanýný siliniz
ALTER TABLE PERSONEL
DROP CONSTRAINT CK_BOY

ALTER TABLE PERSONEL
DROP COLUMN BOY


--------------------------------------------------------------
------3.	PERSONEL tablosuna kayýt giriþlerini yapacak olan iþlemleri yapýnýz

--a.	3 tane ayrý ayrý tam dolu kayýt giriþi
INSERT INTO PERSONEL
VALUES
('Ahmet', 'Yilmaz', 'MUH', 4500, '2015-03-12', 'MEMUR', 'Ankara', 'Lisans')

INSERT INTO PERSONEL
VALUES
('Ayse', 'Demir', 'SAT', 5200, '2018-07-01', 'SEF', 'Izmir', 'Lisans')

INSERT INTO PERSONEL
VALUES
('Mehmet', 'Kaya', 'SER', 3800, '2020-01-15', 'ELEMAN', 'Bursa', 'Lise')
--b.	1 seferde 2 tam dolu kayýt giriþi
INSERT INTO PERSONEL
VALUES
('Fatma', 'Celik', 'NAK', 6000, '2016-05-20', 'SEF', 'Konya', 'Önlisans'),
('Ali', 'Aydin', 'ARG', 7500, '2014-09-10', 'MUDUR', 'Istanbul', 'Lisansüstü')
--c.	Her seferde sýrasýyla 1, 2,3 ve 4 alana kayýt giren 4 adet parçalý kayýt giriþi
INSERT INTO PERSONEL (Isim)
VALUES ('Can')
INSERT INTO PERSONEL (Isim, Soyad)
VALUES ('Ece', 'Arslan')
INSERT INTO PERSONEL (Isim, Soyad, Dept)
VALUES ('Burak', 'Kilic', 'SAT')
INSERT INTO PERSONEL (Isim, Soyad, Dept, UCRET)
VALUES ('Zeynep', 'Sari', 'MUH', 4000)


-------------------------------------------------------------------------------------
------4.	PERSONEL tablosundaki veriler üzerinde deðiþik yapan aþaðýdaki iþlemleri yapýnýz.
--a.	Tüm personele %15 zam yapýnýz.
UPDATE PERSONEL
SET UCRET=UCRET*1.15
--b.	5 yýl ve üzerinde çalýþmakta olan personele %10 bir zam daha yapýnýz
UPDATE PERSONEL
SET UCRET=UCRET*1.10
WHERE DATEDIFF(YEAR,BASLAMATARIH,GETDATE())>=5
--c.	SAT bölümündeki en kýdemli personeli, SER bölümüne MUDUR olarak atayýnýz. 
UPDATE PERSONEL
SET Dept='SER',UNVAN='MUDUR'
WHERE Perno =(SELECT TOP 1 Perno FROM PERSONEL WHERE Dept='SAT' ORDER BY BASLAMATARIH ASC)
--d.	SER bölümündeki iþe en son giren kiþiyi tablodan siliniz.
DELETE FROM PERSONEL
WHERE Perno =(SELECT TOP 1 Perno FROM PERSONEL WHERE Dept='SER' ORDER BY BASLAMATARIH DESC)
--e.	Dept alaný NULL olanlarý NAK bölümüne ELEMAN olarak atayýnýz.  
UPDATE PERSONEL
SET Dept='NAK',UNVAN='ELEMAN'
WHERE Perno IN(SELECT  Perno FROM PERSONEL WHERE Dept IS NULL )


------------------------------------------------------------------------
--5.	PERSONEL tablosundan aþaðýdaki þartlara uyan kayýtlarý listeleyiniz. 
--a.	Adý 3 harfli personelleri gösteriniz. 
SELECT * FROM PERSONEL
WHERE LEN(ISIM)=3
--b.	Soyadý 5 harfli ve içinde “e” geçen personelleri gösteriniz. 
SELECT * FROM PERSONEL
WHERE LEN(SOYAD)=5 AND SOYAD LIKE '%E%'
--c.	SAT bölümünde kaç kiþi çalýþmaktadýr?
SELECT COUNT(PERNO) FROM PERSONEL
WHERE DEPT='SAT'
--d.	Her bölümde kaçar kiþi çalýþmaktadýr?
SELECT DEPT,COUNT(PERNO) FROM PERSONEL
GROUP BY  DEPT
--e.	MUH bölümü çalýþanlarýnýn ücret ortalamasý kaçtýr? 
SELECT AVG(UCRET) FROM PERSONEL
WHERE DEPT='MUH'
--f.	Her bölüm için ortalama ücretleri gösteriniz. 
SELECT DEPT,AVG(UCRET) FROM PERSONEL
GROUP BY DEPT
--g.	ARG bölümündeki en kýdemli personelin adýný gösteriniz. 
SELECT TOP 1 * FROM PERSONEL
WHERE DEPT='ARG'
ORDER BY BASLAMATARIH ASC
--h.	Her unvan türünden kaçar kiþi çalýþmaktadýr?
SELECT UNVAN,COUNT(PERNO) FROM PERSONEL
GROUP BY UNVAN
--i.	Her unvan türünün ücretleri ortalamalarýný gösteriniz. 
SELECT UNVAN,AVG(UCRET) FROM PERSONEL
GROUP BY UNVAN
--j.	MUH bölümündeki AYSE’den daha fazla ücret alan personellerin bilgilerini gösteriniz. 
SELECT * FROM PERSONEL
WHERE UCRET > (SELECT UCRET FROM PERSONEL WHERE ISIM='AYSE' ) AND DEPT='MUH'
--k.	SAT bölümündeki AHMET’dan daha kýdemli olan personellerin isim, bölüm ve ünvanlarýný gösteriniz. 
SELECT ISIM,DEPT,UNVAN FROM PERSONEL
WHERE BASLAMATARIH < (SELECT BASLAMATARIH FROM PERSONEL WHERE ISIM='AHMET') AND DEPT='SAT'
--m.	Ýþyerindeki farklý departman isimlerini listeleyiniz. 
SELECT DISTINCT DEPT FROM PERSONEL
--n.	Ýþyerindeki farklý ünvan isimlerini listeleyiniz. 
SELECT DISTINCT UNVAN FROM PERSONEL
--o.	MUH bölümü ücret ortalamasý ile ARG bölümü ücret ortalamasý farkýnýn ne kadar olduðunu gösteriniz. 
SELECT 
ABS(
    (SELECT AVG(UCRET) FROM PERSONEL WHERE Dept = 'MUH') -
    (SELECT AVG(UCRET) FROM PERSONEL WHERE Dept = 'ARG')
) AS FARK


--p.	En çok ücret alan kiþi / kiþilerin adlarýný gösteriniz. 
SELECT ISIM FROM PERSONEL WHERE UCRET=(SELECT MAX(UCRET) FROM PERSONEL)
--q.	En çok ücret alan ilk 3 kiþiyi gösteriniz. 
SELECT TOP 3 ISIM FROM PERSONEL ORDER BY UCRET DESC
--r.	En az ücret alan kiþi/kiþileri gösteriniz. 
SELECT ISIM FROM PERSONEL ORDER BY UCRET ASC
--s.	En az ücret alan ilk 3 kiþinin adlarýný gösteriniz. 
SELECT TOP 3 ISIM FROM PERSONEL ORDER BY UCRET DESC

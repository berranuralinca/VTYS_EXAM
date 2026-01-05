--1️.tblEvent tablosunda EventName alanında “Hiroshima” geçen olayın yaşandığı ülkenin
--ContinentName bilgisini, JOIN kullanmadan alt sorgu (subquery) ile getiren SQL kodunu yazınız.

SELECT ContinentName
FROM tblContinent
WHERE ContinentID=(
					SELECT ContinentID
					FROM tblCountry
					WHERE CountryID=(
										SELECT CountryID 
										FROM tblEvent
										WHERE EventName LIKE 'Hiroshima'
									)
				   )

---2️. Her kıtada (ContinentName) kaç tane ülke bulunduğunu, 
--sonucu resimdeki gibi ülke sayısına göre azalan şekilde listeleyen SQL sorgusunu yazınız.

SELECT 
    CO.ContinentName,
    COUNT(C.CountryID) AS UlkeSayisi
FROM tblContinent CO
JOIN tblCountry C ON C.ContinentID = CO.ContinentID
GROUP BY ContinentName
ORDER BY UlkeSayisi DESC


-- 3.tblCountry tablosunda yer alan ülkelerden kıta adında 
--“r” harfi geçen kıtalarda bulunan ülkelerin isimlerinin sonuna “*” ekleyerek güncelleyen** SQL sorgusunu yazınız.

UPDATE C
SET COUNTRYNAME=COUNTRYNAME+'*'
FROM tblCountry C
JOIN tblContinent CO ON CO.ContinentID=C.ContinentID
WHERE ContinentName LIKE '%r%'

--4️.Kıta ismini dışarıdan parametre olarak alan ve girilen kıtadaki ülkelerin isimlerinin 
--ilk 3 harfini listeleyen SP_KitaUlkeleri adlı stored procedure’ü ve örnek çalıştırma satırını yazınız.

GO
CREATE PROC SP_KitaUlkeleri
    @KitaAdi VARCHAR(50)
AS
BEGIN
    SELECT LEFT(CountryName, 3) AS UlkeKodu
    FROM tblCountry
    WHERE ContinentID = (
        SELECT ContinentID
        FROM tblContinent
        WHERE ContinentName = @KitaAdi
    )
END
GO

EXEC SP_KitaUlkeleri 'Europe'

--5️tblEvent tablosunda Asia kıtasındaki ülkelere ait, 
--içinde bulunduğumuz haftayla aynı haftada geçmişte gerçekleşmiş “War and conflict” türü olayların
--EventName sonuçlarını, BuHaftaninOlaylari isimli bir tabloya ekleyen SQL kodunu yazınız
--(hafta hesaplamasında DATEPART kullanılacaktır, CREATE TABLE yazmayınız).

--VAROLAN TABLOYA
INSERT INTO BUHAFTANINOLAYLARI(EVENTNAME)
SELECT EventName
FROM tblEvent E
JOIN tblCountry C ON C.CountryID = E.CountryID
JOIN tblContinent CO ON CO.ContinentID = C.ContinentID
JOIN tblCategory CA ON CA.CategoryID = E.CategoryID
WHERE 
    ContinentName = 'Asia'
    AND CategoryName = 'War and conflict'
    AND DATEPART(WEEK, E.EventDate) = DATEPART(WEEK, GETDATE())
    AND E.EventDate < GETDATE()

--YENI TABLOYA
SELECT EventName
INTO BUHAFTANINOLAYLARI
FROM tblEvent E
JOIN tblCountry C ON C.CountryID = E.CountryID
JOIN tblContinent CO ON CO.ContinentID = C.ContinentID
JOIN tblCategory CA ON CA.CategoryID = E.CategoryID
WHERE 
    ContinentName = 'Asia'
    AND CategoryName = 'War and conflict'
    AND DATEPART(WEEK, E.EventDate) = DATEPART(WEEK, GETDATE())
    AND E.EventDate < GETDATE()


--6.tblCountry tablosuna yapılan INSERT, DELETE ve UPDATE işlemlerini loglayan, 
--kayıtları tblRecordChanges tablosuna ekleyen trChanges adlı trigger’ı yazınız;
--INSERT için “Inserted”, DELETE için “Deleted”, UPDATE için önce “Previous Name” sonra
--“Updated Name” olacak şekilde, işlem zamanı sistem tarih/saatinden alınarak kayıt edilecektir.

GO
CREATE TRIGGER trChanges
ON tblCountry
AFTER INSERT, DELETE, UPDATE
AS
BEGIN
    -- INSERT
    INSERT INTO tblRecordChanges (CountryName, Change, Date)
    SELECT CountryName, 'Inserted', GETDATE()
    FROM INSERTED
    WHERE CountryID NOT IN (SELECT CountryID FROM DELETED)

    -- DELETE
    INSERT INTO tblRecordChanges (CountryName, Change, Date)
    SELECT CountryName, 'Deleted', GETDATE()
    FROM DELETED
    WHERE CountryID NOT IN (SELECT CountryID FROM INSERTED)

    -- UPDATE (ÖNCE)
    INSERT INTO tblRecordChanges (CountryName, Change, Date)
    SELECT CountryName, 'Previous Name', GETDATE()
    FROM DELETED

    -- UPDATE (SONRA)
    INSERT INTO tblRecordChanges (CountryName, Change, Date)
    SELECT CountryName, 'Updated Name', GETDATE()
    FROM INSERTED
END
GO

DISABLE TRIGGER TR_ULKELER_SAYISI ON tblCountry

INSERT INTO tblCountry (CountryName, ContinentID)
VALUES ('TestCountry', 1)

DELETE FROM tblCountry
WHERE CountryName = 'TestCountry'

UPDATE tblCountry
SET CountryName = 'UpdatedCountry'
WHERE CountryName = 'TestCountry'
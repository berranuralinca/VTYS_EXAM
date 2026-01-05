--1.tblEvent tablosuna yeni olay girildiðinde Olayýn girildiði ülkeye ait tüm olaylarý listeleyen Trigger adý: TR_UlkeninOlaylariniListele Çýktý sütun adlarý Türkçe

GO
CREATE TRIGGER TR_UlkeninOlaylariniListele
ON tblEvent
AFTER INSERT
AS
BEGIN
    SELECT 
        EventName     AS OlayAdi,
        EventDate     AS OlayTarihi,
        CountryName   AS UlkeAdi,
        CategoryName AS OlayKategorisi
    FROM tblEvent E
    JOIN tblCountry C ON C.CountryID = E.CountryID
    JOIN tblCategory CA ON CA.CategoryID = E.CategoryID
    WHERE E.CountryID IN (SELECT CountryID FROM INSERTED)
END
GO

INSERT INTO tblEvent VALUES ('Yeni Olay','DETAY', '1910-01-01', 2, 2)

--2.sistem tarihine göre ayný hafta içinde geçmiþte gerçekleþmiþ olaylarý detaylý listeleyen SP_TarihteBuHafta adlý stored procedure’ü yazýnýz.

GO
CREATE PROC SP_TarihteBuHafta
AS
BEGIN
    SELECT 
        EventID,
        EventName,
        EventDetails,
        EventDate,
        ContinentName,
        CountryName,
        CategoryName
    FROM tblEvent E
    JOIN tblCountry C ON C.CountryID = E.CountryID
    JOIN tblContinent CO ON CO.ContinentID=C.ContinentID
    JOIN tblCategory CA ON CA.CategoryID = E.CategoryID
    WHERE 
        DATEPART(WEEK, E.EventDate) = DATEPART(WEEK, GETDATE())
        AND E.EventDate < GETDATE()
END
GO

EXEC SP_TarihteBuHafta


--3.tblEvent tablosundaki kayýtlarý kullanarak Avrupa kýtasýndaki ülkelerden en az iki adet “War and conflict” türü olayý 
--bulunan ülkelerin ülke adý ve olay sayýsýný, 
--olay sayýsýna göre azalan þekilde listeleyen SQL sorgusunu yazýnýz.

SELECT 
    CountryName AS UlkeAdi,
    COUNT(EventID) AS OlaySayisi
FROM tblEvent E
JOIN tblCountry C ON C.CountryID = E.CountryID
JOIN tblContinent CO ON CO.ContinentID = C.ContinentID
JOIN tblCategory CA ON CA.CategoryID = E.CategoryID
WHERE 
    ContinentName = 'Europe'
    AND CategoryName = 'War and conflict'
GROUP BY CountryName
HAVING COUNT(EventID) >= 2
ORDER BY COUNT(EVENTID) DESC


--4.tblEvent tablosunda, United States ülkesine ait ve Mayýs (May) ayýnda gerçekleþmiþ 
--olaylarýn tarihlerini (EventDate) fonksiyon kullanarak 1 gün geriye alan UPDATE sorgusunu yazýnýz.

UPDATE E
SET EventDate=DATEADD(DAY,-1,EVENTDATE)
FROM tblEvent E
JOIN tblCountry C ON C.CountryID=E.CountryID
WHERE CountryName='United States' AND DATENAME(MONTH,EventDate)='May'
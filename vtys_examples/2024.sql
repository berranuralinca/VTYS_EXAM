-----WORLD EVENTS

--1.tblcountry tablosuna ulke girildiðinde hangý kýtada kaçar tane ulke var trulkelersayisi trýggerý olusturun.

USE WorldEvents

GO

CREATE TRIGGER TR_ULKELER_SAYISI
ON tblCountry
AFTER INSERT
AS
BEGIN
    SELECT 
        CO.ContinentName AS KITA_ADI,
        COUNT(C.CountryID) AS KITADAKI_ULKE_SAYISI
    FROM tblCountry C
    JOIN tblContinent CO ON CO.ContinentID = C.ContinentID
    GROUP BY CO.ContinentName
END
GO

INSERT INTO tblCountry VALUES('YENIULKE',2)

INSERT INTO tblCountry VALUES('YENIULKE2',2)


--2.ULKE ADINI PARAMETRE ALAN VE YOKSA DEFAULT='CHINA' ALAN,ULKE ADINA GORE OZEL OLAY SAYISINI VEREN STORE PROCEDURE

GO
CREATE PROC SP_ULKEOLAYSAYISI(@ULKEADI VARCHAR(20)='China')
AS
BEGIN
    SELECT CountryName,COUNT(EVENTID) OLAYSAYISI
    FROM tblCountry C
    JOIN tblEvent E ON E.CountryID=C.CountryID
    WHERE CountryName=@ULKEADI
    GROUP BY CountryName
END

GO
CREATE PROC SP_ULKEOLAYSAYISI3(@ULKEADI VARCHAR(20)='China')
AS
BEGIN
    SELECT CountryName,COUNT(EVENTID) OLAYSAYISI
    FROM tblCountry C
    LEFT JOIN tblEvent E ON E.CountryID=C.CountryID
    WHERE CountryName=@ULKEADI
    GROUP BY CountryName
END

EXEC SP_ULKEOLAYSAYISI3 'France'

--3.dünya uzerýnde farklý ulkelerde bulunan éwar and conflýct " turu olaylarý ulke adýna gore ARTAN

SELECT EVENTNAME,CATEGORYNAME,COUNTRYNAME
FROM tblEvent E
JOIN tblCategory CA ON CA.CategoryID=E.CategoryID
JOIN tblCountry C ON C.CountryID=E.CountryID
WHERE CategoryName='War and conflict'
ORDER BY CountryName ASC


---4. ALMANYADA KASIM AYINDA VAR OLAN OLAYLARIN OLAY TARIHLERINI 1 ER GUN ILERIYE ALACAK SEKILDE GUNCELLEYEN SQL KODU

UPDATE E
SET EventDate=DATEADD(DAY,1,EVENTDATE)
FROM tblEvent E
JOIN TBLCOUNTRY CO ON CO.COUNTRYID=E.COUNTRYID
WHERE COUNTRYNAME='Germany' AND DATENAME(MONTH,EVENTDATE)='NOVEMBER'
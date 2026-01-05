--- WORLD EVENTS SORULAR

-- 1.asya kýtasýndaki olaylar
--JOIN

SELECT EventName,EventDate
FROM tblEvent E 
JOIN tblCountry C ON C.CountryID=E.CountryID
JOIN tblContinent CO ON CO.ContinentID=C.ContinentID
WHERE ContinentName='Asia'


--ALT SORGU
SELECT EventName,EventDate FROM tblEvent 
WHERE CountryID IN(
	SELECT CountryID FROM tblCountry 
	WHERE ContinentID=(
		SELECT ContinentID FROM tblContinent 
		WHERE ContinentName='Asia'
	)
)


---2.geçmiþte bugün gerçekleþen sportif olaylarIN ADI  ve ülkeleri

--JOIN
SELECT EVENTNAME,COUNTRYNAME
FROM tblEvent E
JOIN tblCategory CA ON CA.CategoryID=E.CategoryID
JOIN tblCountry C ON C.CountryID=E.CountryID
WHERE DAY(GETDATE())=DAY(EventDate) AND MONTH(GETDATE())=MONTH(EventDate) AND CategoryName='Sports'


--ALT SORGU
SELECT 
    EventName,
    (SELECT CountryName 
     FROM tblCountry 
     WHERE CountryID = E.CountryID) AS CountryName
FROM tblEvent E
WHERE 
    DAY(GETDATE()) = DAY(EventDate)
    AND MONTH(GETDATE()) = MONTH(EventDate)
    AND CategoryID = (
        SELECT CategoryID 
        FROM tblCategory 
        WHERE CategoryName = 'Sports'
    )



---3.ULKELERDEKI OLAY SAYISI
--JOIN
SELECT CountryName,COUNT(EVENTID) AS OLAY_SAYISI
FROM tblCountry C
JOIN tblEvent E ON E.CountryID=C.CountryID
GROUP BY CountryName

--ALT SORGU
SELECT 
    CountryName,
    (
        SELECT COUNT(*)
        FROM tblEvent E
        WHERE E.CountryID = C.CountryID
    ) AS OLAY_SAYISI
FROM tblCountry C
ORDER BY CountryName ASC

---4.EN COK OLAY SAYISINA SAHÝP KITALAR
--JOIN
SELECT ContinentName,COUNT(EVENTID) AS OLAY_SAYISI
FROM tblContinent CO
JOIN tblCountry C ON C.ContinentID=CO.ContinentID
JOIN tblEvent E ON E.CountryID=C.CountryID
GROUP BY ContinentName

--ALT SORGU
SELECT 
    ContinentName,
    (
        SELECT COUNT(*)
        FROM tblEvent E
        WHERE E.CountryID IN (
            SELECT CountryID FROM tblCountry C
            WHERE C.ContinentID=CO.ContinentID
        )
    ) AS OLAY_SAYISI
FROM tblContinent CO
ORDER BY ContinentName ASC
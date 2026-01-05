CREATE TABLE tbsiparis (
    ROWID INT IDENTITY PRIMARY KEY,
    faturano INT ,
    tarih DATE NOT NULL,
    urunad VARCHAR(100) NOT NULL,
    adet TINYINT NOT NULL
)

go
CREATE TRIGGER siparisgeldi
ON tbsiparis
AFTER INSERT
AS
BEGIN
    SELECT 
        CAST(faturano AS varchar(10)) + 
        ' numaralý fatura ile ' +
        CAST(tarih AS varchar(20)) +
        ' tarihinde ' +
        CAST(adet AS varchar(5)) +
        ' adet ' +
        urunad +
        ' sipariþ edilmiþtir.'
    FROM inserted
END

insert tbsiparis values (3,'2014-11-28'
,'defter',1),(3,'2014-11-28'
,'KALEM',1)

go
ALTER TRIGGER trSiparisSil
ON tbSiparis
FOR DELETE
AS
BEGIN
       DECLARE @sipno int
       SELECT @sipno=deleted.faturano FROM deleted
       PRINT cast(@sipno as varchar(10))+' silinmiþtir.'
       SELECT * FROM DELETED
END

DELETE FROM tbsiparis WHERE faturano=3

-------------------------------------------------------
-- TABLO OLUSTURUN
CREATE TABLE TBSIPARIS2(
    FATURANO INT PRIMARY KEY NOT NULL,
    TARIH DATE ,
    URUNAD VARCHAR(100) ,
    ADET TINYINT ,
)


-- YENI BIR KAYIT EKLENDÝÐÝNDE BILGILENDIREN TRIGGER
GO
CREATE TRIGGER SIPARIS_AL
ON tbsiparis2
FOR INSERT
AS
    PRINT('YENI BIR SIPARIS GELDI.')

--KAYIT EKLE
INSERT INTO tbsiparis2 VALUES(1,'04-04-2026','DEFTER',1)


--EKLENEN KAYITIN TÜM BÝLGÝLERÝNÝ YENI TABLOYA INSERT EDEN
--GO
--CREATE TRIGGER KARGOYA_EKLE
--ON TBSIPARIS2
--FOR INSERT
--AS
--BEGIN 
--    SELECT * INTO TBKARGOLISTESI FROM INSERTED
--END

--GOSTERSIN DE
--GO
--ALTER TRIGGER KARGOYA_EKLE
--ON TBSIPARIS2
--AFTER INSERT
--AS
--BEGIN
--    IF OBJECT_ID('dbo.TBKARGOLISTESI', 'U') IS NULL
--    BEGIN
--        SELECT *
--        INTO TBKARGOLISTESI
--        FROM INSERTED
--    END
--    ELSE
--    BEGIN
--        INSERT INTO TBKARGOLISTESI
--        SELECT *
--        FROM INSERTED
--    END
--    SELECT * FROM TBKARGOLISTESI
--END

--KAYIT EKLE
INSERT INTO tbsiparis2 VALUES(6,'04-04-2026','KALEM',1),(5,'04-04-2026','KALEM',1)


--F.NO UZERINDEN ADET DEGERINI GUNCELLEYEN
ALTER TRIGGER ADET_GUNCELLE
ON TBSIPARIS2
AFTER UPDATE
AS
BEGIN
DECLARE @FATURANO INT,@DATE DATE,@ESKI_ADET INT,@YENI_ADET INT
    SELECT 
        @FATURANO=I.FATURANO,
        @ESKI_ADET=D.ADET ,
        @YENI_ADET=I.ADET ,
        @DATE=I.TARIH
    FROM INSERTED I
    JOIN DELETED D
        ON I.FATURANO = D.FATURANO
    WHERE I.ADET <> D.ADET
    PRINT CAST(@FATURANO AS VARCHAR(10))+'faturanolu kayýt'+CAST(@DATE AS VARCHAR(20))+'tarihte deðiþtirilmiþtir'
END

UPDATE tbsiparis2
SET ADET=3 WHERE faturano=3

--ÜÇ DURUM ÝÇÝN
GO
CREATE TRIGGER TBSIPARIS2_IUD
ON TBSIPARIS2
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    -- INSERT
    IF EXISTS (SELECT * FROM INSERTED)
       AND NOT EXISTS (SELECT * FROM DELETED)
    BEGIN
        PRINT 'INSERT islemi calisti'
    END

    -- DELETE
    IF EXISTS (SELECT * FROM DELETED)
       AND NOT EXISTS (SELECT * FROM INSERTED)
    BEGIN
        PRINT 'DELETE islemi calisti'
    END

    -- UPDATE
    IF EXISTS (SELECT * FROM INSERTED)
       AND EXISTS (SELECT * FROM DELETED)
    BEGIN
        PRINT 'UPDATE islemi calisti'
    END
END

--DISABLE OLMAZSA DÝÐERÝ ÇALIÞIYOR
ALTER TABLE TBSIPARIS2
DISABLE TRIGGER KARGOYA_EKLE

INSERT INTO tbsiparis2 VALUES(7,'04-04-2026','KITAP',1),(8,'04-04-2026','SILGI',1)
UPDATE tbsiparis2
SET ADET=3 WHERE faturano=7
DELETE FROM tbsiparis2 WHERE faturano IN(7,8)



CREATE TABLE tbNotlar (
    notnum INT IDENTITY(1,1) PRIMARY KEY,
    ogrno INT,
    ad NVARCHAR(50),
    derskod NVARCHAR(20),
    vize INT,
    final INT
)

--Örnek Kayýt Giriþi Yapan Stored Procedure
GO
CREATE  PROC SP_KAYIT_GIR(@OGRNO INT,@AD NVARCHAR(20),@DERSKOD NVARCHAR(20),@VIZE INT,@FINAL INT)
AS 
    INSERT INTO tbNotlar(ogrno,ad,derskod,vize,final) VALUES (@OGRNO,@AD,@DERSKOD,@VIZE,@FINAL)
    SELECT * FROM tbNotlar

EXEC SP_KAYIT_GIR 101, N'ALÝ',  N'BM101', 70, 85
EXEC SP_KAYIT_GIR 102, N'AYÞE', N'BM101', 80, 90
EXEC SP_KAYIT_GIR 103, N'VELÝ', N'BM102', 60, 75

--Belirli Öðrencinin Notlarýný Listeleyen SP
GO
CREATE PROC SP_NOT_VER(@OGRNO INT)
AS
    SELECT VIZE,FINAL FROM tbNotlar WHERE ogrno=@OGRNO

EXEC SP_NOT_VER 101

--Belirli Dersten Belirli Nolu Öðrencinin Kaydýný Silen SP

GO
CREATE PROC SP_OGR_SIL(@DERSKODU VARCHAR(10),@OGRNO INT)
AS
    DELETE FROM tbNotlar
    WHERE ogrno=@OGRNO AND derskod=@DERSKODU
    SELECT * FROM tbNotlar

EXEC SP_OGR_SIL 'BM101',101

--Belirli Dersteki Öðrencinin Vize ve Finalini Güncelleyen SP

GO
CREATE PROC SP_OGR_GUNCELLE(@DERSKODU VARCHAR(10),@OGRNO INT,@VIZE INT,@FINAL INT)
AS
    UPDATE tbNotlar
    SET vize=@VIZE,final=@FINAL
    WHERE ogrno=@OGRNO AND derskod=@DERSKODU
    SELECT * FROM tbNotlar WHERE ogrno=@OGRNO AND derskod=@DERSKODU

EXEC SP_OGR_GUNCELLE 'BM101',102,100,80

--Her Ders Ýçin Kaç Öðrenciye Not Girildiðini Listeleyen SP
GO
CREATE PROC SP_DERSI_ALAN
AS
    SELECT DERSKOD,COUNT(OGRNO) FROM tbNotlar
    GROUP BY derskod

EXEC SP_DERSI_ALAN

/*
tbNotlar tablosunda,
verilen öðrenci numarasý ve ders koduna göre
öðrencinin vize ve final notlarýný kullanarak ortalamasýný hesaplayan
ve bu ortalamayý OUTPUT parametresi ile döndüren
bir Stored Procedure yazýnýz.*/

GO
CREATE PROC SP_ORTALAMA(@OGRNO INT,@DERSKOD VARCHAR(20),@ORTALAMA DECIMAL(5,2) OUTPUT)
AS
    SELECT @ORTALAMA = (vize*0.4)+(final*0.6) FROM tbNotlar WHERE ogrno=@OGRNO AND derskod=@DERSKOD

DECLARE @SONUC DECIMAL(5,2)

EXEC SP_ORTALAMA 
     @OGRNO = 102,
     @DERSKOD = 'BM101',
     @ORTALAMA = @SONUC OUTPUT

SELECT 
    CAST(102 AS VARCHAR(10)) +
    ' NOLU OGRENCININ ORTALAMASI: ' +
    CAST(@SONUC AS VARCHAR(10)) AS SONUC

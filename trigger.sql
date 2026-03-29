CREATE TRIGGER trg_CakismaKontrol
ON SinavSalonAtama
AFTER INSERT
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM inserted i

        JOIN Sinavlar yeniSinav ON i.SinavID = yeniSinav.SinavID
      
        JOIN SinavSalonAtama ssa ON i.SalonID = ssa.SalonID AND i.AtamaID != ssa.AtamaID
        
        JOIN Sinavlar eskiSinav ON ssa.SinavID = eskiSinav.SinavID
   
        WHERE yeniSinav.SinavTarihi = eskiSinav.SinavTarihi
         
          AND (yeniSinav.BaslangicSaati < eskiSinav.BitisSaati AND yeniSinav.BitisSaati > eskiSinav.BaslangicSaati)
    )
    BEGIN
      
        RAISERROR ('Çakışma Hatası: Bu salonda belirtilen saatlerde başka bir sınav var!', 16, 1);
        
        ROLLBACK TRANSACTION;
    END
END;
GO

DECLARE @TestDersID INT = (SELECT TOP 1 DersID FROM Dersler);
DECLARE @TestSalonID INT = (SELECT TOP 1 SalonID FROM Salonlar);
DECLARE @TestGozetmenID INT = (SELECT TOP 1 GozetmenID FROM Gozetmenler);

PRINT '--- TEST HAZIRLIĞI: TEMEL SINAV EKLENİYOR ---';

INSERT INTO Sinavlar (DersID, SinavTarihi, BaslangicSaati, BitisSaati)
VALUES (@TestDersID, '2026-12-30', '10:00', '12:00');

DECLARE @ReferansSinavID INT = SCOPE_IDENTITY(); -- Eklenen sınavın ID'sini yakala

INSERT INTO SinavSalonAtama (SinavID, SalonID, GozetmenID)
VALUES (@ReferansSinavID, @TestSalonID, @TestGozetmenID);

PRINT 'Referans Sınav (10:00 - 12:00) Başarıyla Atandı.';
PRINT '---------------------------------------------------';

PRINT '>>> NEGATİF TEST BAŞLIYOR (Çakışan Saat) <<<';

INSERT INTO Sinavlar (DersID, SinavTarihi, BaslangicSaati, BitisSaati)
VALUES (@TestDersID, '2026-12-30', '11:00', '13:00');

DECLARE @CakisanSinavID INT = SCOPE_IDENTITY();

BEGIN TRY
    INSERT INTO SinavSalonAtama (SinavID, SalonID, GozetmenID)
    VALUES (@CakisanSinavID, @TestSalonID, @TestGozetmenID);
    
    PRINT 'HATA: Trigger çalışmadı, çakışan kayıt eklendi!'; 
END TRY
BEGIN CATCH
    PRINT 'BAŞARILI: Trigger çakışmayı yakaladı ve işlemi engelledi!';
    PRINT 'Sistemden Gelen Hata: ' + ERROR_MESSAGE();
END CATCH
PRINT '---------------------------------------------------';

PRINT '>>> POZİTİF TEST BAŞLIYOR (Uygun Saat) <<<';

INSERT INTO Sinavlar (DersID, SinavTarihi, BaslangicSaati, BitisSaati)
VALUES (@TestDersID, '2026-12-30', '13:00', '15:00');

DECLARE @UygunSinavID INT = SCOPE_IDENTITY();

BEGIN TRY
    INSERT INTO SinavSalonAtama (SinavID, SalonID, GozetmenID)
    VALUES (@UygunSinavID, @TestSalonID, @TestGozetmenID);
    
    PRINT 'BAŞARILI: Saatler çakışmadığı için ikinci atama sorunsuz yapıldı!';
END TRY
BEGIN CATCH
    PRINT 'HATA: Çakışma olmamasına rağmen Trigger işlemi engelledi!';
    PRINT 'Sistemden Gelen Hata: ' + ERROR_MESSAGE();
END CATCH
PRINT '---------------------------------------------------';

SELECT * FROM vw_SinavProgrami 
WHERE SinavTarihi = '2026-12-30'
ORDER BY BaslangicSaati;
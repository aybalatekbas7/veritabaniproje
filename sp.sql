
CREATE PROCEDURE sp_AtamaYap 
    @p_SinavID INT, 
    @p_SalonID INT, 
    @p_GozetmenID INT
AS
BEGIN
    IF NOT EXISTS(SELECT 1 FROM Sinavlar WHERE SinavID = @p_SinavID)
    BEGIN
        PRINT 'Hata: Belirtilen sınav sistemde bulunamadı.';
        RETURN; 
    END

    IF NOT EXISTS(SELECT 1 FROM Salonlar WHERE SalonID = @p_SalonID)
    BEGIN
        PRINT 'Hata: Belirtilen salon sistemde bulunamadı.';
        RETURN;
    END

    IF NOT EXISTS(SELECT 1 FROM Gozetmenler WHERE GozetmenID = @p_GozetmenID)
    BEGIN
        PRINT 'Hata: Belirtilen gözetmen sistemde bulunamadı.';
        RETURN;
    END
    INSERT INTO SinavSalonAtama (SinavID, SalonID, GozetmenID)
    VALUES (@p_SinavID, @p_SalonID, @p_GozetmenID);
        
    PRINT 'Atama başarılı.';
END;
GO


EXEC sp_AtamaYap @p_SinavID = 3, @p_SalonID = 8, @p_GozetmenID = 4;

EXEC sp_AtamaYap @p_SinavID = 999, @p_SalonID = 8, @p_GozetmenID = 4;

EXEC sp_AtamaYap @p_SinavID = 3, @p_SalonID = 999, @p_GozetmenID = 4;
EXEC sp_AtamaYap @p_SinavID = 3, @p_SalonID = 8, @p_GozetmenID = 999;
SELECT * FROM vw_SinavProgrami ORDER BY SinavTarihi, BaslangicSaati;
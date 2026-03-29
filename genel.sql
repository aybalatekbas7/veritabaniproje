CREATE DATABASE SinavYonetimDB;
CREATE TABLE Salonlar (
    SalonID INT IDENTITY(1,1) PRIMARY KEY,
    SalonAdi NVARCHAR(50) NOT NULL,
    Kapasite INT CHECK (Kapasite > 0)
);

CREATE TABLE Dersler (
    DersID INT IDENTITY(1,1) PRIMARY KEY,
    DersAdi NVARCHAR(100) NOT NULL UNIQUE,
    Kredi INT NOT NULL
);

CREATE TABLE Gozetmenler (
    GozetmenID INT IDENTITY(1,1) PRIMARY KEY,
    Ad NVARCHAR(50) NOT NULL,
    Soyad NVARCHAR(50) NOT NULL,
    Unvan NVARCHAR(50)
);

CREATE TABLE Sinavlar (
    SinavID INT IDENTITY(1,1) PRIMARY KEY,
    DersID INT FOREIGN KEY REFERENCES Dersler(DersID),
    SinavTarihi DATE NOT NULL,
    BaslangicSaati TIME NOT NULL,
    BitisSaati TIME NOT NULL,
    CONSTRAINT CHK_Zaman CHECK (BitisSaati > BaslangicSaati)
);

CREATE TABLE SinavSalonAtama (
    AtamaID INT IDENTITY(1,1) PRIMARY KEY,
    SinavID INT FOREIGN KEY REFERENCES Sinavlar(SinavID),
    SalonID INT FOREIGN KEY REFERENCES Salonlar(SalonID),
    GozetmenID INT FOREIGN KEY REFERENCES Gozetmenler(GozetmenID),
    CONSTRAINT UQ_SinavSalon UNIQUE (SinavID, SalonID)
);

INSERT INTO Salonlar (SalonAdi, Kapasite) VALUES
('Amfi 1', 120), 
('Amfi 2', 120), 
('Amfi 3', 100), 
('Amfi 4', 100), 
('Amfi 5', 80),
('Derslik 101', 50), 
('Derslik 102', 50), ('Derslik 103', 50), ('Derslik 104', 60), ('Derslik 105', 60),
('Derslik 106', 40), ('Derslik 107', 40), ('Derslik 108', 50), ('Derslik 109', 50), ('Derslik 110', 60),
('Derslik 201', 50), ('Derslik 202', 50), ('Derslik 203', 50), ('Derslik 204', 60), ('Derslik 205', 60),
('Derslik 206', 40), ('Derslik 207', 40), ('Derslik 208', 50), ('Derslik 209', 50), ('Derslik 210', 60),
('Bilgisayar Lab 1', 40), ('Bilgisayar Lab 2', 40), ('Bilgisayar Lab 3', 30), ('Bilgisayar Lab 4', 30), ('Donanım Lab', 30);

INSERT INTO Dersler (DersAdi, Kredi) VALUES
('Algoritma ve Programlamaya Giriş', 4),
('Veri Yapıları', 4),
('Nesne Yönelimli Programlama', 4),
('Veritabanı Yönetim Sistemleri', 4),
('İşletim Sistemleri', 3),
('Bilgisayar Ağları', 3),
('Yazılım Mühendisliği', 3),
('Web Programlama', 3),
('Mikroişlemciler', 4),
('Yapay Zeka', 3),
('Veri Madenciliği', 3);

INSERT INTO Gozetmenler (Ad, Soyad, Unvan) VALUES
('Ali', 'Yılmaz', 'Arş. Gör.'),
('Ayşe', 'Kaya', 'Arş. Gör.'),
('Mehmet', 'Demir', 'Öğr. Gör.'),
('Fatma', 'Çelik', 'Öğr. Gör.'),
('Ahmet', 'Şahin', 'Arş. Gör.'),
('Elif', 'Yıldız', 'Dr. Öğr. Üyesi'),
('Mustafa', 'Öztürk', 'Arş. Gör.'),
('Zeynep', 'Aydın', 'Öğr. Gör.'),
('Emre', 'Arslan', 'Arş. Gör.'),
('Ceren', 'Doğan', 'Arş. Gör.');

INSERT INTO Sinavlar (DersID, SinavTarihi, BaslangicSaati, BitisSaati) VALUES
(1, '2026-05-25', '09:00', '11:00'),  -- Algoritma
(2, '2026-05-25', '13:00', '15:00'),  -- Veri Yapıları
(4, '2026-05-26', '10:00', '12:00'),  -- Veritabanı
(7, '2026-05-26', '14:00', '16:00'),  -- Yazılım Müh.
(10, '2026-05-27', '09:00', '11:00'); -- Yapay Zeka

-- Sınav 1 (Algoritma) kalabalık olduğu için 3 amfiye bölündü
INSERT INTO SinavSalonAtama (SinavID, SalonID, GozetmenID) VALUES
(1, 1, 1), -- Amfi 1, Gözetmen: Ali
(1, 2, 2), -- Amfi 2, Gözetmen: Ayşe
(1, 3, 5); -- Amfi 3, Gözetmen: Ahmet

-- Sınav 2 (Veri Yapıları) 2 dersliğe bölündü
INSERT INTO SinavSalonAtama (SinavID, SalonID, GozetmenID) VALUES
(2, 6, 3), -- Derslik 101, Gözetmen: Mehmet
(2, 7, 4); -- Derslik 102, Gözetmen: Fatma

-- Sınav 3 (Veritabanı) 1 amfi ve 1 laboratuvarda yapılıyor
INSERT INTO SinavSalonAtama (SinavID, SalonID, GozetmenID) VALUES
(3, 4, 6),  -- Amfi 4, Gözetmen: Elif
(3, 26, 7); -- Bilgisayar Lab 1, Gözetmen: Mustafa

-- Sınav 4 (Yazılım Müh.) tek büyük bir amfide yapılıyor
INSERT INTO SinavSalonAtama (SinavID, SalonID, GozetmenID) VALUES
(4, 5, 8); -- Amfi 5, Gözetmen: Zeynep

INSERT INTO SinavSalonAtama (SinavID, SalonID, GozetmenID) VALUES
(5, 1, 9),  -- Amfi 1'e 2. sınavı ekliyoruz (Gözetmen: Emre)
(5, 6, 10); -- Derslik 101'e 2. sınavı ekliyoruz (Gözetmen: Ceren)

SELECT SinavTarihi, BaslangicSaati, BitisSaati 
FROM Sinavlar 
WHERE SinavTarihi = '2026-05-25';
SELECT 
    
    s.SalonAdi,                              
    COUNT(ssa.SinavID) AS ToplamSinavSayisi, 
    
    s.Kapasite                               
    
FROM 
   
    Salonlar s                               
    
JOIN 
   
    SinavSalonAtama ssa                     
    ON s.SalonID = ssa.SalonID               

GROUP BY
    s.SalonAdi,                              
    s.Kapasite                               

HAVING
    COUNT(ssa.SinavID) > 1                   

ORDER BY
    ToplamSinavSayisi DESC;
GO
CREATE VIEW vw_SinavProgrami AS
SELECT 
    d.DersAdi,                -- Dersler tablosundan dersin ismini al
    s.SinavTarihi,            -- Sinavlar tablosundan tarihi al
    s.BaslangicSaati,         -- Sinavlar tablosundan başlangıç saatini al
    sln.SalonAdi,             -- Salonlar tablosundan salonun adını al
    g.Ad + ' ' + g.Soyad AS GozetmenAdi 

FROM 
    Sinavlar s
JOIN 
    Dersler d ON s.DersID = d.DersID
JOIN 
    SinavSalonAtama ssa ON s.SinavID = ssa.SinavID
JOIN 
    Salonlar sln ON ssa.SalonID = sln.SalonID
JOIN 
    Gozetmenler g ON ssa.GozetmenID = g.GozetmenID;
GO
SELECT 
    * FROM 
    vw_SinavProgrami
ORDER BY
    SinavTarihi ASC,
    BaslangicSaati ASC;
GO
CREATE FUNCTION fn_MusaitSalonlariGetir
(
    @IstenenTarih DATE,
    @IstenenBaslangic TIME,
    @IstenenBitis TIME
)
RETURNS TABLE 
AS
RETURN
(
    SELECT SalonID, SalonAdi, Kapasite
    FROM Salonlar
    
    WHERE SalonID NOT IN (
        SELECT ssa.SalonID
        FROM SinavSalonAtama ssa
        JOIN Sinavlar s ON ssa.SinavID = s.SinavID
        WHERE s.SinavTarihi = @IstenenTarih
          AND s.BaslangicSaati < @IstenenBitis 
          AND s.BitisSaati > @IstenenBaslangic
    )
);
GO
SELECT * FROM dbo.fn_MusaitSalonlariGetir('2026-05-26', '10:00', '12:00');



-- =======================================================
-- Spor Salonu Yönetim Sistemi Veritabanı Şeması
-- =======================================================

CREATE DATABASE SporSalonuDB;
GO

USE SporSalonuDB;
GO

-- 1. Kullanıcılar Tablosu
CREATE TABLE Kullanicilar (
    PersonelID INT IDENTITY(1,1) PRIMARY KEY,
    AdSoyad NVARCHAR(100) NOT NULL,
    KullaniciAdi NVARCHAR(50) NOT NULL UNIQUE,
    Sifre NVARCHAR(100) NOT NULL,
    Rol NVARCHAR(20) NOT NULL -- Admin, Kasa, Antrenör
);

-- 2. Üyeler Tablosu
CREATE TABLE Uyeler (
    UyeID INT IDENTITY(1,1) PRIMARY KEY,
    AdSoyad NVARCHAR(100) NOT NULL,
    Telefon NVARCHAR(20),
    KayitTarihi DATE NOT NULL,
    BitisTarihi DATE NOT NULL,
    MevcutKilo DECIMAL(5,2),
    HedefKilo DECIMAL(5,2),
    Durum BIT DEFAULT 1 -- 1: Aktif, 0: Pasif
);

-- 3. Antrenman Programı Tablosu
CREATE TABLE AntrenmanProgrami (
    ProgramID INT IDENTITY(1,1) PRIMARY KEY,
    UyeID INT NOT NULL,
    AntrenorID INT NOT NULL,
    ProgramTipi NVARCHAR(50) NOT NULL, -- Split, Full Body vs.
    Detay NVARCHAR(MAX),
    BaslangicTarihi DATE NOT NULL,
    FOREIGN KEY (UyeID) REFERENCES Uyeler(UyeID),
    FOREIGN KEY (AntrenorID) REFERENCES Kullanicilar(PersonelID)
);

-- 4. Ürünler ve Stok Tablosu
CREATE TABLE Urunler_Stok (
    UrunID INT IDENTITY(1,1) PRIMARY KEY,
    UrunAdi NVARCHAR(100) NOT NULL, -- Su, Glutamin, Protein Tozu vb.
    StokMiktari INT NOT NULL DEFAULT 0,
    SatisFiyati DECIMAL(10,2) NOT NULL
);

-- 5. Satışlar Tablosu
CREATE TABLE Satislar (
    SatisID INT IDENTITY(1,1) PRIMARY KEY,
    UrunID INT NOT NULL,
    UyeID INT NULL, -- Hızlı satışlarda opsiyonel
    Tarih DATETIME NOT NULL DEFAULT GETDATE(),
    Tutar DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (UrunID) REFERENCES Urunler_Stok(UrunID),
    FOREIGN KEY (UyeID) REFERENCES Uyeler(UyeID)
);

-- =======================================================
-- Varsayılan Veri Eklemeleri (Test İçin)
-- =======================================================

INSERT INTO Kullanicilar (AdSoyad, KullaniciAdi, Sifre, Rol) 
VALUES ('Ahmet Yılmaz', 'admin', '123456', 'Admin');

INSERT INTO Urunler_Stok (UrunAdi, StokMiktari, SatisFiyati)
VALUES ('0.5L Su', 100, 10.00), ('Protein Bar', 50, 45.00), ('Glutamin', 10, 450.00);

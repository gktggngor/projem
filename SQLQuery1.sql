CREATE DATABASE db_AdSoyad;
GO
USE db_AdSoyad;
GO
CREATE TABLE Personeller (
    Pers_ID INT PRIMARY KEY IDENTITY,
    Pers_Adi NVARCHAR(50) NOT NULL,
    Pers_Soyadi NVARCHAR(50) NOT NULL,
    Pers_DTarihi DATE,
    Pers_Isim AS (Pers_Adi + ' ' + Pers_Soyadi) PERSISTED,
    Pers_Giris_Tarihi DATE,
    Pers_Cikis_Tarihi DATE,
    Pers_Adresi NVARCHAR(255),
    Pers_Ilcesi NVARCHAR(50),
    Pers_Ili NVARCHAR(50),
    Pers_Il_Kodu NVARCHAR(10),
    Pers_Tel NVARCHAR(15),
    Pers_Cep NVARCHAR(15),
    Pers_Email NVARCHAR(100),
    Bolum_ID INT,
    Cinsiyet_ID INT,
    Unvan_ID INT,
    Pers_Maas DECIMAL(10, 2),
    Pers_Komisyon_Yuzdesi DECIMAL(5, 2),
    Pers_Foto VARBINARY(MAX),
    Pers_SGK_No NVARCHAR(20),
    Pers_TC_No NVARCHAR(11),
    Pers_CV NVARCHAR(255),
    Pers_CV_File VARBINARY(MAX),
    Pers_CV_Web NVARCHAR(255),
    Pers_Aktif_Mi BIT,
    Kaydeden NVARCHAR(50),
    Kayit_Tarihi DATETIME,
    Son_Kaydeden NVARCHAR(50),
    Son_Kayit_Tarihi DATETIME
);
GO

CREATE TABLE Maaslar (
    Maas_ID INT PRIMARY KEY IDENTITY,
    Pers_ID INT,
    Maas_Tarihi DATE,
    Maas_Tutari DECIMAL(10, 2),
    Maas_Komisyonu DECIMAL(10, 2),
    Maas_Toplam AS (Maas_Tutari + Maas_Komisyonu) PERSISTED,
    Ay_ID INT,
    Maas_Yili AS YEAR(Maas_Tarihi) PERSISTED,
    FOREIGN KEY (Pers_ID) REFERENCES Personeller(Pers_ID)
);
GO

CREATE TABLE Bolumler (
    Bolum_ID INT PRIMARY KEY IDENTITY,
    Bolum_Adi NVARCHAR(50),
    Bolum_Tel NVARCHAR(15),
    Yonetici_ID INT
);
GO

CREATE TABLE Kullanicilar (
    Kullanici_ID INT PRIMARY KEY IDENTITY,
    Kullanici_Adi NVARCHAR(50),
    Kullanici_Sifre NVARCHAR(50),
    Yetki_ID INT
);
GO

CREATE TABLE Kategoriler (
    K_ID INT PRIMARY KEY IDENTITY,
    Cinsiyet NVARCHAR(10),
    Unvan NVARCHAR(50),
    Ilce_Adi NVARCHAR(50),
    Il_Adi NVARCHAR(50),
    Ulke NVARCHAR(50),
    Ay_Adi NVARCHAR(20),
    Kitap_Turu NVARCHAR(50),
    Yetki_Turu NVARCHAR(50)
);
GO

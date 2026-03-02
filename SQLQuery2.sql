INSERT INTO Personeller (
    Pers_Adi, Pers_Soyadi, Pers_DTarihi, Pers_Giris_Tarihi, Pers_Cikis_Tarihi,
    Pers_Adresi, Pers_Ilcesi, Pers_Ili, Pers_Il_Kodu, Pers_Tel, Pers_Cep,
    Pers_Email, Bolum_ID, Cinsiyet_ID, Unvan_ID, Pers_Maas, Pers_Komisyon_Yuzdesi,
    Pers_Foto, Pers_SGK_No, Pers_TC_No, Pers_CV, Pers_CV_File, Pers_CV_Web,
    Pers_Aktif_Mi, Kaydeden, Kayit_Tarihi, Son_Kaydeden, Son_Kayit_Tarihi
) VALUES (
    'Ahmet', 'Yýlmaz', '1980-01-15', '2005-06-01', NULL,
    '123 Sokak, No:4', 'Kadýköy', 'Ýstanbul', '34', '0216-1234567', '0555-1234567',
    'ahmet.yilmaz@example.com', 1, 1, 1, 5000.00, 10.00,
    NULL, '12345678901', '12345678901', 'CV Ahmet Yýlmaz', NULL, 'http://cvlink.com/ahmetyilmaz',
    1, 'Admin', '2024-06-03', 'Admin', '2024-06-03'
);
GO
INSERT INTO Maaslar (
    Pers_ID, Maas_Tarihi, Maas_Tutari, Maas_Komisyonu, Ay_ID
) VALUES (
    1, '2024-05-31', 5000.00, 500.00, 5
);
GO
INSERT INTO Bolumler (
    Bolum_Adi, Bolum_Tel, Yonetici_ID
) VALUES (
    'IT', '0216-9876543', 1
);
GO
INSERT INTO Kullanicilar (
    Kullanici_Adi, Kullanici_Sifre, Yetki_ID
) VALUES (
    'admin', 'password123', 1
);
GO
INSERT INTO Kategoriler (
    Cinsiyet, Unvan, Ilce_Adi, Il_Adi, Ulke, Ay_Adi, Kitap_Turu, Yetki_Turu
) VALUES 
    ('Erkek', 'Müdür', 'Kadýköy', 'Ýstanbul', 'Türkiye', 'Ocak', 'Roman', 'Admin'),
    ('Kadýn', 'Personel', 'Beþiktaþ', 'Ýstanbul', 'Türkiye', 'Þubat', 'Bilim Kurgu', 'Kullanýcý');
GO

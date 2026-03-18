-- =============================================
-- 2. HAFTA: WAMPSERVER & MARIADB ÖDEVİ
-- Konu: Sunucu Yapılandırması, DML, Filtreleme ve Fonksiyonlar
-- =============================================

-- 1. Veritabanını Oluştur ve Kullanıma Al
CREATE DATABASE IF NOT EXISTS mariadb_odev;
USE mariadb_odev;

-- 2. DML ve Filtreleme İçin 'Deneme' Tablosunu Kur
CREATE TABLE IF NOT EXISTS Deneme (
    id INT AUTO_INCREMENT PRIMARY KEY,
    not_notu VARCHAR(255)
);

-- 3. Veri Ekleme (Filtreleme Testi İçin)
INSERT INTO Deneme (not_notu) VALUES 
('SQL ogrenmek keyifli'), 
('SQL ogrenmek keyifli'), 
('Filtreleme calismasi'), 
('Veritabani Yonetimi');

-- 4. Rapordaki Filtreleme Komutları
-- DISTINCT (Tekrar edenleri gizle)
SELECT DISTINCT not_notu FROM Deneme;

-- ORDER BY (Alfabetik sırala)
SELECT * FROM Deneme ORDER BY not_notu ASC;

-- WHERE ve LIKE (İçinde 'SQL' geçenleri süz)
SELECT * FROM Deneme WHERE not_notu LIKE '%SQL%';

-- 5. Fonksiyonlar İçin 'Notlar' Tablosunu Kur
CREATE TABLE IF NOT EXISTS Notlar (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ogrenci_ad VARCHAR(50),
    puan INT
);

-- 6. Sayısal Veri Ekleme
INSERT INTO Notlar (ogrenci_ad, puan) VALUES 
('Ali', 85), 
('Ayse', 90), 
('Mehmet', 70), 
('Zeynep', 100);

-- 7. Rapordaki Fonksiyonlar ve Sınırlamalar
-- COUNT, MAX, MIN, AVG Kullanımı
SELECT 
    COUNT(*) AS 'Toplam Kayit', 
    MAX(puan) AS 'En Yuksek Not', 
    MIN(puan) AS 'En Dusuk Not', 
    AVG(puan) AS 'Sinif Ortalamasi' 
FROM Notlar;

-- LIMIT Kullanımı (İlk 2 kaydı getir)
SELECT * FROM Notlar LIMIT 2;

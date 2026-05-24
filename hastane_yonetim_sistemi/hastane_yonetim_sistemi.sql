-- ============================================================
--  HASTANE YÖNETİM SİSTEMİ
--  BLM2058 Veritabanı Dersi Projesi
--  Öğrenci No: 25290935 - 25291009
-- ============================================================

DROP DATABASE IF EXISTS hastane_db;
CREATE DATABASE hastane_db CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci;
USE hastane_db;

-- ============================================================
-- TABLO OLUŞTURMA
-- ============================================================

CREATE TABLE BOLUM (
    Bolum_ID    INT           NOT NULL AUTO_INCREMENT,
    Ad          VARCHAR(100)  NOT NULL,
    Kat_No      INT           NOT NULL,
    Dahili_Tel  VARCHAR(10)   NOT NULL,
    PRIMARY KEY (Bolum_ID)
);

CREATE TABLE HASTA (
    TC              CHAR(11)      NOT NULL,
    Bolum_ID        INT           NOT NULL,
    Ad              VARCHAR(50)   NOT NULL,
    Soyad           VARCHAR(50)   NOT NULL,
    Dogum_Tarihi    DATE          NOT NULL,
    Cinsiyet        ENUM('E','K') NOT NULL,
    Kan_Grubu       VARCHAR(5)    NOT NULL,
    Telefon         VARCHAR(15)   NOT NULL,
    PRIMARY KEY (TC),
    FOREIGN KEY (Bolum_ID) REFERENCES BOLUM(Bolum_ID)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE DOKTOR (
    Doktor_ID   INT           NOT NULL AUTO_INCREMENT,
    Ad          VARCHAR(50)   NOT NULL,
    Soyad       VARCHAR(50)   NOT NULL,
    Unvan       VARCHAR(30)   NOT NULL,
    Uzmanlik    VARCHAR(100)  NOT NULL,
    PRIMARY KEY (Doktor_ID)
);

CREATE TABLE HEMSIRE (
    Hemsire_ID  INT           NOT NULL AUTO_INCREMENT,
    Bolum_ID    INT           NOT NULL,
    TC          CHAR(11)      NOT NULL,
    Ad          VARCHAR(50)   NOT NULL,
    Soyad       VARCHAR(50)   NOT NULL,
    Vardiya     ENUM('Sabah','Aksam','Gece') NOT NULL,
    PRIMARY KEY (Hemsire_ID),
    FOREIGN KEY (Bolum_ID) REFERENCES BOLUM(Bolum_ID)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE MUAYENE (
    Muayene_ID  INT           NOT NULL AUTO_INCREMENT,
    Doktor_ID   INT           NOT NULL,
    Hasta_TC    CHAR(11)      NOT NULL,
    Tani        VARCHAR(255)  NOT NULL,
    Tedavi      VARCHAR(255)  NOT NULL,
    Tarih       DATE          NOT NULL,
    PRIMARY KEY (Muayene_ID),
    FOREIGN KEY (Doktor_ID) REFERENCES DOKTOR(Doktor_ID)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (Hasta_TC) REFERENCES HASTA(TC)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- ============================================================
-- ÖRNEK VERİ GİRİŞİ
-- ============================================================

-- BÖLÜMLER
INSERT INTO BOLUM (Ad, Kat_No, Dahili_Tel) VALUES
('Kardiyoloji',       3, '1301'),
('Nöroloji',          2, '1201'),
('Ortopedi',          4, '1401'),
('Dahiliye',          1, '1101'),
('Acil Servis',       0, '1001'),
('Pediatri',          2, '1210'),
('Göğüs Hastalıkları',3, '1315');

-- DOKTORLAR
INSERT INTO DOKTOR (Ad, Soyad, Unvan, Uzmanlik) VALUES
('Ahmet',   'Yılmaz',   'Prof. Dr.', 'Kardiyoloji'),
('Elif',    'Kaya',     'Doç. Dr.',  'Nöroloji'),
('Mehmet',  'Demir',    'Dr.',       'Ortopedi'),
('Zeynep',  'Çelik',    'Uzm. Dr.',  'Dahiliye'),
('Burak',   'Arslan',   'Dr.',       'Acil Tıp'),
('Selin',   'Öztürk',   'Prof. Dr.', 'Pediatri'),
('Tarık',   'Şahin',    'Doç. Dr.',  'Göğüs Hastalıkları');

-- HASTALAR
INSERT INTO HASTA (TC, Bolum_ID, Ad, Soyad, Dogum_Tarihi, Cinsiyet, Kan_Grubu, Telefon) VALUES
('12345678901', 1, 'Ali',     'Koç',      '1975-03-15', 'E', 'A+',  '05321112233'),
('23456789012', 2, 'Fatma',   'Yıldız',   '1988-07-22', 'K', '0-',  '05339876543'),
('34567890123', 3, 'Hasan',   'Kurt',     '1965-11-05', 'E', 'B+',  '05411234567'),
('45678901234', 4, 'Ayşe',    'Güneş',    '1992-01-30', 'K', 'AB+', '05452223344'),
('56789012345', 5, 'Emre',    'Aydın',    '2000-08-19', 'E', 'A-',  '05363334455'),
('67890123456', 1, 'Merve',   'Doğan',    '1983-04-11', 'K', '0+',  '05374445566'),
('78901234567', 6, 'Can',     'Polat',    '2015-12-01', 'E', 'B-',  '05385556677'),
('89012345678', 2, 'Hatice',  'Erdoğan',  '1957-06-28', 'K', 'A+',  '05396667788'),
('90123456789', 7, 'Serkan',  'Kılıç',    '1979-09-14', 'E', 'AB-', '05307778899'),
('11223344556', 4, 'Gül',     'Aslan',    '1995-02-07', 'K', '0+',  '05318889900');

-- HEMŞİRELER
INSERT INTO HEMSIRE (Bolum_ID, TC, Ad, Soyad, Vardiya) VALUES
(1, '55544433321', 'Sibel',   'Acar',    'Sabah'),
(1, '66655544432', 'Derya',   'Bulut',   'Aksam'),
(2, '77766655543', 'Neslihan','Özdemir',  'Gece'),
(3, '88877766654', 'Ceren',   'Yavuz',   'Sabah'),
(4, '99988877765', 'Özlem',   'Kaplan',  'Aksam'),
(5, '11100099876', 'Tuğba',   'Çınar',   'Gece'),
(6, '22211100987', 'Seda',    'Tekin',   'Sabah'),
(7, '33322211098', 'Hande',   'Güler',   'Aksam');

-- MUAYENELER
INSERT INTO MUAYENE (Doktor_ID, Hasta_TC, Tani, Tedavi, Tarih) VALUES
(1, '12345678901', 'Hipertansiyon Evre 2',         'Amlodipine 5mg, diyet önerisi',         '2024-01-10'),
(1, '67890123456', 'Aritmia',                       'Holter monitör, beta-bloker başlandı',  '2024-01-15'),
(2, '23456789012', 'Migren',                        'Sumatriptan, dinlenme önerildi',         '2024-02-03'),
(2, '89012345678', 'Geçici İskemik Atak',           'Aspirin 100mg, MR görüntüleme',         '2024-02-14'),
(3, '34567890123', 'Diz Osteoartriti',              'Fizik tedavi, NSAID',                   '2024-03-05'),
(4, '45678901234', 'Demir Eksikliği Anemisi',       'Demir takviyesi, B12 vitamini',         '2024-03-20'),
(4, '11223344556', 'Tip 2 Diyabet',                 'Metformin 1000mg, diyetisyen yönlend.', '2024-04-02'),
(5, '56789012345', 'Apandisit',                     'Acil cerrahi konsültasyon',             '2024-04-18'),
(6, '78901234567', 'Akut Otitis Media',             'Amoksisilin 250mg, ateş düşürücü',      '2024-05-07'),
(7, '90123456789', 'KOAH Alevlenmesi',              'Bronkodilatör, steroid tedavisi',       '2024-05-22'),
(1, '12345678901', 'Hipertansiyon Kontrol',         'İlaç dozu ayarlandı',                   '2024-06-10'),
(2, '23456789012', 'Migren Takip',                  'Tedavi sürdürüldü, ilaç eklendi',       '2024-06-25'),
(3, '34567890123', 'Diz Artroplasti Kontrolü',      'Ameliyat planlandı',                    '2024-07-08'),
(4, '45678901234', 'Anemi Takip',                   'Değerler normale döndü',                '2024-07-19'),
(6, '78901234567', 'Rutin Sağlık Kontrolü',         'Aşı takviyesi yapıldı',                 '2024-08-05');

-- ============================================================
-- SORGULAR
-- ============================================================

-- ------------------------------------------------------------
-- S1: Tüm hasta bilgilerini listele (bölüm adıyla birlikte)
-- ------------------------------------------------------------
SELECT
    h.TC,
    h.Ad,
    h.Soyad,
    h.Dogum_Tarihi,
    h.Cinsiyet,
    h.Kan_Grubu,
    h.Telefon,
    b.Ad AS Bolum
FROM HASTA h
JOIN BOLUM b ON h.Bolum_ID = b.Bolum_ID
ORDER BY h.Soyad, h.Ad;

-- ------------------------------------------------------------
-- S2: Her bölümdeki hasta sayısını bul
-- ------------------------------------------------------------
SELECT
    b.Ad          AS Bolum,
    COUNT(h.TC)   AS Hasta_Sayisi
FROM BOLUM b
LEFT JOIN HASTA h ON b.Bolum_ID = h.Bolum_ID
GROUP BY b.Bolum_ID, b.Ad
ORDER BY Hasta_Sayisi DESC;

-- ------------------------------------------------------------
-- S3: Belirli bir hastanın tüm muayene geçmişini getir (TC'ye göre)
-- ------------------------------------------------------------
SELECT
    m.Tarih,
    CONCAT(d.Unvan, ' ', d.Ad, ' ', d.Soyad) AS Doktor,
    m.Tani,
    m.Tedavi
FROM MUAYENE m
JOIN DOKTOR d ON m.Doktor_ID = d.Doktor_ID
WHERE m.Hasta_TC = '12345678901'
ORDER BY m.Tarih;

-- ------------------------------------------------------------
-- S4: 0- (evrensel donör) kan grubundaki hastaları listele
-- ------------------------------------------------------------
SELECT TC, Ad, Soyad, Telefon
FROM HASTA
WHERE Kan_Grubu = '0-';

-- ------------------------------------------------------------
-- S5: Her doktorun gerçekleştirdiği muayene sayısı
-- ------------------------------------------------------------
SELECT
    CONCAT(d.Unvan, ' ', d.Ad, ' ', d.Soyad) AS Doktor,
    d.Uzmanlik,
    COUNT(m.Muayene_ID) AS Muayene_Sayisi
FROM DOKTOR d
LEFT JOIN MUAYENE m ON d.Doktor_ID = m.Doktor_ID
GROUP BY d.Doktor_ID
ORDER BY Muayene_Sayisi DESC;

-- ------------------------------------------------------------
-- S6: Belirli bir tarih aralığında yapılan muayeneleri listele
-- ------------------------------------------------------------
SELECT
    m.Tarih,
    CONCAT(h.Ad, ' ', h.Soyad) AS Hasta,
    CONCAT(d.Unvan, ' ', d.Ad, ' ', d.Soyad) AS Doktor,
    m.Tani
FROM MUAYENE m
JOIN HASTA  h ON m.Hasta_TC   = h.TC
JOIN DOKTOR d ON m.Doktor_ID  = d.Doktor_ID
WHERE m.Tarih BETWEEN '2024-03-01' AND '2024-06-30'
ORDER BY m.Tarih;

-- ------------------------------------------------------------
-- S7: Her bölümdeki hemşire sayısı ve vardiya dağılımı
-- ------------------------------------------------------------
SELECT
    b.Ad        AS Bolum,
    hs.Vardiya,
    COUNT(*)    AS Hemsire_Sayisi
FROM HEMSIRE hs
JOIN BOLUM b ON hs.Bolum_ID = b.Bolum_ID
GROUP BY b.Bolum_ID, hs.Vardiya
ORDER BY b.Ad, hs.Vardiya;

-- ------------------------------------------------------------
-- S8: Hiç muayenesi olmayan hastaları bul
-- ------------------------------------------------------------
SELECT h.TC, h.Ad, h.Soyad, b.Ad AS Bolum
FROM HASTA h
JOIN BOLUM b ON h.Bolum_ID = b.Bolum_ID
WHERE h.TC NOT IN (SELECT DISTINCT Hasta_TC FROM MUAYENE);

-- ------------------------------------------------------------
-- S9: En çok muayene edilen hasta (hasta sağlık geçmişi)
-- ------------------------------------------------------------
SELECT
    h.TC,
    CONCAT(h.Ad, ' ', h.Soyad) AS Hasta,
    COUNT(m.Muayene_ID) AS Toplam_Muayene
FROM HASTA h
JOIN MUAYENE m ON h.TC = m.Hasta_TC
GROUP BY h.TC
ORDER BY Toplam_Muayene DESC
LIMIT 5;

-- ------------------------------------------------------------
-- S10: Belirli uzmanlığa sahip doktorlar ve yaptıkları muayeneler
-- (Kardiyoloji örneği)
-- ------------------------------------------------------------
SELECT
    CONCAT(d.Ad, ' ', d.Soyad) AS Doktor,
    m.Tarih,
    CONCAT(h.Ad, ' ', h.Soyad) AS Hasta,
    m.Tani
FROM DOKTOR d
JOIN MUAYENE m ON d.Doktor_ID = m.Doktor_ID
JOIN HASTA   h ON m.Hasta_TC  = h.TC
WHERE d.Uzmanlik = 'Kardiyoloji'
ORDER BY m.Tarih;

-- ------------------------------------------------------------
-- S11: 60 yaş üstü hastaları listele
-- ------------------------------------------------------------
SELECT
    h.TC,
    CONCAT(h.Ad, ' ', h.Soyad)                    AS Hasta,
    TIMESTAMPDIFF(YEAR, h.Dogum_Tarihi, CURDATE()) AS Yas,
    h.Kan_Grubu,
    b.Ad                                            AS Bolum
FROM HASTA h
JOIN BOLUM b ON h.Bolum_ID = b.Bolum_ID
WHERE TIMESTAMPDIFF(YEAR, h.Dogum_Tarihi, CURDATE()) > 60
ORDER BY Yas DESC;

-- ------------------------------------------------------------
-- S12: Gece vardiyasındaki hemşireleri bul
-- ------------------------------------------------------------
SELECT
    hs.Hemsire_ID,
    CONCAT(hs.Ad, ' ', hs.Soyad) AS Hemsire,
    b.Ad                          AS Bolum,
    hs.Vardiya
FROM HEMSIRE hs
JOIN BOLUM b ON hs.Bolum_ID = b.Bolum_ID
WHERE hs.Vardiya = 'Gece';

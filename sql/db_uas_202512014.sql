-- ============================================================
-- UAS SISTEM BASIS DATA - STITEK BONTANG
-- Nama  : Nadivatul Latifah
-- NIM   : 202512014
-- Tema  : Sistem Transaksi UMKM - Laundry DF 2
-- Alur  : Pencatatan nota laundry (pelanggan -> nota -> detail layanan)
-- ============================================================

-- Untuk mengulang dari awal, jalankan dulu perintah berikut:
-- DROP DATABASE IF EXISTS db_uas_laundry_df2;

-- ------------------------------------------------------------
-- 1. DDL : DATABASE DAN TABEL (beserta constraint)
-- ------------------------------------------------------------
CREATE DATABASE db_uas_laundry_df2
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE db_uas_laundry_df2;

CREATE TABLE pelanggan (
    id_pelanggan   VARCHAR(5)  NOT NULL,
    nama_pelanggan VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_pelanggan),
    CONSTRAINT chk_nama_pelanggan
        CHECK (CHAR_LENGTH(TRIM(nama_pelanggan)) > 0)
) ENGINE=InnoDB;

CREATE TABLE layanan (
    id_layanan   VARCHAR(5)    NOT NULL,
    nama_layanan VARCHAR(30)   NOT NULL,
    harga_satuan DECIMAL(10,0) NOT NULL DEFAULT 0,
    satuan       VARCHAR(15)   NOT NULL DEFAULT 'kg',
    PRIMARY KEY (id_layanan),
    UNIQUE KEY uq_nama_layanan (nama_layanan),
    CONSTRAINT chk_harga_satuan CHECK (harga_satuan >= 0)
) ENGINE=InnoDB;

CREATE TABLE nota (
    no_nota      INT           NOT NULL,
    tgl_selesai  DATE          NOT NULL DEFAULT (CURRENT_DATE),
    id_pelanggan VARCHAR(5)    NOT NULL,
    total_harga  DECIMAL(10,0) NOT NULL DEFAULT 0,
    PRIMARY KEY (no_nota),
    CONSTRAINT fk_nota_pelanggan
        FOREIGN KEY (id_pelanggan) REFERENCES pelanggan (id_pelanggan)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_total_harga CHECK (total_harga >= 0)
) ENGINE=InnoDB;

CREATE TABLE detail_nota (
    no_nota    INT          NOT NULL,
    id_layanan VARCHAR(5)   NOT NULL,
    jumlah     DECIMAL(5,1) NOT NULL DEFAULT 1,
    PRIMARY KEY (no_nota, id_layanan),
    CONSTRAINT fk_detail_nota
        FOREIGN KEY (no_nota) REFERENCES nota (no_nota)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_detail_layanan
        FOREIGN KEY (id_layanan) REFERENCES layanan (id_layanan)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_jumlah CHECK (jumlah > 0)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 2. DML : MENGISI DATA (INSERT INTO)
-- ------------------------------------------------------------
INSERT INTO pelanggan (id_pelanggan, nama_pelanggan) VALUES
('P01', 'Ninda'),
('P02', 'Lely'),
('P03', 'Nafi'),
('P04', 'Airin'),
('P05', 'Okta'),
('P06', 'Fatah'),
('P07', 'Arya'),
('P08', 'Ponari'),
('P09', 'Chelsi'),
('P10', 'Ana'),
('P11', 'Amel'),
('P12', 'Bowo'),
('P13', 'Ibu Jum'),
('P14', 'Rayyan');

INSERT INTO layanan (id_layanan, nama_layanan, harga_satuan, satuan) VALUES
('L01', 'Cuci',         5000,   'kg'),
('L02', 'Setrika',      4500,   'kg'),
('L03', 'Cuci Setrika', 7000,   'kg'),
('L04', 'Karpet Kecil', 50000,  'karpet'),
('L05', 'Karpet Besar', 100000, 'karpet'),
('L06', 'Selimut',      15000,  'selimut'),
('L07', 'Seprai',       10000,  'seprai'),
('L08', 'Bedcover',     25000,  'bedcover'),
('L09', 'Sepatu',       25000,  'sepasang'),
('L10', 'Antar Jemput', 0,      'kali');

INSERT INTO nota (no_nota, tgl_selesai, id_pelanggan, total_harga) VALUES
(1,  '2026-11-03', 'P01', 27000),
(2,  '2026-11-12', 'P01', 99000),
(3,  '2026-11-22', 'P01', 76000),
(4,  '2026-11-25', 'P02', 25000),
(5,  '2026-11-25', 'P03', 36000),
(6,  '2026-11-27', 'P04', 130000),
(7,  '2026-11-28', 'P05', 25000),
(8,  '2026-11-28', 'P06', 130000),
(9,  '2026-11-28', 'P07', 20000),
(10, '2026-11-29', 'P08', 105000),
(11, '2026-11-29', 'P09', 21000),
(12, '2026-11-29', 'P10', 119000),
(13, '2026-11-29', 'P11', 27000),
(14, '2026-11-29', 'P12', 17000),
(15, '2026-11-29', 'P13', 100000),
(16, '2026-11-29', 'P14', 36000);

INSERT INTO detail_nota (no_nota, id_layanan, jumlah) VALUES
(1,  'L02', 6),
(2,  'L02', 22),
(3,  'L02', 17),
(4,  'L02', 5.5),
(5,  'L02', 8),
(6,  'L02', 29),
(7,  'L02', 5.5),
(8,  'L02', 29),
(9,  'L01', 4),
(10, 'L03', 15),
(11, 'L03', 3),
(12, 'L03', 17),
(13, 'L02', 6),
(14, 'L03', 2.5),
(15, 'L05', 1),
(16, 'L02', 8);

-- ------------------------------------------------------------
-- 3. VIEW LAPORAN
-- ------------------------------------------------------------
CREATE VIEW v_total_bayar_pelanggan AS
SELECT p.id_pelanggan,
       p.nama_pelanggan,
       COUNT(n.no_nota)              AS jumlah_nota,
       IFNULL(SUM(n.total_harga), 0) AS total_bayar
FROM pelanggan p
LEFT JOIN nota n ON p.id_pelanggan = n.id_pelanggan
GROUP BY p.id_pelanggan, p.nama_pelanggan;

-- ------------------------------------------------------------
-- 4. QUERY LAPORAN (5 query)
-- ------------------------------------------------------------

-- Query 1 : Multi-table JOIN (4 tabel) - detail nota lengkap, diurutkan
SELECT n.no_nota, n.tgl_selesai, p.nama_pelanggan,
       l.nama_layanan, d.jumlah, l.satuan, l.harga_satuan, n.total_harga
FROM nota n
INNER JOIN pelanggan   p ON n.id_pelanggan = p.id_pelanggan
INNER JOIN detail_nota d ON n.no_nota      = d.no_nota
INNER JOIN layanan     l ON d.id_layanan   = l.id_layanan
ORDER BY n.no_nota;

-- Query 2 : Agregasi + GROUP BY + HAVING - layanan dengan pendapatan >= Rp100.000
SELECT l.nama_layanan,
       COUNT(d.no_nota)   AS jumlah_nota,
       SUM(n.total_harga) AS total_pendapatan,
       AVG(d.jumlah)      AS rata_rata_jumlah,
       MAX(n.total_harga) AS nota_terbesar
FROM layanan l
INNER JOIN detail_nota d ON l.id_layanan = d.id_layanan
INNER JOIN nota        n ON d.no_nota    = n.no_nota
GROUP BY l.id_layanan, l.nama_layanan
HAVING SUM(n.total_harga) >= 100000
ORDER BY total_pendapatan DESC;

-- Query 3 : Subquery - nota dengan total di atas rata-rata seluruh nota
SELECT n.no_nota, n.tgl_selesai, p.nama_pelanggan, n.total_harga
FROM nota n
INNER JOIN pelanggan p ON n.id_pelanggan = p.id_pelanggan
WHERE n.total_harga > (SELECT AVG(total_harga) FROM nota)
ORDER BY n.total_harga DESC;

-- Query 4 : VIEW laporan - total bayar tiap pelanggan
SELECT * FROM v_total_bayar_pelanggan
ORDER BY total_bayar DESC;

-- Query 5 : Filter kondisi + pengurutan - layanan kiloan pada 28-29 November 2026
SELECT n.no_nota, n.tgl_selesai, p.nama_pelanggan,
       l.nama_layanan, d.jumlah, n.total_harga
FROM nota n
INNER JOIN pelanggan   p ON n.id_pelanggan = p.id_pelanggan
INNER JOIN detail_nota d ON n.no_nota      = d.no_nota
INNER JOIN layanan     l ON d.id_layanan   = l.id_layanan
WHERE n.tgl_selesai BETWEEN '2026-11-28' AND '2026-11-29'
  AND l.satuan = 'kg'
ORDER BY n.tgl_selesai DESC, n.total_harga DESC;

-- ------------------------------------------------------------
-- 5. UJI INTEGRITAS DATA (dijalankan manual saat video, sengaja DIKOMENTARI
--    karena setiap perintah di bawah memang akan menghasilkan ERROR)
-- ------------------------------------------------------------
-- (a) Melanggar FOREIGN KEY (pelanggan P99 tidak ada):
-- INSERT INTO nota (no_nota, tgl_selesai, id_pelanggan, total_harga)
-- VALUES (17, '2026-12-01', 'P99', 50000);
--
-- (b) Melanggar FOREIGN KEY ON DELETE RESTRICT (P01 masih dipakai nota):
-- DELETE FROM pelanggan WHERE id_pelanggan = 'P01';
--
-- (c) Melanggar CHECK jumlah > 0:
-- INSERT INTO detail_nota (no_nota, id_layanan, jumlah) VALUES (1, 'L01', -2);
--
-- (d) Melanggar UNIQUE nama_layanan (Cuci sudah ada):
-- INSERT INTO layanan (id_layanan, nama_layanan, harga_satuan, satuan)
-- VALUES ('L11', 'Cuci', 5000, 'kg');
--
-- (e) Melanggar CHECK harga_satuan >= 0:
-- INSERT INTO layanan (id_layanan, nama_layanan, harga_satuan, satuan)
-- VALUES ('L12', 'Layanan Uji', -1000, 'kg');
--
-- (f) Melanggar NOT NULL:
-- INSERT INTO pelanggan (id_pelanggan, nama_pelanggan) VALUES ('P15', NULL);

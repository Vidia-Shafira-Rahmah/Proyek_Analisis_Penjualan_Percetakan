USE datapenjualanpercetakan;
DESCRIBE data_penjualan;

# Menyesuaikan tipe data (Harga, Total, Tanggal)
UPDATE data_penjualan
SET
    Harga = REPLACE(TRIM(Harga), ',', ''),  -- TRIM() untuk menghilangkan spasi di awal/akhir jika ada
    Total = REPLACE(TRIM(Total), ',', '');
ALTER TABLE data_penjualan
MODIFY COLUMN Harga DECIMAL(18, 2), -- 18 digit angka, dengan 2 digit di belakang koma
MODIFY COLUMN Total DECIMAL(18, 2);
UPDATE data_penjualan
SET Tanggal = STR_TO_DATE(Tanggal, '%d/%m/%Y');
ALTER TABLE data_penjualan
MODIFY COLUMN Tanggal DATE;

# Mencari baris duplikat
SELECT
    Tanggal, `Jenis Produk`, `Jumlah Order`, Harga, Total, COUNT(*) as JumlahDuplikat
FROM
    data_penjualan
GROUP BY
    Tanggal, `Jenis Produk`, `Jumlah Order`, Harga, Total
HAVING
    JumlahDuplikat > 1;
# Menghapus duplikasi (Mempertahankan satu versi)
CREATE TABLE temp_unique_penjualan AS
SELECT DISTINCT *FROM data_penjualan;

DROP TABLE data_penjualan;

ALTER TABLE temp_unique_penjualan
RENAME TO data_penjualan;

SELECT COUNT(*) FROM data_penjualan;

# Fokus pada kolom yang berpotensi memiliki masalah, terutama kolom teks seperti Jenis Produk
# Memahami Unik Value dan Frekuensinya
SELECT `Jenis Produk`, COUNT(*) AS JumlahKemunculan
FROM data_penjualan
GROUP BY `Jenis Produk`
ORDER BY `JumlahKemunculan` DESC;
# Langkah-langkah Pembersihan
# 1. Standardisasi (menambah spasi, mengubah ejaan, mengelompokkan)
-- 1. Standardisasi Duplex310 ke Dupleks 310 (mengubah 'x' menjadi 'ks' dan menambah spasi)
UPDATE data_penjualan
SET `Jenis Produk` = 'Dupleks 310'
WHERE `Jenis Produk` = 'Duplex310';
-- 2. Standardisasi SISAKERTAS ke Sisa Kertas (menambah spasi)
UPDATE data_penjualan
SET `Jenis Produk` = 'Sisa Kertas'
WHERE `Jenis Produk` = 'SISAKERTAS';
-- 3. Mengklasifikasikan KertasSisaIvory300 ke Ivory 300
UPDATE data_penjualan
SET `Jenis Produk` = 'Ivory 300'
WHERE `Jenis Produk` = 'KertasSisaIvory300';
-- 4. Standardisasi GRESPROFF ke Greaseproof
UPDATE data_penjualan
SET `Jenis Produk` = 'Greaseproof'
WHERE `Jenis Produk` = 'GRESSPROFF';
# 2. Hapus Baris yang Tidak Valid (DELETE)
DELETE FROM data_penjualan
WHERE `Jenis Produk` IN (
    '245',
    'PTSARIINDAH',
    'CEMERLANGINDAHSELARAS',
    'PTSariIndahPackagingIndustry'
);
# 3. Standardisasi Lanjut
UPDATE data_penjualan SET `Jenis Produk` = 'Dupleks 310' WHERE `Jenis Produk` = 'Dupleks310';
UPDATE data_penjualan SET `Jenis Produk` = 'Ivory 230' WHERE `Jenis Produk` = 'Ivory230';
UPDATE data_penjualan SET `Jenis Produk` = 'Craft Laminasi 290' WHERE `Jenis Produk` = 'CraftLaminasi290';
UPDATE data_penjualan SET `Jenis Produk` = 'Dupleks 350' WHERE `Jenis Produk` = 'Dupleks350';
UPDATE data_penjualan SET `Jenis Produk` = 'Foodpak Matte 245' WHERE `Jenis Produk` = 'FoodpakMatte245';
UPDATE data_penjualan SET `Jenis Produk` = 'Ivory 270' WHERE `Jenis Produk` = 'Ivory270';
UPDATE data_penjualan SET `Jenis Produk` = 'Ivory 250' WHERE `Jenis Produk` = 'Ivory250';
UPDATE data_penjualan SET `Jenis Produk` = 'Craft Foodpak 290' WHERE `Jenis Produk` = 'CraftFoodpak290';
UPDATE data_penjualan SET `Jenis Produk` = 'Dupleks 270' WHERE `Jenis Produk` = 'Dupleks270';
UPDATE data_penjualan SET `Jenis Produk` = 'Ivory 300' WHERE `Jenis Produk` = 'Ivory300';
UPDATE data_penjualan SET `Jenis Produk` = 'Ivory 350' WHERE `Jenis Produk` = 'Ivory350';
UPDATE data_penjualan SET `Jenis Produk` = 'Foodpak Glossy 260' WHERE `Jenis Produk` = 'Foodpak260Glossy';
UPDATE data_penjualan SET `Jenis Produk` = 'Foodpak Matte 260' WHERE `Jenis Produk` = 'Foodpak260Matte';
UPDATE data_penjualan SET `Jenis Produk` = 'Craft 310' WHERE `Jenis Produk` = 'Craft310';
UPDATE data_penjualan SET `Jenis Produk` = 'Dupleks 310 P' WHERE `Jenis Produk` = 'Dupleks310P';
UPDATE data_penjualan SET `Jenis Produk` = 'Foodpak 245' WHERE `Jenis Produk` = 'Foodpak245';
UPDATE data_penjualan SET `Jenis Produk` = 'Craft Laminasi' WHERE `Jenis Produk` = 'CraftLaminasi';
UPDATE data_penjualan SET `Jenis Produk` = 'Dupleks 400' WHERE `Jenis Produk` = 'Dupleks400';
UPDATE data_penjualan SET `Jenis Produk` = 'Foodpak Glossy 320' WHERE `Jenis Produk` = 'FoodpakGlossy320';
UPDATE data_penjualan SET `Jenis Produk` = 'Foodpak 260' WHERE `Jenis Produk` = 'Foodpak260';
UPDATE data_penjualan SET `Jenis Produk` = 'Dupleks Laminating 270' WHERE `Jenis Produk` = 'Dupleks270Laminating';
UPDATE data_penjualan SET `Jenis Produk` = 'Craft Biasa 310' WHERE `Jenis Produk` = 'CraftBiasa310';
UPDATE data_penjualan SET `Jenis Produk` = 'Craft Packaging 8' WHERE `Jenis Produk` = 'CraftPackaging8';
UPDATE data_penjualan SET `Jenis Produk` = 'Dupleks 350 P' WHERE `Jenis Produk` = 'Dupleks350P';
UPDATE data_penjualan SET `Jenis Produk` = 'Foodpak Matte 295' WHERE `Jenis Produk` = 'FoodpakMatte295';
UPDATE data_penjualan SET `Jenis Produk` = 'Foodpak Glossy 260' WHERE  `Jenis Produk` = 'FoodpakGlossy260';
UPDATE data_penjualan SET `Jenis Produk` = 'Kertas Stiker' WHERE `Jenis Produk` = 'KertasStiker';
UPDATE data_penjualan SET `Jenis Produk` = 'Craft 290' WHERE `Jenis Produk` = 'Craft290';
UPDATE data_penjualan SET `Jenis Produk` = 'Craft Foodpak' WHERE `Jenis Produk` = 'CraftFoodpak';
UPDATE data_penjualan SET `Jenis Produk` = 'Craft Laminasi 290' WHERE `Jenis Produk` = 'Craft290Laminasi';
UPDATE data_penjualan SET `Jenis Produk` = 'Konstruk 150gsm' WHERE `Jenis Produk` = 'Kinstruk150gsm';
UPDATE data_penjualan SET `Jenis Produk` = 'Craft 270' WHERE `Jenis Produk` = 'Craft270';
UPDATE data_penjualan SET `Jenis Produk` = 'Foodpak Matte 245' WHERE `Jenis Produk` = 'Foodpak245Matte';
UPDATE data_penjualan SET `Jenis Produk` = 'Foodpak Matte' WHERE `Jenis Produk` = 'FoodpakMatte';
UPDATE data_penjualan SET `Jenis Produk` = 'Stiker Kertas' WHERE `Jenis Produk` = 'StikerKertas';
UPDATE data_penjualan SET `Jenis Produk` = 'Foodpak Glossy' WHERE `Jenis Produk` = 'FoodpakGlossy';
UPDATE data_penjualan SET `Jenis Produk` = 'Konstruk 130gsm' WHERE `Jenis Produk` = 'Kinstruk130';
UPDATE data_penjualan SET `Jenis Produk` = 'Konstruk 250gsm' WHERE `Jenis Produk` = 'Kinstruk250';
UPDATE data_penjualan SET `Jenis Produk` = 'Craft 275' WHERE `Jenis Produk` = 'Craft275';
UPDATE data_penjualan SET `Jenis Produk` = 'Ivory 230 + Laminasi Doff' WHERE `Jenis Produk` = 'Ivory230+LaminasiDoff';
UPDATE data_penjualan SET `Jenis Produk` = 'Greaseproof 40gram' WHERE `Jenis Produk` = 'GreaseProof40';
UPDATE data_penjualan SET `Jenis Produk` = 'Foodpak Matte 295' WHERE `Jenis Produk` = 'Foodpak295Matte';
UPDATE data_penjualan SET `Jenis Produk` = 'Ivory 250 + Laminasi' WHERE `Jenis Produk` = 'Ivory250+Laminasi';
UPDATE data_penjualan SET `Jenis Produk` = 'Craft Laminasi 8' WHERE `Jenis Produk` = 'CraftLaminasi8';
UPDATE data_penjualan SET `Jenis Produk` = 'Dupleks Eplex 270' WHERE `Jenis Produk`  = 'Dupleks270Eplex';
UPDATE data_penjualan SET `Jenis Produk` = 'Kertas Stiker A3' WHERE `Jenis Produk` = 'KertasStikerA3';
UPDATE data_penjualan SET `Jenis Produk` = 'Foodpak 295' WHERE `Jenis Produk` = 'Foodpak295';
UPDATE data_penjualan SET `Jenis Produk` = 'Craft Biasa 275' WHERE `Jenis Produk`  = 'Craft275Biasa';
UPDATE data_penjualan SET `Jenis Produk` = 'Greaseproof 40gram' WHERE `Jenis Produk` = 'Greaseproof40gram';
UPDATE data_penjualan SET `Jenis Produk` = 'Kertas Folio' WHERE `Jenis Produk`  = 'KertasFolio';
UPDATE data_penjualan SET `Jenis Produk` = 'Craft Foodpak Laminasi 290' WHERE `Jenis Produk` = 'CraftFoodpak290Laminasi';
UPDATE data_penjualan SET `Jenis Produk` = 'Ivory 210' WHERE `Jenis Produk` = 'Ivory210';
UPDATE data_penjualan SET `Jenis Produk` = 'Greaseproof Plano' WHERE `Jenis Produk` = 'GreaseProofPlano';
UPDATE data_penjualan SET `Jenis Produk` = 'Konstruk 260gsm' WHERE `Jenis Produk` = 'Kinstruk260';
UPDATE data_penjualan SET `Jenis Produk` = 'Greaseproof 40gram' WHERE `Jenis Produk` = 'Greaseproof40';
UPDATE data_penjualan SET `Jenis Produk` = 'Ivory 230 + Laminasi Alas' WHERE `Jenis Produk` = 'Ivory230+LaminasiAlas';
UPDATE data_penjualan SET `Jenis Produk` = 'Ivory 230' WHERE `Jenis Produk` = 'Ivory230GC';
UPDATE data_penjualan SET `Jenis Produk` = 'Craft 290 Laminasi' WHERE `Jenis Produk` = 'Craft290Laminasi8';
UPDATE data_penjualan SET `Jenis Produk` = 'Dupleks 350 IK' WHERE `Jenis Produk`  = 'Dupleks350IK';
UPDATE data_penjualan SET `Jenis Produk` = 'Stiker A3' WHERE `Jenis Produk` = 'StikerA3';
UPDATE data_penjualan SET `Jenis Produk` = 'Dupleks Eplex 310' WHERE `Jenis Produk`  = 'Dupleks310Eplex';
UPDATE data_penjualan SET `Jenis Produk` = 'Craft 300' WHERE `Jenis Produk` = 'Craft300';
UPDATE data_penjualan SET `Jenis Produk` = 'Craft Foodpak 290' WHERE `Jenis Produk` = 'Craft290Foodpak';
UPDATE data_penjualan SET `Jenis Produk` = 'Dupleks 310 IK' WHERE `Jenis Produk` = 'Dupleks310IK';
UPDATE data_penjualan SET `Jenis Produk` = 'Bowl 650ml' WHERE `Jenis Produk` = 'Bowl650mlCIS';
UPDATE data_penjualan SET `Jenis Produk` = 'Craft 270' WHERE `Jenis Produk` = 'Craf270';
UPDATE data_penjualan SET `Jenis Produk` = 'Bowl 800ml' WHERE `Jenis Produk` = 'BOWL800ML';
UPDATE data_penjualan SET `Jenis Produk` = 'Ivory Matte 260' WHERE `Jenis Produk` = 'Ivory260Matte';
UPDATE data_penjualan SET `Jenis Produk` = 'Paper Cup 8 Oz' WHERE `Jenis Produk`  = 'PaperCup8Oz';
UPDATE data_penjualan SET `Jenis Produk` = 'Craft Foodpak 290' WHERE `Jenis Produk` = 'CraftFoodpak2900';
UPDATE data_penjualan SET `Jenis Produk` = 'Greaseproof 32gram' WHERE `Jenis Produk` = 'GreaseProof32gram';
UPDATE data_penjualan SET `Jenis Produk` = 'Ivory 230 + Laminating' WHERE `Jenis Produk`  = 'Ivory230+Laminating';
UPDATE data_penjualan SET `Jenis Produk` = 'HVS Hijau' WHERE `Jenis Produk` = 'HVS HIJAU';
UPDATE data_penjualan SET `Jenis Produk` = 'Konstruk 150gsm' WHERE `Jenis Produk` = 'Kinstruk150';
UPDATE data_penjualan SET `Jenis Produk` = 'Ivory Matte 245' WHERE `Jenis Produk` = 'Ivory245Matte';
UPDATE data_penjualan SET `Jenis Produk` = 'Greaseproof 40gram' WHERE `Jenis Produk` = 'Greseproof40';
UPDATE data_penjualan SET `Jenis Produk` = 'Foodpak Glossy 260' WHERE `Jenis Produk` = '260Glossy';
UPDATE data_penjualan SET `Jenis Produk` = 'Konstruk 150gsm' WHERE `Jenis Produk` = 'Konstruk 150';
UPDATE data_penjualan SET `Jenis Produk` = 'Konstruk 130gsm' WHERE `Jenis Produk` = 'Konstruk 130';
UPDATE data_penjualan SET `Jenis Produk` = 'Konstruk 250gsm' WHERE `Jenis Produk` = 'Konstruk 250';
UPDATE data_penjualan SET `Jenis Produk` = 'Konstruk 260gsm' WHERE `Jenis Produk`  = 'Konstruk 260';
UPDATE data_penjualan SET `Jenis Produk` = 'Craft Laminasi 290' WHERE `Jenis Produk` = 'Craft 290 Laminasi';

SELECT `Jenis Produk`, COUNT(*) AS JumlahKemunculan
FROM data_penjualan
GROUP BY `Jenis Produk`
ORDER BY `JumlahKemunculan` DESC;

# TAHAP ANALISIS DATA
# Analisis Produk Terlaris
# 1. Produk terlaris berdasarkan jumlah order (Unit Terjual)
# Ini menunjukkan produk mana yang paling banyak dipesan dalam bentuk unit atau kuantitas
SELECT
    `Jenis Produk`,
    SUM(`Jumlah Order`) AS TotalUnitTerjual
FROM
    data_penjualan
GROUP BY
    `Jenis Produk`
ORDER BY
    TotalUnitTerjual DESC
LIMIT 10; -- Menampilkan 10 produk terlaris berdasarkan unit
# 2. Produk Terlaris Berdasarkan Total (Pendapatan/Omset):
# Ini menunjukkan produk mana yang paling banyak menghasilkan uang bagi perusahaan
SELECT
    `Jenis Produk`,
    SUM(Total) AS TotalPendapatan
FROM
    data_penjualan
GROUP BY
    `Jenis Produk`
ORDER BY
    TotalPendapatan DESC
LIMIT 20; -- Menampilkan 10 produk terlaris berdasarkan pendapatan

# Analisis Tren Penjualan dari Waktu ke Waktu
# a. Total Penjualan (Pendapatan) per Bulan
# Melihat total penjualan (pendapatan) atau total unit terjual per periode waktu, misalnya per bulan atau per tahun
SELECT
    DATE_FORMAT(Tanggal, '%Y-%m') AS TahunBulan, -- Format tanggal menjadi 'YYYY-MM'
    SUM(Total) AS TotalPendapatanBulanan
FROM
    data_penjualan
GROUP BY
    TahunBulan
ORDER BY
    TahunBulan ASC; -- Urutkan dari bulan paling lama ke paling baru
# b. Total Unit Terjual per Bulan
#  Ini memberikan gambaran yang jelas tentang bagaimana volume penjualan (jumlah unit) berubah dari bulan ke bulan
SELECT
    DATE_FORMAT(Tanggal, '%Y-%m') AS TahunBulan,
    SUM(`Jumlah Order`) AS TotalUnitTerjualBulanan
FROM
    data_penjualan
GROUP BY
    TahunBulan
ORDER BY
    TahunBulan ASC;
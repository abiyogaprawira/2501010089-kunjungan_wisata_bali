-- 04_query_analitik.sql — Verifikasi dan query analitik Pertemuan 11 (SQLite)
-- DB Browser: letakkan kursor pada satu query lalu Shift+F5. Hasil tampil di panel bawah.

-- V. Verifikasi integritas referensial (semua harus 0)
SELECT 'transaksi tanpa destinasi valid' AS pemeriksaan, COUNT(*) AS n
FROM transaksi t LEFT JOIN destinasi d ON d.id_destinasi = t.id_destinasi WHERE d.id_destinasi IS NULL
UNION ALL
SELECT 'ulasan tanpa transaksi valid', COUNT(*)
FROM ulasan u LEFT JOIN transaksi t ON t.id_transaksi = u.id_transaksi WHERE t.id_transaksi IS NULL
UNION ALL
SELECT 'pendapatan negatif', COUNT(*) FROM transaksi WHERE pendapatan < 0;

-- Q1. Peringkat destinasi berdasarkan pendapatan (JOIN + GROUP BY + window function RANK)
SELECT d.kategori, d.nama AS destinasi, COUNT(*) AS n_transaksi,
       SUM(t.jumlah_pengunjung) AS total_pengunjung,
       ROUND(SUM(t.pendapatan) / 1000000.0, 2) AS pendapatan_juta,
       RANK() OVER (ORDER BY SUM(t.pendapatan) DESC) AS peringkat
FROM transaksi t JOIN destinasi d ON d.id_destinasi = t.id_destinasi
GROUP BY d.kategori, d.nama
ORDER BY peringkat;

-- Q2. Pengunjung per bulan dan selisih dari bulan sebelumnya (LAG)
SELECT bulan, pengunjung, pengunjung - LAG(pengunjung) OVER (ORDER BY bulan) AS selisih
FROM (SELECT strftime('%Y-%m', tanggal) AS bulan, SUM(jumlah_pengunjung) AS pengunjung
      FROM transaksi GROUP BY 1)
ORDER BY bulan;

-- Q3. Komposisi asal pengunjung per kategori (persen dalam kategori, PARTITION BY)
SELECT d.kategori, t.asal_pengunjung, SUM(t.jumlah_pengunjung) AS pengunjung,
       ROUND(100.0 * SUM(t.jumlah_pengunjung)
             / SUM(SUM(t.jumlah_pengunjung)) OVER (PARTITION BY d.kategori), 1) AS persen
FROM transaksi t JOIN destinasi d ON d.id_destinasi = t.id_destinasi
GROUP BY d.kategori, t.asal_pengunjung
ORDER BY d.kategori, t.asal_pengunjung;

-- Q4. Pendapatan per pengunjung tiap destinasi
SELECT d.nama AS destinasi,
       ROUND(1.0 * SUM(t.pendapatan) / SUM(t.jumlah_pengunjung), 0) AS pendapatan_per_pengunjung
FROM transaksi t JOIN destinasi d ON d.id_destinasi = t.id_destinasi
GROUP BY d.nama
ORDER BY pendapatan_per_pengunjung DESC;

-- Q5. Kumulatif pengunjung per destinasi (running total), 3 transaksi terakhir tiap destinasi
SELECT destinasi, tanggal, jumlah_pengunjung, kumulatif
FROM (SELECT d.nama AS destinasi, t.tanggal, t.jumlah_pengunjung,
             SUM(t.jumlah_pengunjung) OVER (PARTITION BY d.nama ORDER BY t.tanggal) AS kumulatif,
             ROW_NUMBER() OVER (PARTITION BY d.nama ORDER BY t.tanggal DESC) AS rn
      FROM transaksi t JOIN destinasi d ON d.id_destinasi = t.id_destinasi)
WHERE rn <= 3
ORDER BY destinasi, tanggal;

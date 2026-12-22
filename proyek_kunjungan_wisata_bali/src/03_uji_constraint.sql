-- 03_uji_constraint.sql — Uji constraint Pertemuan 11 (SQLite)
-- Jalankan SETELAH 01_skema.sql dan 02_muat_data.sql.
-- DB Browser: letakkan kursor pada SATU pernyataan lalu tekan Shift+F5 (Execute current line).
-- F5 (Execute all) berhenti di error pertama, sehingga uji berikutnya tidak berjalan.
-- Setiap pernyataan SEHARUSNYA GAGAL. Bila ada yang berhasil, skema perlu diperiksa.
-- Pastikan tab Edit Pragmas → Foreign Keys tercentang.

-- 1. kategori di luar daftar (CHECK)
INSERT INTO destinasi (nama, kategori) VALUES ('Uji A', 'Belanja');

-- 2. nama destinasi kembar (UNIQUE)
INSERT INTO destinasi (nama, kategori) VALUES ('Tanah Lot', 'Pura');

-- 3. latitude di luar rentang (CHECK)
INSERT INTO destinasi (nama, kategori, latitude) VALUES ('Uji B', 'Alam', 999);

-- 4. destinasi tidak ada (FOREIGN KEY)
INSERT INTO transaksi (id_destinasi, tanggal, asal_pengunjung, jumlah_pengunjung) VALUES (999, '2026-01-01', 'Domestik', 10);

-- 5. jumlah pengunjung nol (CHECK)
INSERT INTO transaksi (id_destinasi, tanggal, asal_pengunjung, jumlah_pengunjung) VALUES (1, '2026-01-01', 'Domestik', 0);

-- 6. jumlah pengunjung berupa teks (CHECK typeof); tanpa typeof(), SQLite MENERIMA nilai ini
INSERT INTO transaksi (id_destinasi, tanggal, asal_pengunjung, jumlah_pengunjung) VALUES (1, '2026-01-01', 'Domestik', 'banyak');

-- 7. asal pengunjung belum dinormalisasi (CHECK)
INSERT INTO transaksi (id_destinasi, tanggal, asal_pengunjung, jumlah_pengunjung) VALUES (1, '2026-01-01', 'Asing', 10);

-- 8. format tanggal salah (CHECK GLOB)
INSERT INTO transaksi (id_destinasi, tanggal, asal_pengunjung, jumlah_pengunjung) VALUES (1, '05/03/2026', 'Domestik', 10);

-- 9. tanggal kosong (NOT NULL)
INSERT INTO transaksi (id_destinasi, tanggal, asal_pengunjung, jumlah_pengunjung) VALUES (1, NULL, 'Domestik', 10);

-- 10. hapus destinasi yang masih punya transaksi (ON DELETE RESTRICT)
DELETE FROM destinasi WHERE nama = 'Sanur';

[README (3).md](https://github.com/user-attachments/files/36717432/README.3.md)
# Proyek Kunjungan Wisata Bali

Pipeline akuisisi dan manajemen data kunjungan wisata Bali, mulai dari data mentah, pembersihan, transformasi, dataset final berversi, basis data SQLite, hingga dokumen JSON.

Praktikum **BIFP-243 Akuisisi dan Manajemen Data**, Program Studi Informatika INSTIKI.
Dosen: Dr. I Gede Totok Suryawan, S.Kom., M.T.

> Seluruh data adalah **data fiktif** untuk pembelajaran dan tidak memuat data pribadi.

## Ringkasan Dataset

| Item | Keterangan |
|---|---|
| Versi terbaru | 1.0.1 (`data/final/dataset_kunjungan_wisata_v1.0.1.csv`) |
| Ukuran | 60 record, 26 kolom |
| Periode | 1 Januari s.d. 1 Maret 2026 |
| Destinasi | Pantai Kuta, Sanur (Pantai), Tanah Lot (Pura), Ubud Palace (Budaya) |
| Asal pengunjung | Domestik, Mancanegara |
| Lisensi dataset | CC BY-NC 4.0 |

## Alur Pipeline

```
data/raw  →  08 Cleaning  →  09 Transformasi  →  10 Dataset Final  →  11 SQLite  →  12 JSON
(69 baris)    (60 baris)       (26 kolom)          (v1.0.1)           (3 tabel)
```

| No | Notebook (`notebooks/`) | Masukan | Keluaran utama |
|---|---|---|---|
| 1 | `08_cleaning.ipynb` | `data/raw/transaksi_wisata_raw_2026-12-11.csv` | `data/interim/transaksi_bersih.csv`, `docs/cleaning_log.csv`, log di `logs/` |
| 2 | `09_transformasi.ipynb` | `data/interim/transaksi_bersih.csv` | `data/processed/` (CSV, Parquet, wide/long), `docs/mapping_kategori.json`, `docs/scaler_params.json`, `docs/catatan_transformasi.json`, grafik tren |
| 3 | `10_dataset_final.ipynb` | `data/processed/transaksi_transformed.csv` | Dataset v1.0.0 dan v1.0.1, `docs/data_dictionary.csv`, `docs/metadata.json`, `docs/CHANGELOG.md` |
| 4 | `11_sqlite.ipynb` | Dataset v1.0.1, `src/*.sql` | `data/final/kunjungan_wisata.db`, `docs/hasil_uji_constraint.csv` |
| 5 | `12_nosql_json.ipynb` | `data/raw/destinasi.json`, `destinasi_contoh.xml`, basis data SQLite | Dokumen JSON di `data/interim/`, `docs/ringkasan_rating_destinasi.csv`, `docs/ringkasan_hibrida.csv` |

Jalankan notebook **berurutan**, karena tiap tahap memakai hasil tahap sebelumnya.

## Struktur Folder

```
proyek_kunjungan_wisata_bali/
├── data/
│   ├── raw/          Data mentah + provenance (READ-ONLY)
│   ├── interim/      Data bersih dan dokumen JSON kerja
│   ├── processed/    Hasil transformasi
│   └── final/        Dataset berversi dan basis data SQLite
├── docs/             Data dictionary, metadata, changelog, ERD, ringkasan
├── logs/             Log pipeline
├── notebooks/        Notebook 08 sampai 12
├── reports/figures/  Grafik hasil analisis
└── src/              Skrip SQL
```

## Cara Menjalankan

**Kebutuhan:** Python 3, Jupyter, `pandas`, `numpy`, `matplotlib`, `pyarrow` (untuk Parquet). `ipywidgets` opsional, untuk form CRUD di notebook 12.

```bash
pip install jupyter pandas numpy matplotlib pyarrow ipywidgets
```

**Lokal (Jupyter / Anaconda / VS Code):** buka notebook dari folder `notebooks/`, lalu jalankan sel berurutan. Sel "Langkah 0" khusus Colab dapat dilewati.

**Google Colab:**
1. Ekstrak ZIP, lalu unggah folder proyek ke Google Drive.
2. Buka notebook dengan Google Colaboratory.
3. Sesuaikan `FOLDER_PROYEK` pada sel Langkah 0, misalnya `/content/drive/MyDrive/proyek_kunjungan_wisata_bali`.
4. Izinkan akses Drive, lalu jalankan sel berurutan.

## Pembersihan dan Transformasi

**Pembersihan** (rincian di `docs/cleaning_log.csv`):
- Menyeragamkan nama kolom ke `snake_case` dan menghapus kolom kosong
- Menghapus duplikat baris dan duplikat ID transaksi
- Menyeragamkan nama destinasi, kategori, dan format tanggal
- Mengubah angka bertipe teks (misalnya `Rp 4.911.723`) menjadi integer
- Menghapus baris tidak valid

**Transformasi** (18 kolom turunan):
- Normalisasi asal pengunjung, nilai asli disimpan di `asal_pengunjung_raw`
- Komponen waktu: tahun, bulan, kuartal, hari, minggu, akhir pekan, hari libur, *high season*
- Teks ulasan: pembersihan, penghapusan *stopword*, jumlah kata
- Fitur analisis: pendapatan per pengunjung, segmen keramaian, rata-rata bergerak, selisih pengunjung
- Skala numerik: min-max dan z-score

Arti setiap kolom ada di `docs/data_dictionary.csv`.

## Basis Data SQLite

Berkas: `data/final/kunjungan_wisata.db`

| Tabel | Jumlah baris | Keterangan |
|---|---|---|
| `destinasi` | 4 | Tabel induk |
| `transaksi` | 60 | Merujuk `destinasi` |
| `ulasan` | 60 | Merujuk `transaksi` |

| Skrip (`src/`) | Fungsi |
|---|---|
| `01_skema.sql` | Membuat tabel dan constraint (**menghapus tabel lama beserta isinya**) |
| `02_muat_data.sql` | Memuat data contoh |
| `03_uji_constraint.sql` | 10 pernyataan uji yang seharusnya ditolak |
| `04_query_analitik.sql` | Verifikasi integritas dan 5 query analitik |

Di DB Browser for SQLite, jalankan `01` lalu `02`. Untuk `03`, jalankan pernyataan satu per satu.

## Catatan dan Keterbatasan

- Data hanya mencakup Januari sampai awal Maret 2026, sehingga tidak bisa dipakai menyimpulkan pola musiman tahunan.
- Bulan Maret hanya berisi 1 hari, jadi penurunan di bulan itu bukan berarti kunjungan turun.
- `high_season` selalu `False` pada periode ini.
- `delta_pengunjung` kosong pada baris pertama karena belum ada pembanding.
- Daftar hari libur pada notebook 09 baru berisi Tahun Baru.

## Aturan Proyek

- Berkas di `data/raw/` tidak boleh diedit atau ditimpa. Gunakan checksum pada berkas provenance untuk memeriksanya.
- Jangan menulis API key atau password di notebook.
- Penamaan berkas: huruf kecil, garis bawah, tanggal `YYYY-MM-DD` untuk data mentah, versi `vX.Y.Z` untuk dataset final.

## Penyusun

- Nama: I Made Bagus Abiyoga Prawira
- NIM: 2501010089
- Email: abiyogaprawira@gmail.com

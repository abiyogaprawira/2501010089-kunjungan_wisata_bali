# Proyek Kunjungan Wisata Bali — dari Data Mentah sampai Dataset Final

BIFP-243 Akuisisi dan Manajemen Data · Program Studi Informatika INSTIKI
Dosen: Dr. I Gede Totok Suryawan, S.Kom., M.T. · @igets.suryawan

> Seluruh data dalam proyek ini adalah **data contoh fiktif** untuk praktikum (tidak memuat data pribadi).

## Kondisi awal proyek
Di awal, hanya `data/raw/` yang berisi data. Folder lain masih kosong dan akan terisi saat notebook dijalankan **berurutan**.

```
Proyek_Kunjungan_Wisata_Bali/
├── data/
│   ├── raw/          transaksi_wisata_raw_2026-12-11.csv   (69 baris, kotor, READ-ONLY)
│   │                 transaksi_wisata_raw_2026-12-11.provenance.json
│   │                 event_budaya_latihan.csv              (data latihan)
│   ├── interim/      ← diisi 08_cleaning
│   ├── processed/    ← diisi 09_transformasi
│   └── final/        ← diisi 10_dataset_final dan 11_sqlite
├── docs/             erd_contoh.png (+ dokumentasi yang dibuat notebook)
├── src/              01_skema.sql … 04_query_analitik.sql
├── notebooks/        08_cleaning → 09_transformasi → 10_dataset_final → 11_sqlite
├── reports/figures/
└── logs/
```

## Urutan menjalankan

| No | Notebook | Masukan | Keluaran utama |
|---|---|---|---|
| 1 | `08_cleaning.ipynb` | `data/raw/transaksi_wisata_raw_2026-12-11.csv` | `data/interim/transaksi_bersih.csv` (60 baris), `docs/cleaning_log.csv` |
| 2 | `09_transformasi.ipynb` | `data/interim/transaksi_bersih.csv` | `data/processed/transaksi_transformed.csv` (26 kolom), wide/long, `docs/mapping_kategori.json`, `docs/scaler_params.json` |
| 3 | `10_dataset_final.ipynb` | `data/processed/transaksi_transformed.csv` | `data/final/dataset_kunjungan_wisata_v1.0.0.csv` & `v1.0.1.csv`, `docs/data_dictionary.csv`, `docs/metadata.json`, `docs/CHANGELOG.md` |
| 4 | `11_sqlite.ipynb` | `data/final/dataset_kunjungan_wisata_v1.0.1.csv` | `data/final/kunjungan_wisata.db`, `docs/hasil_uji_constraint.csv` |

Notebook sudah berisi contoh output hasil eksekusi, sehingga hasil Anda bisa dicocokkan.

## Menjalankan di Google Colab + Google Drive
1. Ekstrak ZIP, lalu unggah folder `Proyek_Kunjungan_Wisata_Bali` ke Google Drive, misalnya ke `My Drive/DAM/`.
2. Di Drive, klik kanan notebook → **Open with → Google Colaboratory**.
3. Pada sel **Langkah 0**, sesuaikan `FOLDER_PROYEK` (contoh: `/content/drive/MyDrive/DAM/Proyek_Kunjungan_Wisata_Bali`), jalankan, dan izinkan akses Drive.
4. Jalankan sel berikutnya berurutan. Hasil langsung tersimpan di Drive.

Di Jupyter/Anaconda/VS Code: buka notebook dari folder `notebooks/`. Sel Langkah 0 tidak berpengaruh di luar Colab.

## Aturan
- `data/raw/` **tidak boleh diedit atau ditimpa**. Checksum di berkas provenance dipakai untuk membuktikannya.
- Jangan menulis API key atau password di notebook.
- Nama berkas: huruf kecil, garis bawah, tanggal `YYYY-MM-DD` untuk data mentah, nomor versi `vX.Y.Z` untuk dataset final.

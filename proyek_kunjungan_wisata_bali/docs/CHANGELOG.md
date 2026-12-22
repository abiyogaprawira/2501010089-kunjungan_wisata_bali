# CHANGELOG Dataset Kunjungan Wisata

Format mengikuti Keep a Changelog; versi mengikuti Semantic Versioning (MAJOR.MINOR.PATCH).

## [1.0.1] - 2026-12-22
### Diperbaiki
- Nilai kolom `hari` diubah ke bahasa Indonesia (Senin-Minggu) atas permintaan pengguna.
- Struktur kolom tidak berubah (PATCH).

## [1.0.0] - 2026-12-22
### Ditambahkan
- Rilis awal: 60 record, 26 kolom, periode 2026-01-01 s.d. 2026-03-01.
- 18 kolom turunan hasil transformasi Pertemuan 9 (lihat docs/catatan_transformasi.json).
- Data dictionary, metadata, dan peta nama kolom.

### Catatan
- `asal_pengunjung` dinormalisasi dari 5 ejaan menjadi 2 kategori; nilai asli disimpan di `asal_pengunjung_raw`.
- `delta_pengunjung` kosong pada baris pertama (tidak ada hari pembanding).
- `high_season` selalu False karena cakupan hanya Januari-Maret.

## [Belum Dirilis]
### Rencana
- Penambahan data kuartal II 2026 (akan menjadi 1.1.0).

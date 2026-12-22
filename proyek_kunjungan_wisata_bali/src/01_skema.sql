-- 01_skema.sql — Skema Pertemuan 11 BIFP-243 (SQLite)
-- DB Browser for SQLite: tab Execute SQL → Open SQL file → pilih berkas ini → Execute all (F5 / Ctrl+Return)
-- lalu klik Write Changes (Ctrl+S). PERINGATAN: baris DROP menghapus tabel lama beserta isinya.
PRAGMA foreign_keys = ON;   -- SQLite baru memeriksa foreign key bila ini ON

DROP TABLE IF EXISTS ulasan;
DROP TABLE IF EXISTS transaksi;
DROP TABLE IF EXISTS destinasi;

-- ============ DESTINASI (tabel induk) ============
CREATE TABLE destinasi (
    id_destinasi INTEGER PRIMARY KEY AUTOINCREMENT,
    nama         TEXT    NOT NULL,
    kategori     TEXT    NOT NULL,
    kabupaten    TEXT,
    latitude     REAL,
    longitude    REAL,
    CONSTRAINT uq_destinasi_nama UNIQUE (nama),
    CONSTRAINT ck_destinasi_kategori CHECK (kategori IN ('Pantai','Pura','Budaya','Alam','Kuliner')),
    CONSTRAINT ck_destinasi_lat CHECK (latitude BETWEEN -90 AND 90),
    CONSTRAINT ck_destinasi_lon CHECK (longitude BETWEEN -180 AND 180)
);

-- ============ TRANSAKSI (anak dari destinasi) ============
CREATE TABLE transaksi (
    id_transaksi      INTEGER PRIMARY KEY AUTOINCREMENT,
    id_destinasi      INTEGER NOT NULL,
    tanggal           TEXT    NOT NULL,              -- format 'YYYY-MM-DD'
    asal_pengunjung   TEXT    NOT NULL,
    jumlah_pengunjung INTEGER NOT NULL,
    pendapatan        INTEGER NOT NULL DEFAULT 0,    -- rupiah bulat (hindari REAL untuk uang)
    CONSTRAINT fk_transaksi_destinasi FOREIGN KEY (id_destinasi)
        REFERENCES destinasi (id_destinasi) ON DELETE RESTRICT,
    CONSTRAINT ck_transaksi_asal CHECK (asal_pengunjung IN ('Domestik','Mancanegara')),
    CONSTRAINT ck_transaksi_jumlah CHECK (typeof(jumlah_pengunjung) = 'integer' AND jumlah_pengunjung > 0),
    CONSTRAINT ck_transaksi_pendapatan CHECK (pendapatan >= 0),
    CONSTRAINT ck_transaksi_tanggal CHECK (tanggal GLOB '[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]'
                                           AND tanggal >= '2020-01-01')
);

-- ============ ULASAN (anak dari transaksi) ============
CREATE TABLE ulasan (
    id_ulasan    INTEGER PRIMARY KEY AUTOINCREMENT,
    id_transaksi INTEGER NOT NULL,
    rating       INTEGER,
    teks         TEXT    NOT NULL,
    CONSTRAINT fk_ulasan_transaksi FOREIGN KEY (id_transaksi)
        REFERENCES transaksi (id_transaksi) ON DELETE CASCADE,
    CONSTRAINT ck_ulasan_rating CHECK (rating BETWEEN 1 AND 5)
);

-- ============ INDEX ============
-- PRIMARY KEY dan UNIQUE otomatis ber-index; FOREIGN KEY tidak.
CREATE INDEX idx_transaksi_tanggal   ON transaksi (tanggal);
CREATE INDEX idx_transaksi_destinasi ON transaksi (id_destinasi);
CREATE INDEX idx_ulasan_transaksi    ON ulasan (id_transaksi);

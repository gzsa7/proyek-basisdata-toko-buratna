# Proyek Basis Data: Penjualan Toko Kelontong Bu Ratna

Repositori ini berisi seluruh artefak perancangan, implementasi, audit mandiri, dan pembaruan skema basis data MySQL/MariaDB (`proyek_17250073`) yang dikerjakan secara langsung melalui **OpenCode CLI** tanpa aplikasi perantara maupun ORM.

## Informasi Akademik & Kelompok
* **Mata Kuliah:** Sistem Basis Data (Semester 3)
* **Program Studi:** Teknologi Informasi â€” Universitas Bina Sarana Informatika (UBSI) Kampus Cikarang
* **Database:** `proyek_17250073` (MariaDB `10.4.32` / InnoDB / `utf8mb4_unicode_ci`)
* **Perangkat Lunak:** OpenCode CLI, XAMPP (MySQL/MariaDB), phpMyAdmin

### Anggota Kelompok
| No | Nama Lengkap | NIM | Peran Presentasi |
|---:|---|---|---|
| 1 | Ghaza Abdilah Al Ghifary | 17250073 | Studi Kasus, Masalah Bisnis & Batasan Skema |
| 2 | Muhammad Faris Aprizal   | 17250068 | Instalasi OpenCode CLI & Koneksi Server MySQL |
| 3 | Nabila Mutiara Ramadhani | 17250261 | Pembentukan 9 Tabel InnoDB & Data Contoh |
| 4 | Siti Rahma Laily         | 17250527 | Arsitektur Relasi (ERD) & Solusi Kasus Bisnis |
| 5 | Claudia Natasya          | 17250578 | Audit Mandiri Database & Query Analitik |
| 6 | Adelia Putri Widodo      | 17250260 | Perubahan Struktur (`ALTER TABLE`) & Perbaikan Data (`UPDATE`) |

---

## Deskripsi Studi Kasus
Sistem basis data ini dirancang untuk mendukung operasional **Toko Kelontong Bu Ratna** dengan dua aktor pengguna utama: **Pemilik Warung (Bu Ratna)** dan bagian pencatatan **Kasir**.

Dua kebutuhan bisnis utama yang diselesaikan oleh arsitektur database ini:
1. **Riwayat Perubahan Harga & Penguncian Struk Lama:** Harga barang sembako dapat berubah beberapa kali dalam setahun. Setiap perubahan periode harga dicatat pada tabel `harga_produk`, sementara harga saat transaksi berlangsung disalin ke kolom `detail_pesanan.harga_satuan` sehingga nota lama tetap akurat meskipun harga barang naik di kemudian hari.
2. **Pembayaran di Muka & Cicilan Bertahap:** Pelanggan dapat membayar pesanan secara lunas di tempat, membayar uang muka (*DP*), maupun mencicil secara bertahap. Satu transaksi pada tabel `pesanan` dapat terhubung dengan beberapa catatan pembayaran pada tabel `pembayaran`.

---

## Struktur Skema Database (`proyek_17250073`)

Database terdiri dari **9 tabel InnoDB** yang dibangun berurutan dari tabel induk ke tabel anak dengan **9 Foreign Key eksplisit** (`ON DELETE RESTRICT`, `ON UPDATE CASCADE`):

| No | Nama Tabel | Jenis | Jumlah Baris | Keterangan & Relasi Utama |
|---:|---|---|---:|---|
| 1 | `pegawai` | Induk | 10 | Data pemilik (`pemilik`) dan petugas kasir (`kasir`) |
| 2 | `pelanggan` | Induk | 10 | Data identitas dan status pelanggan toko |
| 3 | `pemasok` | Induk | 10 | Data distributor/pemasok barang kelontong |
| 4 | `produk` | Induk | 10 | Katalog barang, satuan, dan stok terkini |
| 5 | `produk_pemasok` | Penghubung (M:N) | 14 | Tabel penghubung *many-to-many* antara `produk` dan `pemasok` dengan kunci komposit `(id_produk, id_pemasok)` |
| 6 | `harga_produk` | Anak (`produk`) | 20 | Riwayat harga jual per periode (`tanggal_mulai` â€“ `tanggal_berakhir`, status `aktif`/`arsip`) |
| 7 | `pesanan` | Anak (`pelanggan`, `pegawai`) | 10 | Header transaksi pesanan, status pesanan, status pembayaran, serta kolom `tanggal_jatuh_tempo` |
| 8 | `detail_pesanan` | Anak (`pesanan`, `produk`, `harga_produk`) | 39 | Rincian item belanja per transaksi beserta *snapshot* `harga_satuan` |
| 9 | `pembayaran` | Anak (`pesanan`) | 14 | Catatan transaksi pembayaran (`uang_muka`, `cicilan`, `pelunasan`) via `tunai`, `transfer`, atau `qris` |

---

## Tahapan Pengerjaan & Ringkasan Hasil

### 1. Pembangunan Skema & Data Contoh (`01-skema.txt`)
* Membuat database `proyek_17250073` secara langsung di MariaDB lokal.
* Membentuk 9 tabel InnoDB lengkap dengan `PRIMARY KEY`, tipe data uang `DECIMAL(12,2)`, tanggal `DATE`/`DATETIME`, dan `ENUM` untuk status.
* Mengisi minimal 10 baris data contoh yang saling terhubung pada setiap tabel (total 137 baris lintas 9 tabel).

### 2. Audit Mandiri & Temuan Kelemahan (`02-periksa.txt`)
Pemeriksaan *read-only* terhadap struktur dan data menghasilkan 3 temuan utama:
* **Piutang Lama Tanpa Jatuh Tempo:** Terdapat 5 pesanan dengan sisa tagihan berumur 266â€“468 hari (total piutang **Rp447.500**, terbesar atas nama Sari Wulandari sebesar **Rp173.000**), namun tabel `pesanan` belum memiliki kolom tanggal jatuh tempo.
* **Relasi Produk & Harga Terpisah:** `detail_pesanan` memiliki FK terpisah ke `id_produk` dan `id_harga` tanpa FK komposit `(id_produk, id_harga)`.
* **Validasi Periode Harga:** `harga_produk` baru memiliki *unique key* `(id_produk, tanggal_mulai)` tanpa batasan otomatis untuk mencegah rentang tanggal yang tumpang tindih.

### 3. Query Analitik, Perubahan Struktur & Perbaikan Data (`03-lanjutan.txt`)
* **Query Analitik (`JOIN` & `GROUP BY ... HAVING`):** Mengidentifikasi 5 pelanggan berutang dengan total piutang **Rp447.500**; produk yang paling sering dibeli secara agregat oleh kelompok pelanggan berutang adalah **Kopi Bubuk Sachet** sebanyak **18 unit** (10 unit oleh Dedi Kurniawan dan 8 unit oleh Hendra Gunawan).
* **Perubahan Struktur (`ALTER TABLE`):** Menambahkan kolom `tanggal_jatuh_tempo DATE NULL` setelah `tanggal_pesanan` pada tabel `pesanan` untuk mendukung pelacakan *aging* piutang.
* **Perbaikan Data (`UPDATE` Terbatas `WHERE`):** Memperbarui `status_pesanan` pada `id_pesanan = 9` (`TRX-20260310-009`) dari `diproses` menjadi `selesai` karena pesanan telah berumur 266 hari dan memiliki 3 catatan pembayaran, sementara `status_pembayaran` tetap `dicicil` (sisa utang Rp29.500).

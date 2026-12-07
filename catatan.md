 Catatan Proyek Basis Data: Penjualan — Toko Kelontong Bu Ratna

 Database: `proyek_17250073` (MariaDB 10.4.32 / InnoDB)
 Sesi OpenCode: `ses_dcfca3b89ffeYxc13lNB6qtjxA`
 Pengguna Sistem: Pemilik warung (Bu Ratna) dan bagian pencatatan kasir

 1. Ringkasan Skema & Solusi Kasus

Database dibangun langsung di MariaDB dengan 9 tabel InnoDB yang dibuat berurutan dari tabel induk ke tabel anak, dilengkapi `PRIMARY KEY` pada setiap tabel dan 9 `FOREIGN KEY` eksplisit (`ON DELETE RESTRICT`, `ON UPDATE CASCADE`):

1. Tabel Induk: `pegawai` (10 baris), `pelanggan` (10 baris), `pemasok` (10 baris), `produk` (10 baris).
2. Relasi Many-to-Many: `produk` $\leftrightarrow$ `pemasok` dijembatani oleh tabel penghubung `produk_pemasok` (14 baris) dengan kunci komposit `(id_produk, id_pemasok)`.
3. Penanganan Perubahan Harga: Riwayat periode harga disimpan pada `harga_produk` (20 baris), sementara saat transaksi terjadi, harga satuan disalin ke `detail_pesanan.harga_satuan` (39 baris) serta tetap merujuk `id_harga` agar struk lama tidak berubah saat harga naik.
4. Penanganan Pembayaran Bertahap: Tabel `pembayaran` (14 baris) terhubung ke `pesanan` (10 baris) untuk mencatat pembayaran uang muka (`uang_muka`), cicilan (`cicilan`), maupun pelunasan (`pelunasan`).



 2. Hasil Audit Mandiri (`02-periksa.txt`)

Pemeriksaan read-only mengonfirmasi bahwa seluruh perhitungan subtotal detail, total pesanan, dan nominal pembayaran tidak memiliki selisih aritmetika, namun ditemukan tiga kelemahan desain:

1. Piutang lama tanpa tanggal jatuh tempo: Terdapat 5 pesanan dengan sisa utang berumur 266 hingga 468 hari (total piutang Rp447.500, terbesar atas nama Sari Wulandari sebesar Rp173.000), tetapi belum ada kolom batas waktu pembayaran untuk membedakan cicilan aktif dan menunggak.
2. Relasi produk dan harga belum komposit: `detail_pesanan` memisahkan FK `id_produk` dan `id_harga`, sehingga secara skema belum mencegah pemasangan harga milik produk lain.
3. Periode harga belum bebas tumpang tindih: `harga_produk` baru memiliki unique key pada `(id_produk, tanggal_mulai)`, sehingga belum ada batasan otomatis jika rentang tanggal harga bertabrakan.



 3. Query Analitik & Tindak Lanjut Perbaikan (`03-lanjutan.txt`)

 Hasil Analisis Pelanggan Berutang: Dari 5 pelanggan yang memiliki total piutang Rp447.500, produk yang paling sering dibeli secara agregat adalah Kopi Bubuk Sachet (`P006`) sebanyak 18 unit (10 sachet oleh Dedi Kurniawan dan 8 sachet oleh Hendra Gunawan).
 Perubahan Struktur (`ALTER TABLE`): Menambahkan kolom `tanggal_jatuh_tempo DATE NULL` setelah kolom `tanggal_pesanan` pada tabel `pesanan` untuk mendukung pencatatan tenggat cicilan dan pelaporan aging piutang.
 Perbaikan Data (`UPDATE`): Memperbaiki status pesanan `TRX-20260310-009` (`id_pesanan = 9`) yang berumur 266 hari dengan 3 riwayat pembayaran dari `diproses` menjadi `selesai`, sementara `status_pembayaran` tetap `dicicil` karena sisa utang Rp29.500 masih berjalan.
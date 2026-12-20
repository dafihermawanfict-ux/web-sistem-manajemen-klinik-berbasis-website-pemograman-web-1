# KlinikCare — Sistem Manajemen Klinik

Aplikasi pembelajaran full-stack PHP 8 + MySQL untuk XAMPP. UI menggunakan HTML/CSS/JavaScript dan Chart.js. Seluruh data operasional disimpan di MySQL.

## Persyaratan
- XAMPP dengan Apache, MySQL/MariaDB, PHP 8.0+
- Ekstensi `pdo_mysql` aktif pada PHP
- Browser modern dan koneksi internet untuk Chart.js CDN serta Google Fonts (layout tetap berjalan jika font eksternal tidak tersedia).

## Instalasi di XAMPP
1. Ekstrak folder `sistem-manajemen-klinik` ke `C:\xampp\htdocs\`.
2. Buka XAMPP Control Panel, jalankan **Apache** dan **MySQL**.
3. Buka `http://localhost/phpmyadmin`.
4. Pilih menu **Import**, pilih `database/db_manajemen_klinik.sql`, lalu klik **Import**.
5. Periksa `config/database.php`. Default XAMPP: host `127.0.0.1`, database `db_manajemen_klinik`, user `root`, password kosong.
6. Buka `http://localhost/sistem-manajemen-klinik/`.
7. Login awal: **admin** / **password**.

## Modul
Dashboard, pasien, dokter, poli, jadwal dokter, pendaftaran, pemeriksaan, obat, resep, detail resep, pembayaran, laporan, dan manajemen pengguna (admin).

## Catatan fungsi
- CRUD memakai form PHP dan prepared statement PDO.
- Dashboard mengambil jumlah data dan grafik dari query MySQL.
- Pencarian tabel dilakukan di browser berdasarkan baris yang sedang ditampilkan.
- Password akun disimpan menggunakan `password_hash()` dan diverifikasi dengan `password_verify()`.
- Form POST dilindungi token CSRF.
- Data contoh disediakan agar dashboard tidak kosong.
- Data pasien pada proyek demo harus berupa data fiktif. Jangan gunakan untuk menyimpan rekam medis pasien nyata tanpa audit keamanan, kebijakan privasi, backup, dan kontrol akses yang sesuai.

## ERD
Lihat `database/ERD.md`.

## Pengembangan lanjutan yang disarankan
Untuk pemakaian klinik sesungguhnya, tambahkan otorisasi per modul (dokter hanya akses pasien yang ditangani), audit log, transaksi atomik untuk stok obat, validasi jadwal bentrok, pagination server-side, backup database, HTTPS, pembatasan percobaan login, dan pengujian keamanan.

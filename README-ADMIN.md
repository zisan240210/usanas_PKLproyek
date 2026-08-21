# PUSKANAS Website + MySQL Admin Panel

Versi ini mengubah sumber data utama website PUSKANAS menjadi **MySQL** dan menambahkan **panel admin PHP**. Struktur menu dan pola CRUD mengambil referensi dari project `pt-kar.rar`, tetapi menu, warna, dan data disesuaikan dengan kebutuhan website PUSKANAS.

## Fitur Panel Admin

- Dashboard ringkas
- Kompetisi
- Pengumuman
- Ekosistem Brand
- Kurasi Ajang
- Alasan Memilih PUSKANAS
- Mitra
- FAQ
- Testimoni
- Pengaturan Situs
- User Admin (khusus superadmin)
- Ganti password
- Login menggunakan PHP session
- Password menggunakan kolom `password` secara langsung sesuai database project ini
- Upload gambar dengan validasi MIME dan batas 5 MB
- Responsive sidebar untuk desktop dan mobile

## Data Website yang Sudah Dipindahkan ke MySQL

SQL awal sudah berisi data dari project PUSKANAS saat file ini dibuat:

- 8 kompetisi
- 6 pengumuman
- 5 brand
- 8 data kurasi
- 24 FAQ
- 6 testimoni
- 8 alasan memilih PUSKANAS
- 7 mitra

Website publik membaca data dari `api/data.php` sehingga perubahan admin dapat tampil tanpa mengedit file JavaScript data secara manual.

## Kebutuhan Server

- PHP 8.1 atau lebih baru
- MySQL 8 atau MariaDB 10.4+
- Ekstensi PHP `mysqli` dan `fileinfo`
- Web server Apache/Nginx/cPanel

> Penting: versi database/PHP ini **tidak dapat berjalan sebagai backend PHP di Vercel static hosting**. Untuk satu paket penuh, deploy ke hosting yang mendukung PHP + MySQL. Alternatifnya, frontend Vercel harus dipisahkan dari backend PHP pada server lain.

## Cara Instalasi di XAMPP (Lokal)

1. Letakkan folder project di `C:\xampp\htdocs\puskanas\`.
2. Jalankan Apache + MySQL dari XAMPP Control Panel.
3. Buka phpMyAdmin (`http://localhost/phpmyadmin`), buat database baru bernama `puskanas`.
4. Import file `database/puskanas_website.sql`.
5. **Buat file `config/env.php`** (salin dari `config/env.example.php`) dan isi:
   ```php
   define('DB_HOST', 'localhost');
   define('DB_NAME', 'puskanas');
   define('DB_USER', 'root');
   define('DB_PASS', '');          // Default XAMPP: kosong
   define('BASE_URL', 'http://localhost/puskanas');
   ```
6. Buka `http://localhost/puskanas/admin/login.php`.

## Cara Instalasi di Hostinger

1. Masuk ke **hPanel Hostinger > Databases > MySQL Databases**.
2. Buat database baru, catat nama database, username, dan password.
3. Buka **phpMyAdmin** dari hPanel, pilih database yang baru dibuat, lalu **Import** file `database/puskanas_website.sql`.
4. Upload semua file project ke folder `public_html/` (atau subfolder yang diinginkan) via **File Manager** atau **FTP**.
5. **Buat file `config/env.php`** di server (jangan di-upload dari lokal!) dengan isi:
   ```php
   <?php
   define('DB_HOST', 'localhost');
   define('DB_NAME', 'u123456_puskanas');   // sesuaikan
   define('DB_USER', 'u123456_admin');       // sesuaikan
   define('DB_PASS', 'passwordAnda');        // sesuaikan
   define('BASE_URL', 'https://domainanda.com');
   ```
6. Pastikan folder `assets/images/brand`, `assets/images/testimoni`, dan `assets/images/mitra` dapat ditulis oleh PHP (permission `755`).
7. Buka `https://domainanda.com/admin/login.php`.
8. Setelah login pertama, segera buka **Pengaturan > Ganti Password**.

> **Penting:** File `config/env.php` berisi credential database. Jangan pernah commit atau upload ke repositori publik. File ini sudah diblokir akses browser via `.htaccess`.

## Akun Awal

- Username: `superadmin`
- Password awal: `ptkar123`
- Role: `superadmin`

Password di SQL sudah tersimpan dalam bentuk bcrypt hash. **Ganti password setelah login pertama.**

## Penyimpanan Gambar dari Panel Admin

Gambar yang diunggah dari panel admin disimpan bersama aset gambar website:

- Brand: `assets/images/brand/`
- Testimoni: `assets/images/testimoni/`
- Mitra: `assets/images/mitra/`

Untuk database lama yang masih memiliki path `uploads/...`, jalankan sekali file `database/migrate-media-paths-to-assets.sql` setelah file project diperbarui.

## Integrasi Data Publik

Endpoint internal:

- `api/data.php?type=kompetisi`
- `api/data.php?type=pengumuman`
- `api/data.php?type=brand`
- `api/data.php?type=kurasi`
- `api/data.php?type=faq`
- `api/data.php?type=testimoni`
- `api/data.php?type=alasan`
- `api/data.php?type=mitra`
- `api/data.php?type=settings`

Endpoint mengeluarkan JavaScript `const` dengan nama yang sama seperti file data lama, sehingga renderer website lama tetap dapat digunakan dengan perubahan minimal.

## File Penting

- `database/puskanas_website.sql` — struktur database + seed data
- `config/db.php` — koneksi MySQL
- `admin/` — seluruh panel admin
- `api/data.php` — jembatan MySQL ke website publik
- `assets/js/database-content.js` — render pengumuman, alasan, dan mitra dari database
- `assets/js/settings-bind.js` — menerapkan URL dari Pengaturan Situs

## Catatan Brand Baru

Panel dapat menambahkan data brand baru. Jika brand baru harus memiliki halaman detail yang dapat diklik, buat juga file HTML detail di folder `brand/` lalu isi kolom **URL Halaman Detail**. Jika URL detail dikosongkan, card brand tetap dapat digunakan sebagai data tanpa halaman detail.

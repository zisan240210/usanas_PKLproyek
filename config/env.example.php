<?php
/**
 * KONFIGURASI DATABASE - CONTOH TEMPLATE
 * ========================================
 * 1. SALIN file ini menjadi "env.php" (tanpa kata "example")
 * 2. ISI nilai di bawah sesuai pengaturan database Anda
 * 3. JANGAN upload env.php ke git/repository publik
 *
 * Di Hostinger:
 *  - Buka hPanel > Databases > MySQL Databases
 *  - Catat nama database, username, dan password yang sudah dibuat
 *  - Nama database dan username biasanya berawalan "u123456_"
 */

// Host database (biasanya 'localhost' di Hostinger dan XAMPP)
define('DB_HOST', 'localhost');

// Nama database
// Contoh Hostinger: 'u123456_puskanas'
// Contoh XAMPP:     'puskanas'
define('DB_NAME', 'nama_database_anda');

// Username database
// Contoh Hostinger: 'u123456_admin'
// Contoh XAMPP:     'root'
define('DB_USER', 'username_database_anda');

// Password database
// Contoh XAMPP (default): '' (kosong)
// Contoh Hostinger: isi sesuai password yang dibuat
define('DB_PASS', 'password_database_anda');

// URL dasar website (tanpa trailing slash)
// Contoh Hostinger: 'https://puskanas.id'
// Contoh XAMPP:     'http://localhost/puskanas'
define('BASE_URL', 'https://domain-anda.com');

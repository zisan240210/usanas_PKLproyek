<?php
/**
 * Koneksi database PUSKANAS.
 *
 * Prioritas konfigurasi (urutan dicek dari atas ke bawah):
 *
 * 1. File config/env.php  — buat file ini di server hosting, JANGAN di-commit ke git.
 *    Contoh isi env.php:
 *      <?php
 *      define('DB_HOST', 'localhost');
 *      define('DB_NAME', 'username_puskanas');   // format Hostinger: user_namadb
 *      define('DB_USER', 'username_dbuser');      // format Hostinger: user_namauser
 *      define('DB_PASS', 'passwordAnda');
 *      define('BASE_URL', 'https://domainanda.com');
 *
 * 2. Environment variable PUSKANAS_DB_* (opsional, untuk server yang mendukung)
 *
 * 3. Nilai default di bawah — cocok untuk XAMPP lokal (root, tanpa password)
 */

// --- Load file env.php jika ada (cara paling mudah untuk hosting) ---
$_envFile = __DIR__ . '/env.php';
if (is_file($_envFile)) {
    require_once $_envFile;
}
unset($_envFile);

// --- Tentukan nilai konfigurasi ---
if (!defined('DB_HOST')) {
    define('DB_HOST', getenv('PUSKANAS_DB_HOST') ?: 'localhost');
}
if (!defined('DB_NAME')) {
    define('DB_NAME', getenv('PUSKANAS_DB_NAME') ?: 'puskanas');
}
if (!defined('DB_USER')) {
    define('DB_USER', getenv('PUSKANAS_DB_USER') ?: 'root');
}
if (!defined('DB_PASS')) {
    define('DB_PASS', getenv('PUSKANAS_DB_PASS') ?: '');
}
if (!defined('BASE_URL')) {
    define('BASE_URL', rtrim((string)(getenv('PUSKANAS_BASE_URL') ?: ''), '/'));
}

// --- Koneksi ---
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);

try {
    $koneksi = new mysqli(DB_HOST, DB_USER, DB_PASS, DB_NAME);
    $koneksi->set_charset('utf8mb4');
} catch (mysqli_sql_exception $e) {
    error_log('PUSKANAS database connection failed: ' . $e->getMessage());
    http_response_code(500);
    exit('Koneksi database PUSKANAS gagal. Periksa config/db.php dan pastikan database sudah di-import.');
}

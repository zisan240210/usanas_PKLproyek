<?php
require_once __DIR__ . '/auth.php';
require_login();

$settingDefinitions = [
    'app_url' => ['label' => 'URL Aplikasi', 'help' => 'Contoh: https://app.puskanas.id/'],
    'registration_url' => ['label' => 'URL Registrasi', 'help' => 'Contoh: https://app.puskanas.id/#reg'],
    'google_play_url' => ['label' => 'URL Google Play', 'help' => 'Tautan unduh aplikasi Android.'],
    'whatsapp_url' => ['label' => 'URL WhatsApp Admin', 'help' => 'Contoh: https://wa.me/62812...'],
    'curation_check_url' => ['label' => 'URL Cek Kurasi', 'help' => 'Tautan tombol "Cek Kurasi", contoh: https://simt.kemendikdasmen.go.id/kurasi/advanced-search'],
    'instagram_url' => ['label' => 'Instagram', 'help' => 'URL akun Instagram PUSKANAS.'],
    'tiktok_url' => ['label' => 'TikTok', 'help' => 'URL akun TikTok PUSKANAS.'],
    'youtube_url' => ['label' => 'YouTube', 'help' => 'URL channel YouTube PUSKANAS.'],
];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    foreach ($settingDefinitions as $key => $definition) {
        $value = trim($_POST[$key] ?? '');
        db_execute($koneksi, 'INSERT INTO site_settings (setting_key, setting_value) VALUES (?, ?) ON DUPLICATE KEY UPDATE setting_value = VALUES(setting_value)', [$key, $value]);
    }
    flash('ok', 'Pengaturan situs berhasil disimpan.');
    header('Location: settings.php');
    exit;
}

$rows = $koneksi->query('SELECT setting_key, setting_value FROM site_settings')->fetch_all(MYSQLI_ASSOC);
$values = [];
foreach ($rows as $row) {
    $values[$row['setting_key']] = $row['setting_value'];
}

$judul_halaman = 'Pengaturan Situs';
$menu_aktif = 'settings';
include __DIR__ . '/_layout_top.php';
?>
<section class="admin-panel admin-panel--form">
  <div class="admin-form-header">
    <div><p class="admin-panel__eyebrow">Tautan Publik</p><p class="admin-panel__description">Tautan di bawah digunakan oleh tombol aplikasi, registrasi, kontak, dan media sosial pada website.</p></div>
  </div>
  <form method="post" class="admin-form">
    
    <div class="admin-form-grid">
      <?php foreach ($settingDefinitions as $key => $definition): ?>
        <div class="admin-field admin-field--wide">
          <label for="setting-<?= e($key) ?>"><?= e($definition['label']) ?></label>
          <input id="setting-<?= e($key) ?>" type="url" name="<?= e($key) ?>" value="<?= e($values[$key] ?? '') ?>">
          <small><?= e($definition['help']) ?></small>
        </div>
      <?php endforeach; ?>
    </div>
    <div class="admin-form-actions"><button class="admin-btn admin-btn--primary" type="submit">Simpan Pengaturan</button></div>
  </form>
</section>
<?php include __DIR__ . '/_layout_bottom.php'; ?>

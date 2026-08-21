<?php
require_once __DIR__ . '/auth.php';
require_login();
$error = null;
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    try {
        $old = (string)($_POST['password_lama'] ?? '');
        $new = (string)($_POST['password_baru'] ?? '');
        $confirm = (string)($_POST['password_konfirmasi'] ?? '');
        if ($new !== $confirm) throw new RuntimeException('Konfirmasi password baru tidak sama.');

        $id = (int)$_SESSION['admin_id'];
        $stmt = db_execute($koneksi, 'SELECT password FROM admin_users WHERE id=? LIMIT 1', [$id]);
        $user = stmt_fetch_assoc($stmt);
        if (!$user || ((string)$user['password'] !== $old)) throw new RuntimeException('Password lama salah.');

        db_execute($koneksi, 'UPDATE admin_users SET password=? WHERE id=?', [$new, $id]);
        session_regenerate_id(true);
        flash('ok', 'Password berhasil diganti.');
        header('Location: ganti-password.php'); exit;
    } catch (Throwable $e) { $error = $e->getMessage(); }
}
$judul_halaman = 'Ganti Password';
$menu_aktif = 'password';
include __DIR__ . '/_layout_top.php';
?>
<section class="admin-panel admin-panel--form admin-panel--narrow">
  <div class="admin-form-header"><div><p class="admin-panel__eyebrow">Keamanan Akun</p><p class="admin-panel__description">Gunakan password unik minimal 10 karakter.</p></div></div>
  <?php if ($error): ?><div class="admin-alert admin-alert--error"><?= e($error) ?></div><?php endif; ?>
  <form method="post" class="admin-form">
    
    <div class="admin-form-grid admin-form-grid--single">
      <div class="admin-field"><label>Password Lama *</label><input type="password" name="password_lama" required autocomplete="current-password"></div>
      <div class="admin-field"><label>Password Baru *</label><input type="password" name="password_baru" required autocomplete="new-password"></div>
      <div class="admin-field"><label>Konfirmasi Password Baru *</label><input type="password" name="password_konfirmasi" required autocomplete="new-password"></div>
    </div>
    <div class="admin-form-actions"><button class="admin-btn admin-btn--primary" type="submit">Ganti Password</button></div>
  </form>
</section>
<?php include __DIR__ . '/_layout_bottom.php'; ?>

<?php
require_once __DIR__ . '/auth.php';
require_login();
require_superadmin();

$id = isset($_GET['id']) ? (int)$_GET['id'] : (isset($_POST['id']) ? (int)$_POST['id'] : 0);
$data = ['username' => '', 'role' => 'admin', 'is_active' => 1];
$error = null;
if ($id) {
    $stmt = db_execute($koneksi, 'SELECT id, username, role, is_active FROM admin_users WHERE id=? LIMIT 1', [$id]);
    $found = stmt_fetch_assoc($stmt);
    if (!$found) { http_response_code(404); exit('User tidak ditemukan.'); }
    $data = $found;
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    try {
        $username = trim($_POST['username'] ?? '');
        $role = ($_POST['role'] ?? 'admin') === 'superadmin' ? 'superadmin' : 'admin';
        $isActive = ($_POST['is_active'] ?? '1') === '1' ? 1 : 0;
        $password = (string)($_POST['password'] ?? '');
        if (!preg_match('/^[A-Za-z0-9._-]{4,50}$/', $username)) {
            throw new RuntimeException('Username minimal 4 karakter dan hanya boleh memakai huruf, angka, titik, underscore, atau tanda minus.');
        }
        if ($id === (int)($_SESSION['admin_id'] ?? 0) && $isActive !== 1) {
            throw new RuntimeException('Akun yang sedang digunakan tidak dapat dinonaktifkan.');
        }

        if ($id) {
            if ($password !== '') {
                db_execute($koneksi, 'UPDATE admin_users SET username=?, role=?, is_active=?, password=? WHERE id=?', [$username, $role, $isActive, $password, $id]);
            } else {
                db_execute($koneksi, 'UPDATE admin_users SET username=?, role=?, is_active=? WHERE id=?', [$username, $role, $isActive, $id]);
            }
            flash('ok', 'User admin berhasil diperbarui.');
        } else {
            db_execute($koneksi, 'INSERT INTO admin_users (username,password,role,is_active) VALUES (?,?,?,?)', [$username, $password, $role, $isActive]);
            flash('ok', 'User admin berhasil ditambahkan.');
        }
        header('Location: users.php'); exit;
    } catch (Throwable $e) {
        $error = $e->getMessage();
        $data['username'] = $_POST['username'] ?? '';
        $data['role'] = $_POST['role'] ?? 'admin';
        $data['is_active'] = $_POST['is_active'] ?? '1';
    }
}

$judul_halaman = $id ? 'Edit User Admin' : 'Tambah User Admin';
$menu_aktif = 'users';
include __DIR__ . '/_layout_top.php';
?>
<section class="admin-panel admin-panel--form">
  <div class="admin-form-header"><div><p class="admin-panel__eyebrow">Akses Admin</p><p class="admin-panel__description"><?= $id ? 'Kosongkan password bila tidak ingin menggantinya.' : 'Buat akun admin baru dengan password minimal 10 karakter.' ?></p></div><a class="admin-btn admin-btn--ghost" href="users.php">← Kembali</a></div>
  <?php if ($error): ?><div class="admin-alert admin-alert--error"><?= e($error) ?></div><?php endif; ?>
  <form method="post" class="admin-form">
    <input type="hidden" name="id" value="<?= $id ?>">
    <div class="admin-form-grid">
      <div class="admin-field"><label>Username *</label><input type="text" name="username" value="<?= e($data['username']) ?>" required></div>
      <div class="admin-field"><label>Role *</label><select name="role"><option value="admin" <?= $data['role']==='admin'?'selected':'' ?>>Admin</option><option value="superadmin" <?= $data['role']==='superadmin'?'selected':'' ?>>Superadmin</option></select></div>
      <div class="admin-field"><label>Status *</label><select name="is_active"><option value="1" <?= (int)$data['is_active']===1?'selected':'' ?>>Aktif</option><option value="0" <?= (int)$data['is_active']===0?'selected':'' ?>>Nonaktif</option></select></div>
      <div class="admin-field"><label>Password <?= $id ? '(opsional)' : '*' ?></label><input type="password" name="password" <?= $id ? '' : 'required' ?> autocomplete="new-password"></div>
    </div>
    <div class="admin-form-actions"><button class="admin-btn admin-btn--primary" type="submit">Simpan User</button></div>
  </form>
</section>
<?php include __DIR__ . '/_layout_bottom.php'; ?>

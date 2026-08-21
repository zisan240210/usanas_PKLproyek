<?php
require_once __DIR__ . '/auth.php';
require_login();
require_superadmin();

if ($_SERVER['REQUEST_METHOD'] === 'POST' && ($_POST['action'] ?? '') === 'delete') {
    $id = (int)($_POST['id'] ?? 0);
    if ($id === (int)($_SESSION['admin_id'] ?? 0)) {
        flash('error', 'Akun yang sedang digunakan tidak dapat dihapus.');
    } else {
        $stmt = db_execute($koneksi, 'SELECT role FROM admin_users WHERE id = ? LIMIT 1', [$id]);
        $target = stmt_fetch_assoc($stmt);
        if ($target && $target['role'] === 'superadmin') {
            $total = (int)$koneksi->query("SELECT COUNT(*) AS total FROM admin_users WHERE role='superadmin' AND is_active=1")->fetch_assoc()['total'];
            if ($total <= 1) {
                flash('error', 'Superadmin aktif terakhir tidak dapat dihapus.');
                header('Location: users.php');
                exit;
            }
        }
        db_execute($koneksi, 'DELETE FROM admin_users WHERE id = ?', [$id]);
        flash('ok', 'User admin berhasil dihapus.');
    }
    header('Location: users.php');
    exit;
}

$users = $koneksi->query('SELECT id, username, role, is_active, created_at FROM admin_users ORDER BY id ASC')->fetch_all(MYSQLI_ASSOC);
$judul_halaman = 'User Admin';
$menu_aktif = 'users';
include __DIR__ . '/_layout_top.php';
?>
<section class="admin-panel">
  <div class="admin-panel__toolbar">
    <div><p class="admin-panel__eyebrow">Akses Panel</p><p class="admin-panel__description">Superadmin dapat menambah, menonaktifkan, mereset password, dan menghapus user admin.</p></div>
    <a class="admin-btn admin-btn--primary" href="user-form.php">+ Tambah User</a>
  </div>
  <div class="admin-table-wrap"><table class="admin-table"><thead><tr><th>Username</th><th>Role</th><th>Status</th><th>Dibuat</th><th>Aksi</th></tr></thead><tbody>
    <?php foreach ($users as $user): ?>
      <tr>
        <td><strong><?= e($user['username']) ?></strong><?= (int)$user['id'] === (int)($_SESSION['admin_id'] ?? 0) ? ' <span class="admin-muted">(Anda)</span>' : '' ?></td>
        <td><?= e($user['role']) ?></td>
        <td><span class="admin-status <?= (int)$user['is_active'] === 1 ? 'is-active' : 'is-inactive' ?>"><?= (int)$user['is_active'] === 1 ? 'Aktif' : 'Nonaktif' ?></span></td>
        <td><?= e($user['created_at']) ?></td>
        <td class="admin-table__actions"><a class="admin-btn admin-btn--ghost" href="user-form.php?id=<?= (int)$user['id'] ?>">Edit</a><?php if ((int)$user['id'] !== (int)($_SESSION['admin_id'] ?? 0)): ?><form method="post" onsubmit="return confirm('Hapus user ini?');"><input type="hidden" name="action" value="delete"><input type="hidden" name="id" value="<?= (int)$user['id'] ?>"><button class="admin-btn admin-btn--danger" type="submit">Hapus</button></form><?php endif; ?></td>
      </tr>
    <?php endforeach; ?>
  </tbody></table></div>
</section>
<?php include __DIR__ . '/_layout_bottom.php'; ?>

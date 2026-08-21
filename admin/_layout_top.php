<?php
$judul_halaman = $judul_halaman ?? 'Panel Admin';
$menu_aktif = $menu_aktif ?? '';
$flashOk = pull_flash('ok');
$flashError = pull_flash('error');
?>
<!doctype html>
<html lang="id">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><?= e($judul_halaman) ?> — Admin PUSKANAS</title>
  <link rel="icon" href="../assets/images/favicon.ico" type="image/x-icon">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="assets/css/admin.css?v=kurasi-pagination-2">
</head>
<body>
<div class="admin-shell" data-admin-shell>
  <aside class="admin-sidebar" id="adminSidebar">
    <a class="admin-brand" href="dashboard.php" aria-label="Dashboard Admin PUSKANAS">
      <span class="admin-brand__logo"><img src="../assets/images/logo/puskanas.webp" alt="PUSKANAS"></span>
      <span class="admin-brand__text"><strong>Admin</strong><small>PUSKANAS</small></span>
    </a>

    <nav class="admin-nav" aria-label="Navigasi admin">
      <a href="dashboard.php" class="admin-nav__direct <?= $menu_aktif === 'dashboard' ? 'is-active' : '' ?>">
        <span class="admin-nav__icon" aria-hidden="true"><svg viewBox="0 0 24 24"><path d="M4 13h6V4H4v9Zm0 7h6v-5H4v5Zm10 0h6v-9h-6v9Zm0-16v5h6V4h-6Z"/></svg></span>
        <span>Dashboard</span>
      </a>

      <a href="content.php?type=infobar" class="admin-nav__direct <?= $menu_aktif === 'infobar' ? 'is-active' : '' ?>">
        <span class="admin-nav__icon" aria-hidden="true"><svg viewBox="0 0 24 24"><path d="M12 2a10 10 0 1 0 0 20 10 10 0 0 0 0-20Zm0 5a1.25 1.25 0 1 1 0 2.5A1.25 1.25 0 0 1 12 7Zm1.5 10h-3v-1.5h.75v-4h-.75V10h2.25v5.5h.75V17Z"/></svg></span>
        <span>Infobar</span>
      </a>

      <details class="admin-nav__group" <?= in_array($menu_aktif, ['kompetisi','pengumuman'], true) ? 'open' : '' ?>>
        <summary><span>Konten Utama</span><span class="admin-nav__chevron">⌄</span></summary>
        <div>
          <a href="content.php?type=kompetisi" class="<?= $menu_aktif === 'kompetisi' ? 'is-active' : '' ?>">Kompetisi</a>
          <a href="content.php?type=pengumuman" class="<?= $menu_aktif === 'pengumuman' ? 'is-active' : '' ?>">Pengumuman</a>
        </div>
      </details>

      <details class="admin-nav__group" <?= in_array($menu_aktif, ['brand','kurasi','alasan','mitra'], true) ? 'open' : '' ?>>
        <summary><span>Ekosistem</span><span class="admin-nav__chevron">⌄</span></summary>
        <div>
          <a href="content.php?type=brand" class="<?= $menu_aktif === 'brand' ? 'is-active' : '' ?>">Ekosistem Brand</a>
          <a href="content.php?type=kurasi" class="<?= $menu_aktif === 'kurasi' ? 'is-active' : '' ?>">Kurasi Ajang</a>
          <a href="content.php?type=alasan" class="<?= $menu_aktif === 'alasan' ? 'is-active' : '' ?>">Alasan PUSKANAS</a>
          <a href="content.php?type=mitra" class="<?= $menu_aktif === 'mitra' ? 'is-active' : '' ?>">Mitra</a>
        </div>
      </details>

      <details class="admin-nav__group" <?= in_array($menu_aktif, ['faq','testimoni'], true) ? 'open' : '' ?>>
        <summary><span>Informasi & Bantuan</span><span class="admin-nav__chevron">⌄</span></summary>
        <div>
          <a href="content.php?type=faq" class="<?= $menu_aktif === 'faq' ? 'is-active' : '' ?>">FAQ</a>
          <a href="content.php?type=testimoni" class="<?= $menu_aktif === 'testimoni' ? 'is-active' : '' ?>">Testimoni</a>
        </div>
      </details>

      <details class="admin-nav__group" <?= in_array($menu_aktif, ['settings','users','password'], true) ? 'open' : '' ?>>
        <summary><span>Pengaturan</span><span class="admin-nav__chevron">⌄</span></summary>
        <div>
          <a href="settings.php" class="<?= $menu_aktif === 'settings' ? 'is-active' : '' ?>">Pengaturan Situs</a>
          <?php if (is_superadmin()): ?>
            <a href="users.php" class="<?= $menu_aktif === 'users' ? 'is-active' : '' ?>">User Admin</a>
          <?php endif; ?>
          <a href="ganti-password.php" class="<?= $menu_aktif === 'password' ? 'is-active' : '' ?>">Ganti Password</a>
        </div>
      </details>
    </nav>

    <div class="admin-sidebar__bottom">
      <a href="../index.html" target="_blank" rel="noopener">Lihat Website ↗</a>
    </div>
  </aside>

  <div class="admin-main">
    <header class="admin-topbar">
      <button class="admin-menu-toggle" type="button" aria-label="Buka menu admin" aria-controls="adminSidebar" aria-expanded="false" data-sidebar-toggle>
        <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 7h16M4 12h16M4 17h16"/></svg>
      </button>
      <div class="admin-topbar__title">
        <p>Panel Admin PUSKANAS</p>
        <h1><?= e($judul_halaman) ?></h1>
      </div>
      <div class="admin-user-menu">
        <div class="admin-user-profile">
          <span class="admin-user-avatar" aria-hidden="true"><?= e(strtoupper(substr($_SESSION['admin_username'] ?? 'A', 0, 1))) ?></span>
          <span><strong><?= e($_SESSION['admin_username'] ?? 'Admin') ?></strong><small><?= e($_SESSION['admin_role'] ?? 'admin') ?></small></span>
        </div>
        <a href="logout.php">Keluar</a>
      </div>
    </header>

    <main class="admin-content">
      <?php if ($flashOk): ?><div class="admin-alert admin-alert--success"><?= e($flashOk) ?></div><?php endif; ?>
      <?php if ($flashError): ?><div class="admin-alert admin-alert--error"><?= e($flashError) ?></div><?php endif; ?>

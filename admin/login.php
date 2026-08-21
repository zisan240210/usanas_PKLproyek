<?php
require_once __DIR__ . '/auth.php';

if (admin_logged_in() && refresh_admin_session($koneksi)) {
    header('Location: dashboard.php');
    exit;
}

$error = null;
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $username = trim($_POST['username'] ?? '');
    $password = (string) ($_POST['password'] ?? '');

    $stmt = $koneksi->prepare('SELECT id, username, password, role, is_active FROM admin_users WHERE username = ? LIMIT 1');
    $stmt->bind_param('s', $username);
    $stmt->execute();
    $user = stmt_fetch_assoc($stmt);

    if ($user && (int)$user['is_active'] === 1 && ((string)$user['password'] === $password)) {
        session_regenerate_id(true);
        $_SESSION['admin_id'] = (int)$user['id'];
        $_SESSION['admin_username'] = $user['username'];
        $_SESSION['admin_role'] = $user['role'];

        // Paksa session tersimpan sebelum redirect. Beberapa shared hosting
        // lebih konsisten jika file session ditutup eksplisit di titik ini.
        session_write_close();
        header('Location: dashboard.php', true, 302);
        exit;
    }

    $error = 'Username atau password salah.';
    usleep(250000);
}
?>
<!doctype html>
<html lang="id">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Login Admin — PUSKANAS</title>
  <link rel="icon" href="../assets/images/favicon.ico" type="image/x-icon">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="assets/css/admin.css?v=20260810-2">
</head>
<body class="admin-login-page">
  <main class="admin-login-shell">
    <section class="admin-login-card" aria-labelledby="loginTitle">
      <div class="admin-login-logo"><img src="../assets/images/logo/puskanas.webp" alt="PUSKANAS"></div>
      <p class="admin-login-kicker">Panel Internal</p>
      <h1 id="loginTitle">Masuk ke Admin PUSKANAS</h1>
      <p class="admin-login-copy">Kelola konten website, ekosistem brand, kurasi, FAQ, testimoni, dan pengaturan publik.</p>

      <?php if ($error): ?><div class="admin-alert admin-alert--error"><?= e($error) ?></div><?php endif; ?>

      <form method="post" class="admin-login-form">
        <label>Username<input type="text" name="username" required autocomplete="username" autofocus></label>
        <label>Password<input type="password" name="password" required autocomplete="current-password"></label>
        <button type="submit" class="admin-btn admin-btn--primary admin-btn--full">Masuk</button>
      </form>
      <a class="admin-login-back" href="../index.html">← Kembali ke website</a>
    </section>
    <aside class="admin-login-aside" aria-hidden="true">
      <span>Content Management System</span>
      <strong>Satu panel untuk mengelola data publik PUSKANAS.</strong>
      <div class="admin-login-orb"></div>
    </aside>
  </main>
</body>
</html>

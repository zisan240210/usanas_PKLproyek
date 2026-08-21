<?php
require_once __DIR__ . '/auth.php';
require_login();

$countTables = [
    'Kompetisi' => ['competitions', 'kompetisi'],
    'Pengumuman' => ['announcements', 'pengumuman'],
    'Brand' => ['brands', 'brand'],
    'Kurasi' => ['curation_events', 'kurasi'],
    'FAQ' => ['faqs', 'faq'],
    'Testimoni' => ['testimonials', 'testimoni'],
    'Mitra' => ['partners', 'mitra'],
];
$stats = [];
foreach ($countTables as $label => [$table, $type]) {
    $count = (int)$koneksi->query('SELECT COUNT(*) AS total FROM `' . $table . '`')->fetch_assoc()['total'];
    $stats[] = ['label' => $label, 'count' => $count, 'type' => $type];
}

$recentAnnouncements = $koneksi->query("SELECT id, judul, brand, tanggal, status FROM announcements ORDER BY tanggal DESC, id DESC LIMIT 5")->fetch_all(MYSQLI_ASSOC);
$recentCompetitions = $koneksi->query("SELECT id, title, brand, badge_text, status FROM competitions ORDER BY updated_at DESC LIMIT 5")->fetch_all(MYSQLI_ASSOC);

$judul_halaman = 'Dashboard';
$menu_aktif = 'dashboard';
include __DIR__ . '/_layout_top.php';
?>
<section class="admin-dashboard-intro">
  <div>
    <p class="admin-panel__eyebrow">Ringkasan Website</p>
    <h2>Selamat datang, <?= e($_SESSION['admin_username'] ?? 'Admin') ?></h2>
    <p>Panel ini menggunakan MySQL sebagai sumber data utama. Perubahan konten aktif akan dibaca website publik melalui API internal.</p>
  </div>
  <a class="admin-btn admin-btn--primary" href="../index.html" target="_blank" rel="noopener">Buka Website ↗</a>
</section>

<section class="admin-stat-grid" aria-label="Ringkasan jumlah data">
  <?php foreach ($stats as $stat): ?>
    <a class="admin-stat-card" href="content.php?type=<?= e($stat['type']) ?>">
      <span><?= e($stat['label']) ?></span>
      <strong><?= number_format($stat['count'], 0, ',', '.') ?></strong>
      <small>Kelola data →</small>
    </a>
  <?php endforeach; ?>
</section>

<div class="admin-dashboard-grid">
  <section class="admin-panel">
    <div class="admin-panel__heading"><div><p class="admin-panel__eyebrow">Terbaru</p><h2>Pengumuman</h2></div><a href="content.php?type=pengumuman">Lihat semua</a></div>
    <div class="admin-list-simple">
      <?php foreach ($recentAnnouncements as $row): ?>
        <a href="content-form.php?type=pengumuman&id=<?= (int)$row['id'] ?>">
          <div><strong><?= e($row['judul']) ?></strong><span><?= e($row['brand']) ?> · <?= e($row['tanggal']) ?></span></div>
          <span class="admin-status <?= $row['status'] === 'aktif' ? 'is-active' : 'is-inactive' ?>"><?= e(ucfirst($row['status'])) ?></span>
        </a>
      <?php endforeach; ?>
    </div>
  </section>

  <section class="admin-panel">
    <div class="admin-panel__heading"><div><p class="admin-panel__eyebrow">Diperbarui</p><h2>Kompetisi</h2></div><a href="content.php?type=kompetisi">Lihat semua</a></div>
    <div class="admin-list-simple">
      <?php foreach ($recentCompetitions as $row): ?>
        <a href="content-form.php?type=kompetisi&id=<?= (int)$row['id'] ?>">
          <div><strong><?= e($row['title']) ?></strong><span><?= e($row['brand']) ?> · <?= e($row['badge_text']) ?></span></div>
          <span class="admin-status <?= $row['status'] === 'aktif' ? 'is-active' : 'is-inactive' ?>"><?= e(ucfirst($row['status'])) ?></span>
        </a>
      <?php endforeach; ?>
    </div>
  </section>
</div>
<?php include __DIR__ . '/_layout_bottom.php'; ?>

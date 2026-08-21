<?php
require_once __DIR__ . '/auth.php';
require_login();
$configs = require __DIR__ . '/content-config.php';
$type = $_GET['type'] ?? '';
if (!isset($configs[$type])) {
    http_response_code(404);
    exit('Jenis konten tidak ditemukan.');
}
$config = $configs[$type];

if ($_SERVER['REQUEST_METHOD'] === 'POST' && ($_POST['action'] ?? '') === 'delete') {
    $id = (int) ($_POST['id'] ?? 0);
    if ($id > 0) {
        foreach ($config['uploads'] ?? [] as $uploadColumn) {
            $stmt = db_execute($koneksi, 'SELECT `' . $uploadColumn . '` FROM `' . $config['table'] . '` WHERE id = ? LIMIT 1', [$id]);
            $row = stmt_fetch_assoc($stmt);
            if ($row) {
                remove_uploaded_file($row[$uploadColumn] ?? null);
            }
        }
        db_execute($koneksi, 'DELETE FROM `' . $config['table'] . '` WHERE id = ?', [$id]);
        flash('ok', $config['singular'] . ' berhasil dihapus.');
    }
    $redirect = 'content.php?type=' . urlencode($type);
    if ($type === 'kurasi') {
        $redirect .= '&page=' . max(1, (int) ($_POST['page'] ?? 1));
    }
    header('Location: ' . $redirect);
    exit;
}

$sql = 'SELECT * FROM `' . $config['table'] . '` ORDER BY ' . $config['order'];
$rows = $koneksi->query($sql)->fetch_all(MYSQLI_ASSOC);

$page = 1;
$totalPages = 1;
$totalRows = count($rows);
$paginationStart = 1;
$paginationEnd = 1;

if ($type === 'kurasi') {
    $extractYear = static function (array $row): int {
        $text = trim(($row['judul'] ?? '') . ' ' . ($row['sub'] ?? ''));
        if ($text === '') return 0;

        preg_match_all('/\b(?:19|20)\d{2}\b/u', $text, $matches);
        if (empty($matches[0])) return 0;

        return max(array_map('intval', $matches[0]));
    };

    foreach ($rows as &$row) {
        $row['_kurasi_year'] = $extractYear($row);
    }
    unset($row);

    usort($rows, static function (array $a, array $b): int {
        $byYear = ($b['_kurasi_year'] ?? 0) <=> ($a['_kurasi_year'] ?? 0);
        if ($byYear !== 0) return $byYear;

        $bySort = ((int) ($a['sort_order'] ?? 0)) <=> ((int) ($b['sort_order'] ?? 0));
        if ($bySort !== 0) return $bySort;

        return ((int) ($a['id'] ?? 0)) <=> ((int) ($b['id'] ?? 0));
    });

    $perPage = 5;
    $totalRows = count($rows);
    $totalPages = max(1, (int) ceil($totalRows / $perPage));
    $page = min($totalPages, max(1, (int) ($_GET['page'] ?? 1)));
    $rows = array_slice($rows, ($page - 1) * $perPage, $perPage);

    $paginationStart = max(1, $page - 1);
    $paginationEnd = min($totalPages, $paginationStart + 2);
    $paginationStart = max(1, $paginationEnd - 2);
}

$judul_halaman = $config['title'];
$menu_aktif = $config['menu'];
include __DIR__ . '/_layout_top.php';
?>
<section class="admin-panel">
  <div class="admin-panel__toolbar">
    <div>
      <p class="admin-panel__eyebrow">Kelola Data</p>
      <p class="admin-panel__description"><?= e($config['description']) ?></p>
    </div>
    <a class="admin-btn admin-btn--primary" href="content-form.php?type=<?= urlencode($type) ?>">+ Tambah <?= e($config['singular']) ?></a>
  </div>

  <div class="admin-table-wrap<?= $type === 'kurasi' ? ' admin-table-wrap--kurasi' : '' ?>">
    <table class="admin-table">
      <thead><tr>
        <?php foreach ($config['list'] as $column => $columnConfig): ?>
          <th><?= e(is_array($columnConfig) ? ($columnConfig['label'] ?? $column) : $columnConfig) ?></th>
        <?php endforeach; ?>
        <th class="admin-table__actions-head">Aksi</th>
      </tr></thead>
      <tbody>
        <?php if (!$rows): ?>
          <tr><td colspan="<?= count($config['list']) + 1 ?>" class="admin-empty">Belum ada data.</td></tr>
        <?php endif; ?>
        <?php foreach ($rows as $row): ?>
          <tr>
            <?php foreach ($config['list'] as $column => $columnConfig): ?>
              <td>
                <?php
                $value = $row[$column] ?? '';
                $displayConfig = is_array($columnConfig) ? $columnConfig : [];
                $displayType = $displayConfig['type'] ?? 'text';
                ?>
                <?php if ($displayType === 'image'): ?>
                  <?php if ($value): ?><img class="admin-thumb" src="../<?= e($value) ?>" alt=""><?php else: ?><span class="admin-muted">—</span><?php endif; ?>
                <?php elseif ($displayType === 'stars'): ?>
                  <?php
                    $whole = (int)floor((float)$value);
                    $hasHalf = ((float)$value - $whole) >= 0.5;
                  ?>
                  <span class="admin-stars" aria-label="Rating <?= e((string)$value) ?> dari 5">
                    <?php for ($i = 0; $i < 5; $i++): ?>
                      <?php $state = $i < $whole ? 'is-full' : ($i === $whole && $hasHalf ? 'is-half' : ''); ?>
                      <span class="admin-star <?= $state ?>" aria-hidden="true">★</span>
                    <?php endfor; ?>
                  </span>
                <?php elseif (in_array($column, ['status','is_active'], true)): ?>
                  <?php $active = $column === 'is_active' ? (int)$value === 1 : $value === 'aktif'; ?>
                  <span class="admin-status <?= $active ? 'is-active' : 'is-inactive' ?>"><?= e($column === 'is_active' ? ($active ? 'Aktif' : 'Nonaktif') : ucfirst((string)$value)) ?></span>
                <?php else: ?>
                  <span class="admin-cell-text"><?= e((string)$value) ?></span>
                <?php endif; ?>
              </td>
            <?php endforeach; ?>
            <td class="admin-table__actions">
              <a class="admin-btn admin-btn--ghost" href="content-form.php?type=<?= urlencode($type) ?>&id=<?= (int)$row['id'] ?>">Edit</a>
              <form method="post" onsubmit="return confirm('Hapus data ini? Tindakan ini tidak dapat dibatalkan.');">
                
                <input type="hidden" name="action" value="delete">
                <input type="hidden" name="id" value="<?= (int)$row['id'] ?>">
                <?php if ($type === 'kurasi'): ?><input type="hidden" name="page" value="<?= (int)$page ?>"><?php endif; ?>
                <button class="admin-btn admin-btn--danger" type="submit">Hapus</button>
              </form>
            </td>
          </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>

  <?php if ($type === 'kurasi' && $totalPages > 1): ?>
    <?php
      $pageUrl = static fn(int $target): string => 'content.php?type=kurasi&page=' . $target;
      $iconFirst = '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M11 6 5 12l6 6M19 6l-6 6 6 6"/></svg>';
      $iconPrev = '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M15 6 9 12l6 6"/></svg>';
      $iconNext = '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M9 6l6 6-6 6"/></svg>';
      $iconLast = '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M5 6l6 6-6 6M13 6l6 6-6 6"/></svg>';
    ?>
    <nav class="admin-pagination" aria-label="Navigasi halaman data kurasi">
      <div class="admin-pagination__summary">
        <?= (int)$totalRows ?> data · Halaman <?= (int)$page ?> dari <?= (int)$totalPages ?>
      </div>
      <div class="admin-pagination__group">
        <?php if ($page > 1): ?>
          <a class="admin-pagination__button is-icon" href="<?= e($pageUrl(1)) ?>" aria-label="Halaman pertama"><?= $iconFirst ?></a>
          <a class="admin-pagination__button is-icon" href="<?= e($pageUrl($page - 1)) ?>" aria-label="Halaman sebelumnya"><?= $iconPrev ?></a>
        <?php else: ?>
          <span class="admin-pagination__button is-icon is-disabled" aria-disabled="true"><?= $iconFirst ?></span>
          <span class="admin-pagination__button is-icon is-disabled" aria-disabled="true"><?= $iconPrev ?></span>
        <?php endif; ?>

        <?php for ($pageNumber = $paginationStart; $pageNumber <= $paginationEnd; $pageNumber++): ?>
          <?php if ($pageNumber === $page): ?>
            <span class="admin-pagination__button is-active" aria-current="page"><?= (int)$pageNumber ?></span>
          <?php else: ?>
            <a class="admin-pagination__button" href="<?= e($pageUrl($pageNumber)) ?>" aria-label="Halaman <?= (int)$pageNumber ?>"><?= (int)$pageNumber ?></a>
          <?php endif; ?>
        <?php endfor; ?>

        <?php if ($page < $totalPages): ?>
          <a class="admin-pagination__button is-icon" href="<?= e($pageUrl($page + 1)) ?>" aria-label="Halaman berikutnya"><?= $iconNext ?></a>
          <a class="admin-pagination__button is-icon" href="<?= e($pageUrl($totalPages)) ?>" aria-label="Halaman terakhir"><?= $iconLast ?></a>
        <?php else: ?>
          <span class="admin-pagination__button is-icon is-disabled" aria-disabled="true"><?= $iconNext ?></span>
          <span class="admin-pagination__button is-icon is-disabled" aria-disabled="true"><?= $iconLast ?></span>
        <?php endif; ?>
      </div>
    </nav>
  <?php endif; ?>
</section>
<?php include __DIR__ . '/_layout_bottom.php'; ?>

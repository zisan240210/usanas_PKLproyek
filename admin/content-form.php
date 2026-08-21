<?php
require_once __DIR__ . '/auth.php';
require_login();
$configs = require __DIR__ . '/content-config.php';
$type = $_GET['type'] ?? $_POST['type'] ?? '';
if (!isset($configs[$type])) {
    http_response_code(404);
    exit('Jenis konten tidak ditemukan.');
}
$config = $configs[$type];
$id = isset($_GET['id']) ? (int) $_GET['id'] : (isset($_POST['id']) ? (int) $_POST['id'] : 0);
$data = [];
$error = null;

foreach ($config['fields'] as $name => $field) {
    $data[$name] = $field['default'] ?? '';
}

if ($id > 0) {
    $stmt = db_execute($koneksi, 'SELECT * FROM `' . $config['table'] . '` WHERE id = ? LIMIT 1', [$id]);
    $found = stmt_fetch_assoc($stmt);
    if (!$found) {
        http_response_code(404);
        exit('Data tidak ditemukan.');
    }
    $data = array_merge($data, $found);
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    try {
        $save = [];
        foreach ($config['fields'] as $name => $field) {
            $fieldType = $field['type'] ?? 'text';
            if ($fieldType === 'file') {
                $save[$name] = upload_image($field['input'] ?? $name, $field['folder'] ?? 'misc', $data[$name] ?? null);
                continue;
            }

            $raw = $_POST[$name] ?? ($field['default'] ?? '');
            if (is_string($raw)) {
                $raw = trim($raw);
            }

            if (($field['required'] ?? false) && $raw === '') {
                throw new RuntimeException(($field['label'] ?? $name) . ' wajib diisi.');
            }

            switch ($fieldType) {
                case 'number':
                    $save[$name] = (int) $raw;
                    break;
                case 'select':
                    $options = $field['options'] ?? [];
                    if ($options && !array_key_exists((string)$raw, $options)) {
                        throw new RuntimeException('Pilihan ' . ($field['label'] ?? $name) . ' tidak valid.');
                    }
                    $save[$name] = $raw;
                    break;
                case 'lines':
                    $save[$name] = json_lines_to_string((string) $raw);
                    break;
                case 'pairs':
                    $save[$name] = json_pairs_to_string((string) $raw, $field['left'], $field['right']);
                    break;
                default:
                    $save[$name] = $raw;
            }
        }

        if (isset($save['slug']) && $save['slug'] !== '') {
            $save['slug'] = slugify((string)$save['slug']);
        }

        if ($id > 0) {
            $set = [];
            $values = [];
            foreach ($save as $column => $value) {
                $set[] = '`' . $column . '` = ?';
                $values[] = $value;
            }
            $values[] = $id;
            db_execute($koneksi, 'UPDATE `' . $config['table'] . '` SET ' . implode(', ', $set) . ' WHERE id = ?', $values);
            flash('ok', $config['singular'] . ' berhasil diperbarui.');
        } else {
            $columns = array_keys($save);
            $placeholders = implode(', ', array_fill(0, count($columns), '?'));
            db_execute(
                $koneksi,
                'INSERT INTO `' . $config['table'] . '` (`' . implode('`, `', $columns) . '`) VALUES (' . $placeholders . ')',
                array_values($save)
            );
            flash('ok', $config['singular'] . ' berhasil ditambahkan.');
        }

        header('Location: content.php?type=' . urlencode($type));
        exit;
    } catch (Throwable $e) {
        $error = $e->getMessage();
        foreach ($config['fields'] as $name => $field) {
            if (($field['type'] ?? '') !== 'file' && isset($_POST[$name])) {
                $data[$name] = $_POST[$name];
            }
        }
    }
}

function field_value(array $data, string $name, array $field): string
{
    $value = $data[$name] ?? ($field['default'] ?? '');
    if (($field['type'] ?? '') === 'lines' && !isset($_POST[$name])) {
        return json_string_to_lines((string) $value);
    }
    if (($field['type'] ?? '') === 'pairs' && !isset($_POST[$name])) {
        return json_string_to_pairs((string) $value, $field['left'], $field['right']);
    }
    return (string) $value;
}

$judul_halaman = ($id ? 'Edit ' : 'Tambah ') . $config['singular'];
$menu_aktif = $config['menu'];
include __DIR__ . '/_layout_top.php';
?>
<section class="admin-panel admin-panel--form">
  <div class="admin-form-header">
    <div>
      <p class="admin-panel__eyebrow"><?= $id ? 'Perbarui Data' : 'Data Baru' ?></p>
      <p class="admin-panel__description">Isi informasi di bawah. Perubahan yang aktif akan menjadi sumber data website publik.</p>
    </div>
    <a class="admin-btn admin-btn--ghost" href="content.php?type=<?= urlencode($type) ?>">← Kembali</a>
  </div>

  <?php if ($error): ?><div class="admin-alert admin-alert--error"><?= e($error) ?></div><?php endif; ?>

  <form method="post" enctype="multipart/form-data" class="admin-form">
    
    <input type="hidden" name="type" value="<?= e($type) ?>">
    <input type="hidden" name="id" value="<?= $id ?>">

    <div class="admin-form-grid">
      <?php foreach ($config['fields'] as $name => $field): ?>
        <?php
        $fieldType = $field['type'] ?? 'text';
        $value = field_value($data, $name, $field);
        $wide = in_array($fieldType, ['textarea','lines','pairs','file'], true) || in_array($name, ['lede','ringkasan','isi','tentang','positioning'], true);
        ?>
        <div class="admin-field <?= $wide ? 'admin-field--wide' : '' ?>">
          <label for="field-<?= e($name) ?>"><?= e($field['label'] ?? $name) ?><?= ($field['required'] ?? false) ? ' *' : '' ?></label>

          <?php if ($fieldType === 'textarea' || $fieldType === 'lines' || $fieldType === 'pairs'): ?>
            <textarea id="field-<?= e($name) ?>" name="<?= e($name) ?>" rows="<?= (int)($field['rows'] ?? ($fieldType === 'textarea' ? 5 : 6)) ?>" <?= ($field['required'] ?? false) ? 'required' : '' ?>><?= e($value) ?></textarea>
          <?php elseif ($fieldType === 'select'): ?>
            <select id="field-<?= e($name) ?>" name="<?= e($name) ?>" <?= ($field['required'] ?? false) ? 'required' : '' ?>>
              <?php foreach (($field['options'] ?? []) as $optionValue => $optionLabel): ?>
                <option value="<?= e((string)$optionValue) ?>" <?= (string)$value === (string)$optionValue ? 'selected' : '' ?>><?= e($optionLabel) ?></option>
              <?php endforeach; ?>
            </select>
          <?php elseif ($fieldType === 'file'): ?>
            <?php if (!empty($data[$name])): ?>
              <div class="admin-current-image"><img src="../<?= e($data[$name]) ?>" alt=""><span>Gambar saat ini</span></div>
            <?php endif; ?>
            <input id="field-<?= e($name) ?>" type="file" name="<?= e($field['input'] ?? $name) ?>" accept="<?= e($field['accept'] ?? 'image/*') ?>">
          <?php else: ?>
            <input id="field-<?= e($name) ?>" type="<?= e(in_array($fieldType, ['url','date','number'], true) ? $fieldType : 'text') ?>" name="<?= e($name) ?>" value="<?= e($value) ?>" <?= ($field['required'] ?? false) ? 'required' : '' ?>>
          <?php endif; ?>

          <?php if (!empty($field['help'])): ?><small><?= e($field['help']) ?></small><?php endif; ?>
        </div>
      <?php endforeach; ?>
    </div>

    <div class="admin-form-actions">
      <button class="admin-btn admin-btn--primary" type="submit">Simpan <?= e($config['singular']) ?></button>
      <a class="admin-btn admin-btn--ghost" href="content.php?type=<?= urlencode($type) ?>">Batal</a>
    </div>
  </form>
</section>
<?php include __DIR__ . '/_layout_bottom.php'; ?>

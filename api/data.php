<?php
require_once __DIR__ . '/../config/db.php';
header('Content-Type: application/javascript; charset=utf-8');
header('Cache-Control: no-store, max-age=0');
header('X-Content-Type-Options: nosniff');

$type = $_GET['type'] ?? '';
$flags = JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES | JSON_INVALID_UTF8_SUBSTITUTE;

function decode_json_array(?string $value): array
{
    if (!$value) return [];
    $decoded = json_decode($value, true);
    return is_array($decoded) ? $decoded : [];
}

function js_const(string $name, mixed $value, int $flags): never
{
    echo 'const ' . $name . ' = ' . json_encode($value, $flags) . ';';
    exit;
}

function tanggal_indonesia(string $iso): string
{
    if ($iso === '') return '';
    $months = [1=>'Januari',2=>'Februari',3=>'Maret',4=>'April',5=>'Mei',6=>'Juni',7=>'Juli',8=>'Agustus',9=>'September',10=>'Oktober',11=>'November',12=>'Desember'];
    $ts = strtotime($iso);
    if (!$ts) return $iso;
    return (int)date('j', $ts) . ' ' . $months[(int)date('n', $ts)] . ' ' . date('Y', $ts);
}

function tahun_kurasi(array $row): int
{
    $text = trim(($row['judul'] ?? '') . ' ' . ($row['sub'] ?? ''));
    if ($text === '') return 0;

    preg_match_all('/\b(?:19|20)\d{2}\b/u', $text, $matches);
    if (empty($matches[0])) return 0;

    return max(array_map('intval', $matches[0]));
}

switch ($type) {
    case 'kompetisi':
        $rows = $koneksi->query("SELECT slug,title,abbr,badge_class,badge_text,brand,jenjang,tingkat,metode,pendaftaran,pelaksanaan,lede FROM competitions WHERE status='aktif' ORDER BY sort_order ASC,id ASC")->fetch_all(MYSQLI_ASSOC);
        $out = [];
        foreach ($rows as $row) {
            $slug = $row['slug']; unset($row['slug']);
            $out[$slug] = $row;
        }
        js_const('KOMPETISI', $out, $flags);

    case 'pengumuman':
        $rows = $koneksi->query("SELECT slug,badge_class,badge_text,tanggal,judul,brand,ringkasan,isi FROM announcements WHERE status='aktif' ORDER BY tanggal DESC,sort_order ASC,id DESC")->fetch_all(MYSQLI_ASSOC);
        $out = [];
        foreach ($rows as $row) {
            $slug = $row['slug'];
            $out[$slug] = [
                'badgeClass' => $row['badge_class'],
                'badgeText' => $row['badge_text'],
                'tanggal' => tanggal_indonesia($row['tanggal']),
                'tanggalISO' => $row['tanggal'],
                'judul' => $row['judul'],
                'brand' => $row['brand'],
                'ringkasan' => $row['ringkasan'],
                'isi' => $row['isi'],
            ];
        }
        js_const('PENGUMUMAN', $out, $flags);

    case 'brand':
        $rows = $koneksi->query("SELECT * FROM brands WHERE status='aktif' ORDER BY sort_order ASC,id ASC")->fetch_all(MYSQLI_ASSOC);
        $out = [];
        foreach ($rows as $row) {
            $slug = $row['slug'];
            $out[$slug] = [
                'nama' => $row['nama'],
                'logo' => $row['logo_path'],
                'tagline' => $row['tagline'],
                'deskripsi' => $row['deskripsi'],
                'karakter' => decode_json_array($row['karakter_json']),
                'contohEvent' => decode_json_array($row['contoh_event_json']),
                'targetPeserta' => $row['target_peserta'],
                'tentang' => $row['tentang'],
                'positioning' => $row['positioning'],
                'eventUtama' => decode_json_array($row['event_utama_json']),
                'bidangKompetisi' => decode_json_array($row['bidang_kompetisi_json']),
                'capaian' => decode_json_array($row['capaian_json']),
                'testimoni' => [
                    'isi' => $row['testimoni_isi'] ?? '',
                    'nama' => $row['testimoni_nama'] ?? '',
                    'peran' => $row['testimoni_peran'] ?? '',
                ],
                'sosial' => [
                    'instagram' => $row['instagram_url'] ?: '#',
                    'tiktok' => $row['tiktok_url'] ?: '#',
                    'youtube' => $row['youtube_url'] ?: '#',
                ],
                'meta' => decode_json_array($row['meta_json']),
                'detailUrl' => $row['detail_url'] !== '' ? $row['detail_url'] : null,
            ];
        }
        js_const('BRAND', $out, $flags);

    case 'kurasi':
        $rows = $koneksi->query("SELECT id,judul,sub,kategori,negara,status,logo_path,sort_order FROM curation_events WHERE is_active=1")->fetch_all(MYSQLI_ASSOC);

        foreach ($rows as &$row) {
            $row['id'] = (int) $row['id'];
            $row['sort_order'] = (int) $row['sort_order'];
            $row['tahun'] = tahun_kurasi($row);
        }
        unset($row);

        usort($rows, static function (array $a, array $b): int {
            $byYear = ($b['tahun'] ?? 0) <=> ($a['tahun'] ?? 0);
            if ($byYear !== 0) return $byYear;

            $bySort = ($a['sort_order'] ?? 0) <=> ($b['sort_order'] ?? 0);
            if ($bySort !== 0) return $bySort;

            return ($a['id'] ?? 0) <=> ($b['id'] ?? 0);
        });

        js_const('KURASI_EVENTS', $rows, $flags);

    case 'faq':
        $rows = $koneksi->query("SELECT public_id,kategori,pertanyaan,jawaban FROM faqs WHERE status='aktif' ORDER BY sort_order ASC,id ASC")->fetch_all(MYSQLI_ASSOC);
        $out = array_map(static fn($r) => [
            'id' => $r['public_id'],
            'kategori' => $r['kategori'],
            'pertanyaan' => $r['pertanyaan'],
            'jawaban' => $r['jawaban'],
        ], $rows);
        js_const('FAQ', $out, $flags);

    case 'testimoni':
        $rows = $koneksi->query("SELECT id,sumber,nama,status_asal,event,tahun,rating,foto_path,foto_bukti_path,isi FROM testimonials WHERE status='aktif' ORDER BY sort_order ASC,id ASC")->fetch_all(MYSQLI_ASSOC);
        $out = array_map(static fn($r) => [
            'id' => (int)$r['id'],
            'sumber' => $r['sumber'],
            'nama' => $r['nama'],
            'statusAsal' => $r['status_asal'],
            'event' => $r['event'],
            'tahun' => (int)$r['tahun'],
            'rating' => (float)$r['rating'],
            'foto' => $r['foto_path'] ?: null,
            'fotoBukti' => $r['foto_bukti_path'] ?: null,
            'isi' => $r['isi'],
        ], $rows);
        js_const('TESTIMONI', $out, $flags);

    case 'alasan':
        $rows = $koneksi->query("SELECT title,icon_key FROM reasons WHERE status='aktif' ORDER BY sort_order ASC,id ASC")->fetch_all(MYSQLI_ASSOC);
        js_const('ALASAN', $rows, $flags);

    case 'mitra':
        $rows = $koneksi->query("SELECT name,logo_path,url FROM partners WHERE status='aktif' ORDER BY sort_order ASC,id ASC")->fetch_all(MYSQLI_ASSOC);
        js_const('MITRA', $rows, $flags);

    case 'infobar':
        $rows = $koneksi->query("SELECT pesan FROM infobars WHERE status='aktif' ORDER BY id DESC")->fetch_all(MYSQLI_ASSOC);
        js_const('INFOBAR', array_column($rows, 'pesan'), $flags);

    case 'settings':
        $rows = $koneksi->query('SELECT setting_key,setting_value FROM site_settings')->fetch_all(MYSQLI_ASSOC);
        $out = [];
        foreach ($rows as $row) $out[$row['setting_key']] = $row['setting_value'];
        js_const('SITE_SETTINGS', $out, $flags);

    default:
        http_response_code(404);
        echo 'console.error("Sumber data PUSKANAS tidak ditemukan.");';
        exit;
}

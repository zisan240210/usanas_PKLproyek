-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Aug 12, 2026 at 04:07 AM
-- Server version: 8.4.3
-- PHP Version: 8.1.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `puskanas`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_users`
--

CREATE TABLE `admin_users` (
  `id` int UNSIGNED NOT NULL,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('superadmin','admin') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'admin',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_users`
--

INSERT INTO `admin_users` (`id`, `username`, `password`, `role`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'superadmin', 'ptkar123', 'superadmin', 1, '2026-08-10 06:41:34', '2026-08-12 03:58:24'),
(3, 'admin', 'ptkar123', 'admin', 1, '2026-08-12 03:59:09', '2026-08-12 03:59:09');

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` int UNSIGNED NOT NULL,
  `slug` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `badge_class` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `badge_text` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tanggal` date NOT NULL,
  `judul` varchar(240) COLLATE utf8mb4_unicode_ci NOT NULL,
  `brand` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ringkasan` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `isi` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int NOT NULL DEFAULT '0',
  `status` enum('aktif','nonaktif') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'aktif',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `announcements`
--

INSERT INTO `announcements` (`id`, `slug`, `badge_class`, `badge_text`, `tanggal`, `judul`, `brand`, `ringkasan`, `isi`, `sort_order`, `status`, `created_at`, `updated_at`) VALUES
(1, 'osn-2026-jadwal', 'is-penting', 'Penting', '2026-08-05', 'Perubahan Jadwal Pelaksanaan OSN 2026', 'PUSKANAS', 'Pelaksanaan OSN 2026 diundur menjadi 22 September 2026 mengikuti penyesuaian kalender akademik nasional.', 'Menindaklanjuti penyesuaian kalender akademik nasional, panitia OSN 2026 mengumumkan perubahan jadwal pelaksanaan yang semula 15 September 2026 menjadi 22 September 2026. Perubahan ini berlaku untuk seluruh bidang lomba dan seluruh peserta yang telah terdaftar. Jadwal pendaftaran, pengumpulan berkas, dan babak penyisihan tidak mengalami perubahan. Peserta diimbau untuk memantau aplikasi PUSKANAS secara berkala untuk informasi teknis pelaksanaan lebih lanjut.', 1, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(2, 'fdbn-pendaftaran', 'is-informasi', 'Informasi', '2026-07-28', 'Pendaftaran Festival Debat Bahasa Nasional Dibuka', 'PRESMANESIA', 'Pendaftaran FDBN 2026 resmi dibuka untuk jenjang mahasiswa, dapat diakses melalui aplikasi maupun situs resmi.', 'Pendaftaran Festival Debat Bahasa Nasional (FDBN) 2026 resmi dibuka untuk jenjang mahasiswa se-Indonesia. Peserta dapat mendaftar secara individu maupun tim melalui Aplikasi PRESMANESIA atau situs resmi kompetisi. Periode pendaftaran berlangsung mulai 28 Juli hingga 25 September 2026, dengan pelaksanaan babak penyisihan pada 10 Oktober 2026. Informasi lengkap mengenai mosi, format debat, dan berkas pendaftaran dapat dilihat pada buku panduan yang tersedia di aplikasi.', 2, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(3, 'kti-fosnas-hasil', 'is-informasi', 'Informasi', '2026-07-20', 'Pengumuman Hasil Kurasi Karya Tulis Ilmiah FOSNAS', 'FOSNAS', 'Daftar peserta yang lolos tahap kurasi KTI FOSNAS dapat dicek melalui akun pendaftaran masing-masing.', 'Panitia FOSNAS telah menyelesaikan proses kurasi naskah Karya Tulis Ilmiah (KTI) yang masuk pada periode pendaftaran sebelumnya. Daftar peserta yang dinyatakan lolos tahap kurasi dan berhak melanjutkan ke tahap presentasi dapat dicek melalui akun pendaftaran masing-masing pada Aplikasi FOSNAS. Peserta yang lolos wajib mengonfirmasi kesediaan dalam waktu 7 hari sejak pengumuman ini terbit, dan akan menerima jadwal presentasi melalui email terdaftar.', 3, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(4, 'gkcp-sertifikat', 'is-pengingat', 'Pengingat', '2026-08-01', 'Batas Akhir Unggah Berkas Sertifikat GKCP', 'GEMANESIA', 'Peserta yang belum mengunggah berkas untuk penerbitan sertifikat diimbau menyelesaikannya sebelum tenggat.', 'Panitia Gemanesia Kejuaraan Cerdas Cermat Pelajar (GKCP) mengingatkan seluruh peserta yang belum melengkapi berkas untuk penerbitan sertifikat agar segera mengunggahnya melalui Aplikasi GEMANESIA. Batas akhir unggah berkas adalah 10 Agustus 2026 pukul 23.59 WIB. Sertifikat hanya akan diterbitkan bagi peserta dengan berkas lengkap dan sesuai format yang ditentukan pada panduan teknis.', 4, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(5, 'puskanas-pemeliharaan', 'is-informasi', 'Informasi', '2026-07-15', 'Pemeliharaan Sistem Aplikasi PUSKANAS', 'PUSKANAS', 'Aplikasi akan mengalami pemeliharaan terjadwal sehingga pendaftaran dan pengiriman berkas bisa terganggu sementara.', 'Dalam rangka peningkatan performa dan keamanan sistem, Aplikasi PUSKANAS akan mengalami pemeliharaan terjadwal pada 15 Juli 2026 pukul 23.00 – 03.00 WIB. Selama periode ini, fitur pendaftaran, pengiriman berkas, dan login mungkin tidak dapat diakses sementara. Pengguna diimbau untuk menyelesaikan proses pendaftaran atau unggah berkas sebelum jadwal pemeliharaan dimulai untuk menghindari kendala teknis.', 5, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(6, 'ppsc-2026-selesai', 'is-selesai', 'Selesai', '2026-06-30', 'Pengiriman Piala dan Sertifikat PPSC 2026 Selesai', 'PUSKANAS', 'Seluruh piala dan sertifikat pemenang Puskanas Physics and Science Challenge telah dikirimkan ke alamat pemenang.', 'Panitia Puskanas Physics and Science Challenge (PPSC) 2026 mengumumkan bahwa seluruh piala dan sertifikat bagi pemenang telah selesai dikirimkan ke alamat yang terdaftar pada sistem. Proses pengiriman dilakukan secara bertahap sejak 15 Juni 2026 menggunakan jasa ekspedisi rekanan resmi. Pemenang yang hingga saat ini belum menerima piala atau sertifikat dapat menghubungi admin melalui menu Hubungi Admin pada Aplikasi PUSKANAS dengan menyertakan nomor peserta.', 6, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35');

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` int UNSIGNED NOT NULL,
  `slug` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logo_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `tagline` varchar(220) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `deskripsi` text COLLATE utf8mb4_unicode_ci,
  `karakter_json` longtext COLLATE utf8mb4_unicode_ci,
  `contoh_event_json` longtext COLLATE utf8mb4_unicode_ci,
  `target_peserta` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `tentang` longtext COLLATE utf8mb4_unicode_ci,
  `positioning` longtext COLLATE utf8mb4_unicode_ci,
  `event_utama_json` longtext COLLATE utf8mb4_unicode_ci,
  `bidang_kompetisi_json` longtext COLLATE utf8mb4_unicode_ci,
  `capaian_json` longtext COLLATE utf8mb4_unicode_ci,
  `testimoni_isi` text COLLATE utf8mb4_unicode_ci,
  `testimoni_nama` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `testimoni_peran` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `instagram_url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `tiktok_url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `youtube_url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `meta_json` longtext COLLATE utf8mb4_unicode_ci,
  `detail_url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `sort_order` int NOT NULL DEFAULT '0',
  `status` enum('aktif','nonaktif') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'aktif',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `slug`, `nama`, `logo_path`, `tagline`, `deskripsi`, `karakter_json`, `contoh_event_json`, `target_peserta`, `tentang`, `positioning`, `event_utama_json`, `bidang_kompetisi_json`, `capaian_json`, `testimoni_isi`, `testimoni_nama`, `testimoni_peran`, `instagram_url`, `tiktok_url`, `youtube_url`, `meta_json`, `detail_url`, `sort_order`, `status`, `created_at`, `updated_at`) VALUES
(1, 'puskanas', 'PUSKANAS', 'assets/images/logo/puskanas.webp', 'Pusat Kejuaraan Sains Nasional', 'Menjadi identitas utama dan payung dari seluruh ekosistem website.', '[\"Otoritatif\",\"Ilmiah\",\"Terpercaya\"]', '[\"OSN 2026\",\"Puskanas Physics and Science Challenge (PPSC)\"]', 'Pelajar SMP–SMA/sederajat', 'PUSKANAS adalah identitas utama dan payung dari seluruh ekosistem kompetisi di website ini, menaungi ajang sains dan akademik lintas jenjang mulai dari olimpiade sains hingga kompetisi fisika terapan.', 'Rumah utama bagi kompetisi sains dan akademik berskala nasional, menjadi rujukan pertama pelajar yang ingin mengukur dan mengasah kemampuan di bidang sains.', '[{\"nama\":\"Olimpiade Sains Nasional 2026\",\"info\":\"SMA · Nasional · Online\"},{\"nama\":\"Puskanas Physics and Science Challenge\",\"info\":\"SMA · Nasional · Online\"}]', '[\"Matematika\",\"Fisika\",\"Kimia\",\"Biologi\"]', '[{\"angka\":\"12.000+\",\"label\":\"Peserta terdaftar\"},{\"angka\":\"340\",\"label\":\"Sekolah berpartisipasi\"},{\"angka\":\"8\",\"label\":\"Tahun penyelenggaraan\"}]', 'Soal-soalnya menantang tapi pembahasannya jelas, bikin saya lebih siap menghadapi olimpiade tingkat provinsi.', 'Peserta OSN 2026', 'Siswa SMA', 'https://www.instagram.com/puskanas/', 'https://www.tiktok.com/@pusatkejuaraansains', 'https://www.youtube.com/@pusatkejuaraansains', '[]', 'brand/puskanas.html', 1, 'aktif', '2026-08-10 06:41:35', '2026-08-11 04:47:32'),
(2, 'presmanesia', 'PRESMANESIA', 'assets/images/logo/presmanesia.webp', 'Ekosistem Debat & Presentasi Mahasiswa', 'Menggunakan identitas visual resminya.', '[\"Kritis\",\"Komunikatif\",\"Berani berargumen\"]', '[\"Festival Debat Bahasa Nasional (FDBN)\"]', 'Mahasiswa', 'PRESMANESIA berfokus pada kompetisi debat dan presentasi ilmiah untuk mahasiswa, mengasah kemampuan berargumentasi, riset isu terkini, dan public speaking di hadapan dewan juri.', 'Panggung utama mahasiswa untuk berlatih berpikir kritis dan menyampaikan gagasan secara terstruktur lewat format debat kompetitif.', '[{\"nama\":\"Festival Debat Bahasa Nasional\",\"info\":\"Mahasiswa · Nasional · Offline\"}]', '[\"Debat Bahasa Indonesia\",\"Debat Bahasa Inggris\",\"Public Speaking\"]', '[{\"angka\":\"2.500+\",\"label\":\"Peserta terdaftar\"},{\"angka\":\"120\",\"label\":\"Kampus berpartisipasi\"},{\"angka\":\"5\",\"label\":\"Tahun penyelenggaraan\"}]', 'Format debatnya kompetitif dan juri-jurinya memberi masukan yang membangun. Pengalaman yang benar-benar melatih cara berpikir.', 'Peserta FDBN 2026', 'Mahasiswa', 'https://www.instagram.com/presmanesia/', '', '', '[]', 'brand/presmanesia.html', 2, 'aktif', '2026-08-10 06:41:35', '2026-08-11 05:24:44'),
(3, 'fosnas', 'FOSNAS', 'assets/images/logo/fosnas.webp', 'Forum Karya Tulis Ilmiah Pelajar', 'Menggunakan identitas visual resminya.', '[\"Analitis\",\"Teliti\",\"Berorientasi riset\"]', '[\"Kompetisi Karya Tulis Ilmiah FOSNAS\"]', 'Pelajar SMP/sederajat', 'FOSNAS mewadahi kompetisi karya tulis ilmiah untuk pelajar SMP/sederajat, mendorong kemampuan riset dan menulis karya ilmiah sejak jenjang menengah pertama.', 'Titik awal bagi pelajar untuk mengenal metode riset dan penulisan ilmiah secara terbimbing sebelum melangkah ke jenjang kompetisi yang lebih tinggi.', '[{\"nama\":\"Kompetisi Karya Tulis Ilmiah FOSNAS\",\"info\":\"SMP · Regional · Online\"}]', '[\"Sains\",\"Sosial Humaniora\",\"Lingkungan\"]', '[{\"angka\":\"1.800+\",\"label\":\"Naskah terkumpul\"},{\"angka\":\"95\",\"label\":\"Sekolah berpartisipasi\"},{\"angka\":\"4\",\"label\":\"Tahun penyelenggaraan\"}]', 'Proses kurasinya rapi dan feedback dari juri membantu saya memperbaiki naskah untuk lomba berikutnya.', 'Peserta KTI FOSNAS', 'Siswa SMP', 'https://www.instagram.com/fosnas.id/', '', '', '[]', 'brand/fosnas.html', 3, 'aktif', '2026-08-10 06:41:35', '2026-08-11 06:31:08'),
(4, 'gemanesia', 'GEMANESIA', 'assets/images/logo/gemanesia.webp', 'Kompetisi Cerdas Cermat Pelajar', 'Menggunakan identitas visual resminya.', '[\"Ceria\",\"Kolaboratif\",\"Kompetitif\"]', '[\"Gemanesia Cerdas Cermat SD\",\"Gemanesia Kejuaraan Cerdas Cermat Pelajar (GKCP)\"]', 'Pelajar SD/sederajat', 'GEMANESIA menghadirkan kompetisi cerdas cermat beregu untuk pelajar SD/sederajat, menguji wawasan umum sekaligus melatih kerja sama tim secara luring.', 'Ajang pengenalan kompetisi yang ramah untuk jenjang paling awal, mengutamakan semangat belajar bersama lewat format tim.', '[{\"nama\":\"Gemanesia Cerdas Cermat SD\",\"info\":\"SD · Regional · Offline\"},{\"nama\":\"Gemanesia Kejuaraan Cerdas Cermat Pelajar\",\"info\":\"SD · Regional · Offline\"}]', '[\"Wawasan Umum\",\"Matematika Dasar\",\"Sains Dasar\"]', '[{\"angka\":\"3.000+\",\"label\":\"Peserta terdaftar\"},{\"angka\":\"210\",\"label\":\"Tim berpartisipasi\"},{\"angka\":\"6\",\"label\":\"Tahun penyelenggaraan\"}]', 'Anak saya jadi lebih percaya diri dan senang belajar setelah ikut GCC SD bareng teman-teman satu timnya.', 'Orang Tua Peserta GCC SD', 'Wali Murid', 'https://www.instagram.com/gemanesia.id/', '', '', '[]', 'brand/gemanesia.html', 4, 'aktif', '2026-08-10 06:41:35', '2026-08-11 06:32:37'),
(5, 'porosnas', 'POROSNAS', 'assets/images/logo/porosnas.png', 'Pusat Olimpiade, Riset, dan Observasi Sains Nasional', 'Brand dalam ekosistem PUSKANAS yang berfokus pada olimpiade, riset, dan observasi sains.', '[\"Ilmiah\",\"Eksploratif\",\"Berorientasi riset\"]', '[]', '', 'POROSNAS adalah Pusat Olimpiade, Riset, dan Observasi Sains Nasional yang menjadi bagian dari ekosistem PUSKANAS.', 'POROSNAS menghadirkan ruang yang berfokus pada tiga area utama: olimpiade, riset, dan observasi sains.', '[]', '[\"Olimpiade\",\"Riset\",\"Observasi Sains\"]', '[]', '', '', '', 'https://www.instagram.com/porosnas.id/', 'https://www.tiktok.com/@pronasindonesia', '', '[\"Olimpiade\",\"Riset\",\"Observasi Sains\"]', 'brand/porosnas.html', 5, 'aktif', '2026-08-10 06:41:35', '2026-08-11 06:33:58');

-- --------------------------------------------------------

--
-- Table structure for table `competitions`
--

CREATE TABLE `competitions` (
  `id` int UNSIGNED NOT NULL,
  `slug` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(220) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abbr` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `badge_class` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `badge_text` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `brand` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenjang` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tingkat` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `metode` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pendaftaran` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pelaksanaan` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lede` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int NOT NULL DEFAULT '0',
  `status` enum('aktif','nonaktif') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'aktif',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `competitions`
--

INSERT INTO `competitions` (`id`, `slug`, `title`, `abbr`, `badge_class`, `badge_text`, `brand`, `jenjang`, `tingkat`, `metode`, `pendaftaran`, `pelaksanaan`, `lede`, `sort_order`, `status`, `created_at`, `updated_at`) VALUES
(1, 'osn-2026', 'Olimpiade Sains Nasional 2026', 'OSN 2026', 'is-dibuka', 'Pendaftaran Dibuka', 'PUSKANAS', 'SMA', 'Nasional', 'Online', '1 – 30 Agustus 2026', '15 September 2026', 'Ajang kompetisi sains tahunan untuk pelajar SMA/sederajat se-Indonesia, mencakup bidang Matematika, Fisika, Kimia, dan Biologi. Peserta bersaing secara individu melalui babak penyisihan daring dan babak final.', 1, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(2, 'fdbn', 'Festival Debat Bahasa Nasional', 'FDBN', 'is-dibuka', 'Pendaftaran Dibuka', 'PRESMANESIA', 'Mahasiswa', 'Nasional', 'Offline', '5 – 25 September 2026', '10 Oktober 2026', 'Kompetisi debat bahasa tingkat nasional untuk mahasiswa, menguji kemampuan argumentasi, riset isu, dan public speaking di hadapan dewan juri.', 2, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(3, 'kti-fosnas', 'Kompetisi Karya Tulis Ilmiah FOSNAS', 'KTI FOSNAS', 'is-segera', 'Segera Hadir', 'FOSNAS', 'SMP', 'Regional', 'Online', '1 – 31 Oktober 2026', '14 November 2026', 'Kompetisi karya tulis ilmiah untuk pelajar SMP/sederajat, mendorong kemampuan riset dan menulis karya ilmiah sejak jenjang menengah pertama.', 3, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(4, 'gcc-sd', 'Gemanesia Cerdas Cermat SD', 'GCC SD', 'is-dibuka', 'Pendaftaran Dibuka', 'GEMANESIA', 'SD', 'Regional', 'Offline', '3 – 28 Agustus 2026', '12 September 2026', 'Kompetisi cerdas cermat beregu untuk pelajar SD/sederajat, menguji wawasan umum dan kerja sama tim secara luring.', 4, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(5, 'krmn', 'Kompetisi Riset Mahasiswa Nasional', 'KRMN', 'is-segera', 'Segera Hadir', 'PUSKANAS', 'Mahasiswa', 'Nasional', 'Online', '1 – 30 November 2026', '18 Desember 2026', 'Kompetisi riset tingkat nasional untuk mahasiswa, dari proposal hingga presentasi hasil penelitian di hadapan dewan juri.', 5, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(6, 'ppsc', 'Presmanesia Public Speaking Championship', 'PPSC', 'is-selesai', 'Telah Selesai', 'PRESMANESIA', 'SMA', 'Nasional', 'Offline', '1 – 20 Juni 2026', '29 Juni 2026', 'Kompetisi public speaking tingkat nasional untuk pelajar SMA/sederajat, menilai kepercayaan diri, struktur pidato, dan penyampaian di depan publik.', 6, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(7, 'fof', 'FOSNAS Olimpiade Fisika', 'FOF', 'is-dibuka', 'Pendaftaran Dibuka', 'FOSNAS', 'SMA', 'Nasional', 'Online', '1 – 27 September 2026', '11 Oktober 2026', 'Olimpiade fisika tingkat nasional untuk pelajar SMA/sederajat, menguji pemahaman konsep dan penalaran fisika melalui babak daring.', 7, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(8, 'gkcp', 'Gemanesia Kompetisi Coding Pelajar', 'GKCP', 'is-selesai', 'Telah Selesai', 'GEMANESIA', 'SMP', 'Regional', 'Online', '1 – 15 Mei 2026', '24 Mei 2026', 'Kompetisi coding untuk pelajar SMP/sederajat, menguji logika pemrograman dasar melalui rangkaian soal daring.', 8, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35');

-- --------------------------------------------------------

--
-- Table structure for table `curation_events`
--

CREATE TABLE `curation_events` (
  `id` int UNSIGNED NOT NULL,
  `judul` varchar(240) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sub` varchar(220) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kategori` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logo_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `negara` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Indonesia',
  `status` enum('belum','proses','revisi','selesai') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'proses',
  `sort_order` int NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `curation_events`
--

INSERT INTO `curation_events` (`id`, `judul`, `sub`, `kategori`, `logo_path`, `negara`, `status`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Kompetisi Sains Indonesia-HUT Puskanas 2023', 'KSI HUT PUSKANAS 2023', 'Riset dan Inovasi', 'assets/images/kurasi/kurasi-20260811-095016-126a78a8.png', 'Indonesia', 'selesai', 1, 1, '2026-08-10 06:41:35', '2026-08-11 09:50:16'),
(2, 'Olimpiade Sains Hardiknas 2022', 'OSH 2022', 'Riset dan Inovasi', 'assets/images/kurasi/kurasi-20260812-024416-b406e6a4.png', 'Indonesia', 'selesai', 2, 1, '2026-08-10 06:41:35', '2026-08-12 02:44:16'),
(3, 'Pekan Sains dan Olimpiade Nasional', 'PEKAN SAINS DAN OLIMPIADE NASIONAL', 'Riset dan Inovasi', 'assets/images/kurasi/kurasi-20260812-024439-ff14cb1c.png', 'Indonesia', 'selesai', 3, 1, '2026-08-10 06:41:35', '2026-08-12 02:44:39'),
(4, 'Olimpiade Sains & Kesehatan Hari Pendidikan Nasional', 'OLIMPIADE SAINS & KESEHATAN HARI PENDIDIKAN NASIONAL', 'Riset dan Inovasi', 'assets/images/kurasi/kurasi-20260812-024612-75ba2c99.png', 'Indonesia', 'selesai', 4, 1, '2026-08-10 06:41:35', '2026-08-12 02:46:12'),
(5, 'Indonesian Science Olympiad 2026', 'Fisika', 'Riset dan Inovasi', 'assets/images/kurasi/kurasi-20260812-024646-fa239c40.png', 'Indonesia', 'selesai', 5, 1, '2026-08-10 06:41:35', '2026-08-12 02:46:46'),
(6, 'Indonesian Science Olympiad 2026', 'Bahasa Inggris', 'Seni Budaya', 'assets/images/kurasi/kurasi-20260812-024705-3d776531.png', 'Indonesia', 'selesai', 6, 1, '2026-08-10 06:41:35', '2026-08-12 02:47:05'),
(7, 'Indonesian Science Olympiad 2026', 'Geografi', 'Riset dan Inovasi', 'assets/images/kurasi/kurasi-20260812-024713-ae46d6af.png', 'Indonesia', 'selesai', 7, 1, '2026-08-10 06:41:35', '2026-08-12 02:47:13'),
(8, 'Indonesian Science Olympiad 2026', 'Sejarah', 'Riset dan Inovasi', 'assets/images/kurasi/kurasi-20260812-024721-2d4819a3.png', 'Indonesia', 'selesai', 8, 1, '2026-08-10 06:41:35', '2026-08-12 02:47:21'),
(9, 'INDONESIAN SCIENCE OLYMPIAD 2026', 'Bahasa Indonesia', 'Seni Budaya', 'assets/images/kurasi/kurasi-20260812-025117-665d6f97.png', 'Indonesia', 'selesai', 9, 1, '2026-08-12 02:51:17', '2026-08-12 02:51:17'),
(10, 'OLIMPIADE SAINS NASIONAL - AWAL TAHUN 2026', 'Biologi', 'Riset dan Inovasi', 'assets/images/kurasi/kurasi-20260812-025250-08d7477f.png', 'Indonesia', 'selesai', 10, 1, '2026-08-12 02:52:50', '2026-08-12 02:52:50'),
(11, 'OLIMPIADE SAINS NASIONAL - AWAL TAHUN 2026', 'Bhs Inggris', 'Seni Budaya', 'assets/images/kurasi/kurasi-20260812-025535-b43f88d2.png', 'Indonesia', 'selesai', 11, 1, '2026-08-12 02:55:35', '2026-08-12 02:55:35'),
(12, 'INDONESIAN SCIENCE OLYMPIAD 2026', 'Kimia', 'Riset dan Inovasi', 'assets/images/kurasi/kurasi-20260812-025628-e753018f.png', 'Indonesia', 'selesai', 12, 1, '2026-08-12 02:56:28', '2026-08-12 02:56:28'),
(13, 'INDONESIAN SCIENCE OLYMPIAD 2026', 'Matematika', 'Riset dan Inovasi', 'assets/images/kurasi/kurasi-20260812-031204-862306a6.png', 'Indonesia', 'selesai', 13, 1, '2026-08-12 03:03:57', '2026-08-12 03:12:04'),
(14, 'OLIMPIADE SAINS NASIONAL - AWAL TAHUN 2026', 'Ekonomi', 'Riset dan Inovasi', 'assets/images/kurasi/kurasi-20260812-031258-dd0d3998.png', 'Indonesia', 'selesai', 14, 1, '2026-08-12 03:03:58', '2026-08-12 03:12:58'),
(15, 'OLIMPIADE SAINS NASIONAL - AWAL TAHUN 2026', 'Kimia', 'Riset dan Inovasi', 'assets/images/kurasi/kurasi-20260812-031308-87be9c38.png', 'Indonesia', 'selesai', 15, 1, '2026-08-12 03:03:58', '2026-08-12 03:13:08'),
(16, 'OLIMPIADE SAINS NASIONAL - AWAL TAHUN 2026', 'Geografi', 'Riset dan Inovasi', 'assets/images/kurasi/kurasi-20260812-031318-4ddf8352.png', 'Indonesia', 'selesai', 16, 1, '2026-08-12 03:03:58', '2026-08-12 03:13:18'),
(17, 'OLIMPIADE SAINS NASIONAL - AWAL TAHUN 2026', 'Matematika', 'Riset dan Inovasi', 'assets/images/kurasi/kurasi-20260812-031328-04fe3dfb.png', 'Indonesia', 'selesai', 17, 1, '2026-08-12 03:03:58', '2026-08-12 03:13:28'),
(18, 'OLIMPIADE SAINS NASIONAL - AWAL TAHUN 2026', 'Sejarah', 'Riset dan Inovasi', 'assets/images/kurasi/kurasi-20260812-031338-614c38dc.png', 'Indonesia', 'selesai', 18, 1, '2026-08-12 03:03:58', '2026-08-12 03:13:38'),
(19, 'OLIMPIADE SAINS NASIONAL - AWAL TAHUN 2026', 'Fisika', 'Riset dan Inovasi', 'assets/images/kurasi/kurasi-20260812-031355-1c29dc37.png', 'Indonesia', 'selesai', 19, 1, '2026-08-12 03:03:58', '2026-08-12 03:13:55'),
(20, 'OLIMPIADE SAINS NASIONAL - AWAL TAHUN 2026', 'Bahasa Indonesia', 'Seni Budaya', 'assets/images/kurasi/kurasi-20260812-031413-bf754129.png', 'Indonesia', 'selesai', 20, 1, '2026-08-12 03:03:58', '2026-08-12 03:14:13'),
(21, 'INDONESIAN SCIENCE OLYMPIAD 2026', 'Biologi', 'Riset dan Inovasi', 'assets/images/kurasi/kurasi-20260812-031427-2801197a.png', 'Indonesia', 'selesai', 21, 1, '2026-08-12 03:07:25', '2026-08-12 03:14:27'),
(22, 'INDONESIAN SCIENCE OLYMPIAD 2026', 'Ekonomi', 'Riset dan Inovasi', 'assets/images/kurasi/kurasi-20260812-031438-dc3df02f.png', 'Indonesia', 'selesai', 22, 1, '2026-08-12 03:07:25', '2026-08-12 03:14:38');

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` int UNSIGNED NOT NULL,
  `public_id` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kategori` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pertanyaan` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `jawaban` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int NOT NULL DEFAULT '0',
  `status` enum('aktif','nonaktif') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'aktif',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `faqs`
--

INSERT INTO `faqs` (`id`, `public_id`, `kategori`, `pertanyaan`, `jawaban`, `sort_order`, `status`, `created_at`, `updated_at`) VALUES
(1, 'faq-001', 'akun', 'Bagaimana cara membuat akun di aplikasi PUSKANAS?', 'Buka aplikasi, ketuk tombol Daftar, isi nama, email, dan kata sandi, lalu verifikasi melalui tautan yang dikirim ke email kamu.', 1, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(2, 'faq-002', 'akun', 'Saya lupa kata sandi, bagaimana cara mereset?', 'Pada halaman Masuk, ketuk tautan Lupa Kata Sandi, lalu ikuti instruksi yang dikirim ke email terdaftar untuk membuat kata sandi baru.', 2, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(3, 'faq-003', 'akun', 'Bisakah satu email digunakan untuk lebih dari satu akun?', 'Tidak. Setiap email hanya dapat digunakan untuk satu akun peserta agar data dan riwayat kompetisi tetap konsisten.', 3, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(4, 'faq-004', 'pendaftaran', 'Bagaimana cara mendaftar sebuah event kompetisi?', 'Pilih event pada menu Kompetisi, baca syarat dan jadwalnya, lalu ketuk tombol Daftar Sekarang dan lengkapi formulir pendaftaran.', 4, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(5, 'faq-005', 'pendaftaran', 'Apakah data pendaftaran bisa diubah setelah dikirim?', 'Data yang sudah terkirim tidak dapat diubah sendiri oleh peserta. Hubungi admin melalui menu Bantuan jika ada kesalahan data.', 5, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(6, 'faq-006', 'pendaftaran', 'Apa yang terjadi jika pendaftaran ditutup sebelum saya selesai mengisi?', 'Formulir yang belum dikirim sebelum batas waktu pendaftaran akan hangus dan tidak dapat diproses.', 6, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(7, 'faq-007', 'event', 'Di mana saya bisa melihat jadwal lengkap semua event?', 'Jadwal event dapat dilihat pada bagian Jadwal Kompetisi di halaman utama, atau pada halaman detail masing-masing event.', 7, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(8, 'faq-008', 'event', 'Apakah satu peserta boleh mengikuti lebih dari satu event?', 'Boleh, selama jadwal antar event tidak bentrok dan peserta memenuhi syarat jenjang pada masing-masing event.', 8, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(9, 'faq-009', 'biaya', 'Apakah semua event berbayar?', 'Tidak semua. Sebagian event bersifat gratis, sebagian lain memiliki biaya pendaftaran yang tertera jelas pada halaman detail event.', 9, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(10, 'faq-010', 'biaya', 'Apakah biaya pendaftaran bisa dikembalikan jika saya mengundurkan diri?', 'Biaya pendaftaran yang sudah dibayarkan tidak dapat dikembalikan, kecuali event dibatalkan oleh pihak penyelenggara.', 10, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(11, 'faq-011', 'ujian', 'Ujian dilaksanakan secara daring atau luring?', 'Sebagian besar ujian dilaksanakan secara daring melalui aplikasi, kecuali dinyatakan lain pada halaman detail event.', 11, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(12, 'faq-012', 'ujian', 'Apa yang harus dilakukan jika koneksi internet terputus saat ujian?', 'Segera sambungkan kembali internet dan masuk ulang ke aplikasi. Jika waktu ujian habis akibat kendala teknis, hubungi admin dengan bukti kendala.', 12, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(13, 'faq-013', 'piagam', 'Kapan piagam atau sertifikat bisa diunduh?', 'Piagam dan sertifikat tersedia untuk diunduh pada menu Hasil setelah pengumuman resmi diterbitkan oleh penyelenggara.', 13, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(14, 'faq-014', 'piagam', 'Nama pada sertifikat saya salah, bagaimana cara memperbaikinya?', 'Hubungi admin melalui menu Bantuan dengan menyertakan nama yang benar sesuai dokumen resmi untuk diproses ulang.', 14, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(15, 'faq-015', 'medali', 'Bagaimana cara mengetahui apakah saya mendapat medali atau hadiah?', 'Informasi medali dan hadiah diumumkan bersamaan dengan hasil akhir event pada menu Hasil dan Papan Pengumuman.', 15, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(16, 'faq-016', 'medali', 'Bagaimana proses pengambilan hadiah bagi pemenang?', 'Pemenang akan dihubungi oleh admin melalui email atau WhatsApp terdaftar untuk informasi jadwal dan cara pengambilan hadiah.', 16, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(17, 'faq-017', 'pengiriman', 'Apakah medali dan piagam fisik dikirim ke alamat peserta?', 'Untuk sebagian event, medali dan piagam fisik dikirim ke alamat yang didaftarkan. Pastikan alamat pada profil sudah lengkap dan benar.', 17, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(18, 'faq-018', 'pengiriman', 'Berapa lama estimasi waktu pengiriman hadiah fisik?', 'Estimasi pengiriman umumnya 14–30 hari kerja setelah pengumuman resmi, tergantung lokasi dan jasa ekspedisi yang digunakan.', 18, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(19, 'faq-019', 'kurasi', 'Apa itu tahap kurasi pada event tertentu?', 'Kurasi adalah proses penilaian awal terhadap karya atau berkas peserta sebelum dinyatakan lolos ke tahap kompetisi berikutnya.', 19, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(20, 'faq-020', 'kurasi', 'Berapa lama proses kurasi biasanya berlangsung?', 'Lama proses kurasi berbeda tiap event dan akan diinformasikan pada halaman detail event serta Papan Pengumuman.', 20, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(21, 'faq-021', 'teknis', 'Aplikasi tidak bisa dibuka atau error, apa yang harus dilakukan?', 'Coba perbarui aplikasi ke versi terbaru, periksa koneksi internet, atau bersihkan cache. Jika masih bermasalah, hubungi admin.', 21, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(22, 'faq-022', 'teknis', 'File yang saya unggah gagal terus, kenapa?', 'Periksa format dan ukuran file sesuai ketentuan pada kolom unggahan. Jika sudah sesuai namun tetap gagal, laporkan ke admin.', 22, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(23, 'faq-023', 'kerjasama', 'Bagaimana cara sekolah atau lembaga menjadi mitra PUSKANAS?', 'Ajukan permohonan kerja sama melalui menu Hubungi Admin dengan menyertakan profil sekolah atau lembaga yang bersangkutan.', 23, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(24, 'faq-024', 'kerjasama', 'Apakah tersedia program kerja sama khusus untuk sekolah dengan banyak peserta?', 'Tersedia. Silakan hubungi admin untuk informasi program kerja sama dan ketentuan khusus bagi sekolah dengan jumlah peserta besar.', 24, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35');

-- --------------------------------------------------------

--
-- Table structure for table `infobars`
--

CREATE TABLE `infobars` (
  `id` int UNSIGNED NOT NULL,
  `pesan` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('aktif','nonaktif') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'aktif',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `infobars`
--

INSERT INTO `infobars` (`id`, `pesan`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Pendaftaran Event OSSI 2027 dibuka sampai 20 Februari 2027.', 'aktif', '2026-08-11 02:45:34', '2026-08-11 02:45:34'),
(2, 'Pengumuman hasil GEMANESIA 2026 telah tersedia.', 'aktif', '2026-08-11 02:45:34', '2026-08-11 02:45:34'),
(3, 'Event FOSNAS 2027 sedang dalam proses pengajuan kurasi.', 'aktif', '2026-08-11 02:45:34', '2026-08-11 02:45:34');

-- --------------------------------------------------------

--
-- Table structure for table `partners`
--

CREATE TABLE `partners` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logo_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `sort_order` int NOT NULL DEFAULT '0',
  `status` enum('aktif','nonaktif') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'aktif',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `partners`
--

INSERT INTO `partners` (`id`, `name`, `logo_path`, `url`, `sort_order`, `status`, `created_at`, `updated_at`) VALUES
(1, 'J&T Express', 'assets/images/mitra/J&T_Express_logo.webp', '', 1, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(2, 'Alyone Daily', 'assets/images/mitra/logo-alyone-daily.webp', '', 2, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(3, 'Alyone Shop', 'assets/images/mitra/logo-alyone-shop.webp', '', 3, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(4, 'Busana Aksara', 'assets/images/mitra/logo-busana-aksara.webp', '', 4, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(5, 'Daffa Kreatif', 'assets/images/mitra/logo-daffa-kreatif.webp', '', 5, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(6, 'PT Multi Karya', 'assets/images/mitra/logo-pt-multi-karya.webp', '', 6, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(7, 'JNE', 'assets/images/mitra/Logo_JNE.png', '', 7, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(8, 'Multi Souvenir', 'assets/images/mitra/mitra-20260810-095545-00a9c0bc.png', '', 8, 'aktif', '2026-08-10 09:20:43', '2026-08-10 09:55:45');

-- --------------------------------------------------------

--
-- Table structure for table `reasons`
--

CREATE TABLE `reasons` (
  `id` int UNSIGNED NOT NULL,
  `title` varchar(220) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon_key` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'trophy',
  `sort_order` int NOT NULL DEFAULT '0',
  `status` enum('aktif','nonaktif') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'aktif',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reasons`
--

INSERT INTO `reasons` (`id`, `title`, `icon_key`, `sort_order`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Berpengalaman menyelenggarakan kompetisi', 'trophy', 1, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(2, 'Dapat diakses secara nasional', 'globe', 2, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(3, 'Memiliki berbagai bidang akademik', 'book', 3, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(4, 'Tersedia untuk beberapa jenjang', 'layers', 4, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(5, 'Menggunakan sistem kompetisi berbasis teknologi', 'monitor', 5, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(6, 'Memiliki pusat informasi resmi', 'info', 6, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(7, 'Memiliki layanan bantuan peserta', 'help', 7, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(8, 'Memiliki ekosistem multibrand', 'network', 8, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35');

-- --------------------------------------------------------

--
-- Table structure for table `site_settings`
--

CREATE TABLE `site_settings` (
  `setting_key` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `setting_value` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `site_settings`
--

INSERT INTO `site_settings` (`setting_key`, `setting_value`, `updated_at`) VALUES
('app_url', 'https://app.puskanas.id/', '2026-08-10 06:41:35'),
('curation_check_url', 'https://simt.kemendikdasmen.go.id/kurasi/advanced-search', '2026-08-11 06:52:36'),
('google_play_url', 'https://play.google.com/store/apps/details?id=com.namlastcorp.newgen_pusk&pcampaignid=web_share', '2026-08-10 06:41:35'),
('instagram_url', 'https://www.instagram.com/puskanas/', '2026-08-10 06:41:35'),
('registration_url', 'https://app.puskanas.id/#reg', '2026-08-10 06:41:35'),
('tiktok_url', 'https://www.tiktok.com/@pusatkejuaraansains', '2026-08-10 06:41:35'),
('whatsapp_url', 'https://wa.me/6281225000794', '2026-08-10 06:41:35'),
('youtube_url', 'https://youtube.com/@pusatkejuaraansains?si=zhUQOWpOQ01iLemB', '2026-08-10 06:41:35');

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` int UNSIGNED NOT NULL,
  `sumber` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status_asal` varchar(220) COLLATE utf8mb4_unicode_ci NOT NULL,
  `event` varchar(220) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tahun` smallint UNSIGNED NOT NULL,
  `rating` decimal(2,1) UNSIGNED NOT NULL DEFAULT '5.0',
  `foto_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_bukti_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `isi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int NOT NULL DEFAULT '0',
  `status` enum('aktif','nonaktif') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'aktif',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `testimonials`
--

INSERT INTO `testimonials` (`id`, `sumber`, `nama`, `status_asal`, `event`, `tahun`, `rating`, `foto_path`, `foto_bukti_path`, `isi`, `sort_order`, `status`, `created_at`, `updated_at`) VALUES
(1, 'peserta', 'Rakha Atha Farandi Saputra', 'SMKN 9 Medan', 'Olimpiade Sains Nasional (OSN)', 2026, 5.0, 'assets/images/testimoni/testimoni-20260810-084207-388ad593.jpg', 'assets/images/testimoni/testimoni-20260811-044304-c21ba33f.jpg', 'Soal-soalnya menantang tapi pembahasannya jelas, bikin saya lebih siap menghadapi olimpiade tingkat provinsi.', 1, 'aktif', '2026-08-10 06:41:35', '2026-08-11 08:56:45'),
(2, 'orangtua', 'Luna Amaliyah', 'Wali Murid', 'Gemanesia Cerdas Cermat SD', 2026, 5.0, 'assets/images/testimoni/testimoni-20260810-084459-03df045a.jpg', 'assets/images/testimoni/testimoni-20260811-044321-459fb4bc.jpg', 'Anak saya jadi lebih percaya diri dan senang belajar setelah ikut GCC SD bareng teman-teman satu timnya.', 2, 'aktif', '2026-08-10 06:41:35', '2026-08-11 06:37:31'),
(3, 'peserta', 'Muhammad Daaryc limlyn', 'Universitas Indonesia', 'Festival Debat Bahasa Nasional (FDBN)', 2026, 5.0, 'assets/images/testimoni/testimoni-20260810-084224-a8ecd100.jpg', 'assets/images/testimoni/testimoni-20260811-083851-0ea238ce.jpg', 'Format debatnya kompetitif dan juri-jurinya memberi masukan yang membangun. Pengalaman yang benar-benar melatih cara berpikir.', 3, 'aktif', '2026-08-10 06:41:35', '2026-08-11 08:56:55'),
(4, 'guru', 'Bapak Hendra Kusuma', 'Guru Pembimbing, SMPN 5 Bandung', 'Kompetisi Karya Tulis Ilmiah FOSNAS', 2026, 5.0, NULL, NULL, 'Proses kurasinya rapi dan pembinaan bagi peserta cukup membantu murid-murid saya menyiapkan naskah dengan lebih matang.', 4, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(5, 'alumni', 'Dinda Puspita', 'Alumni OSN 2025, kini mahasiswa ITB', 'Olimpiade Sains Nasional (OSN)', 2025, 5.0, NULL, NULL, 'Pengalaman ikut OSN jadi bekal besar buat saya waktu seleksi masuk kuliah, bukan cuma soal medali.', 5, 'aktif', '2026-08-10 06:41:35', '2026-08-10 06:41:35'),
(6, 'sekolah', 'SMA Negeri 8 Surabaya', 'Sekolah Mitra Penyelenggara', 'Olimpiade Sains Nasional (OSN)', 2026, 5.0, NULL, '', 'Kerja sama dengan panitia lancar dari sisi teknis maupun jadwal, memudahkan sekolah menyiapkan peserta.', 6, 'aktif', '2026-08-10 06:41:35', '2026-08-12 03:51:26'),
(8, 'peserta', 'Bayu Aditya', 'SMKN 9 Medan', 'Olimpiade Sains Nasional (OSN)', 2026, 5.0, 'assets/images/testimoni/testimoni-20260810-084302-28fa55c5.jpg', 'assets/images/testimoni/testimoni-20260811-044338-03d2c4b5.jpg', 'Siap berkompetisi dengan semangat, disiplin, dan kerja keras dalam mengikuti lomba olimpiade', 7, 'aktif', '2026-08-10 07:21:58', '2026-08-11 06:37:49'),
(9, 'peserta', 'Muhammad Zinadine Zidan', 'SMKN 9 Medan', 'Olimpiade Sains Nasional (OSN)', 2026, 5.0, 'assets/images/testimoni/testimoni-20260810-082707-dcd19216.jpg', 'assets/images/testimoni/testimoni-20260811-044350-d41200c2.jpg', 'Sejak mengikuti lomba lomba yang ada di puskanas,saya merasa lebih bersemangat untuk mengejar mimpi saya', 7, 'aktif', '2026-08-10 08:23:09', '2026-08-11 08:57:07'),
(10, 'peserta', 'Miranda Galih', 'SMKN 9 Medan', 'Festival Debat Bahasa Nasional (FDBN)', 2026, 5.0, 'assets/images/testimoni/testimoni-20260810-083653-f08a75f1.jpg', 'assets/images/testimoni/testimoni-20260811-044401-1e2e7c0c.jpg', 'Pengalaman yang saya terima dari festival debat ini sangat mengasah skill saya dalam berdebat', 8, 'aktif', '2026-08-10 08:35:47', '2026-08-11 08:57:11');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_admin_username` (`username`);

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_announcement_slug` (`slug`),
  ADD KEY `idx_announcement_date_status` (`tanggal`,`status`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_brand_slug` (`slug`),
  ADD KEY `idx_brand_status_order` (`status`,`sort_order`);

--
-- Indexes for table `competitions`
--
ALTER TABLE `competitions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_competition_slug` (`slug`),
  ADD KEY `idx_competition_status_order` (`status`,`sort_order`);

--
-- Indexes for table `curation_events`
--
ALTER TABLE `curation_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_curation_active_order` (`is_active`,`sort_order`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_faq_public_id` (`public_id`),
  ADD KEY `idx_faq_status_order` (`status`,`sort_order`);

--
-- Indexes for table `infobars`
--
ALTER TABLE `infobars`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_infobar_status` (`status`);

--
-- Indexes for table `partners`
--
ALTER TABLE `partners`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_partner_status_order` (`status`,`sort_order`);

--
-- Indexes for table `reasons`
--
ALTER TABLE `reasons`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_reason_status_order` (`status`,`sort_order`);

--
-- Indexes for table `site_settings`
--
ALTER TABLE `site_settings`
  ADD PRIMARY KEY (`setting_key`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_testimonial_status_order` (`status`,`sort_order`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `competitions`
--
ALTER TABLE `competitions`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `curation_events`
--
ALTER TABLE `curation_events`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `infobars`
--
ALTER TABLE `infobars`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `partners`
--
ALTER TABLE `partners`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `reasons`
--
ALTER TABLE `reasons`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

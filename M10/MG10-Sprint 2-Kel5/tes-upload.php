<?php
// Halaman tes unggah foto (khusus admin). Hapus file ini setelah selesai mengetes.
require 'layout.php';
wajib_admin();

$dir = __DIR__ . '/uploads';
$hasil = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    cek_csrf();
    $f = $_FILES['foto'] ?? null;
    $hasil .= "Kode error unggahan : " . ($f['error'] ?? 'tidak ada') . " (0 = sukses)\n";
    $hasil .= "Nama file           : " . ($f['name'] ?? '-') . "\n";
    $hasil .= "Ukuran              : " . (isset($f['size']) ? round($f['size'] / 1024) . ' KB' : '-') . "\n";
    if ($f && $f['error'] === UPLOAD_ERR_OK) {
        $info = @getimagesize($f['tmp_name']);
        $hasil .= "Jenis gambar       : " . ($info['mime'] ?? 'BUKAN gambar JPG/PNG/WEBP yang valid') . "\n";
        $ext = ['image/jpeg' => 'jpg', 'image/png' => 'png', 'image/webp' => 'webp'][$info['mime'] ?? ''] ?? null;
        if ($ext) {
            $tujuan = $dir . '/tes-' . bin2hex(random_bytes(4)) . '.' . $ext;
            $ok = move_uploaded_file($f['tmp_name'], $tujuan);
            $hasil .= "Simpan ke uploads   : " . ($ok ? 'BERHASIL -> ' . basename($tujuan) : 'GAGAL (folder tidak bisa ditulis)') . "\n";
            if ($ok) $hasil .= "Bisa dibuka lewat    : uploads/" . basename($tujuan) . "\n";
        }
    }
}
mulai('Tes Unggah', 'admin.php');
?>
  <main class="admin">
    <h1 class="judul-admin">Tes Unggah Foto</h1>
    <pre class="diag">Folder uploads ada     : <?= is_dir($dir) ? 'YA' : 'TIDAK (buat folder "uploads" di dalam folder proyek)' ?>

Folder bisa ditulis    : <?= is_writable($dir) ? 'YA' : 'TIDAK' ?>

file_uploads           : <?= ini_get('file_uploads') ? 'aktif' : 'MATI (aktifkan di php.ini)' ?>

upload_max_filesize    : <?= e(ini_get('upload_max_filesize')) ?>

post_max_size          : <?= e(ini_get('post_max_size')) ?>

Versi PHP              : <?= e(PHP_VERSION) ?></pre>

    <form method="post" enctype="multipart/form-data" class="form-admin">
      <input type="hidden" name="t" value="<?= csrf() ?>">
      <label class="file">Pilih satu foto JPG untuk dites<input type="file" name="foto" accept="image/*"></label>
      <button class="btn-gelap">Tes Unggah</button>
    </form>
    <?php if ($hasil): ?><pre class="diag"><?= e($hasil) ?></pre><?php endif; ?>
    <p class="catatan-kecil">Kirim hasil di atas ke Claude kalau masih gagal.</p>
  </main>
<?php akhir();

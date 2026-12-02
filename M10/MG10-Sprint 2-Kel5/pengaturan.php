<?php
// ===== PENGATURAN LOKASI KEDAI =====
// Alamat yang tampil di beranda dan di bagian bawah semua halaman.
$ALAMAT = 'Tebet Barat Dalam XIII A No. 5, Kel. Tebet Barat, Kec. Tebet, Jakarta Selatan, DKI Jakarta';

// Link Google Maps. Cara: buka Google Maps > cari kedai > Bagikan > Salin link > tempel di bawah.
// Kosongkan ('') kalau belum ada, tombolnya otomatis disembunyikan.
// Link otomatis dari alamat di atas (mencari lokasi di Google Maps).
// Kalau punya link Bagikan dari Google Maps yang lebih tepat, ganti baris di bawah dengan: $LINK_GMAPS = 'https://maps.app.goo.gl/xxxx';
$LINK_GMAPS = 'https://www.google.com/maps/search/?api=1&query=' . rawurlencode($ALAMAT);

// (Opsional) Peta yang tampil langsung di halaman. Cara: Google Maps > Bagikan > Sematkan peta >
// salin HANYA isi src="..." (dimulai https://www.google.com/maps/embed...). Kosongkan kalau tidak mau.
$GMAPS_EMBED = '';

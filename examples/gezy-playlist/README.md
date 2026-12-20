# Gezy Playlist — Playlist Folder Lokal (Prototipe)

Contoh mandiri untuk membuka folder video/lagu di laptop dan memutarnya
berurutan, seperti daftar putar di pemutar media desktop — tetapi berjalan
di browser.

Video.js 10 pada dasarnya memutar satu sumber dalam satu waktu dan tidak
menyediakan playlist folder lokal bawaan (kata "playlist" di repo ini
umumnya berarti playlist HLS). Contoh ini mengisi celah itu sebagai
prototipe: satu halaman HTML mandiri tanpa aset eksternal.

## Cara menjalankan

Paling sederhana, buka berkasnya langsung di Chrome/Chromium:

```text
examples/gezy-playlist/index.html
```

Atau sajikan folder ini dengan server statis apa pun, misalnya dari akar repo:

```bash
python3 -m http.server 8000 --directory examples/gezy-playlist
```

lalu buka `http://localhost:8000` di browser.

Setelah itu klik **Buka Folder** dan pilih folder video/lagu. Browser memang
tidak boleh membaca folder diam-diam, jadi foldernya harus dipilih sendiri
lewat dialog pemilih berkas. Sesudah dipilih, semua berkas media di folder
itu — termasuk subfolder — masuk daftar putar.

## Tombol di menu Linux (Mint/Ubuntu/dll.)

Supaya tidak perlu membuka berkasnya manual, pasang tombol **Gezy Playlist**
di menu aplikasi. Dari akar repo:

```bash
git pull
sh examples/gezy-playlist/install-linux.sh
```

(Jalankan lewat `sh`, karena izin eksekusi berkas tidak selalu ikut
tersimpan di repo; `chmod +x` boleh juga kalau mau.)

Pemasang itu menulis berkas
`~/.local/share/applications/gezy-playlist.desktop` dengan ikon `icon.svg`
di folder ini, dan tombolnya membuka `index.html` dengan browser bawaan —
folder clone boleh di mana saja. Sesudah terpasang, buka menu aplikasi lalu
cari **Gezy Playlist**, atau lihat di kategori **Sound & Video**. Klik kanan
namanya untuk menambahkannya ke favorit atau panel.

Untuk menghapus tombolnya:

```bash
sh examples/gezy-playlist/install-linux.sh --uninstall
```

## Fitur

- **Buka Folder** (termasuk subfolder), **Tambah Berkas**, dan seret &
  letakkan folder/berkas ke halaman.
- Daftar putar terurut alami menurut jalur berkas (`2.mp4` sebelum
  `10.mp4`), diputar **berurutan otomatis**; satu selesai, lanjut berikutnya.
- Klik judul untuk loncat, tombol sebelumnya/berikutnya.
- **Acak** (shuffle) dan **ulang** mati/semua/satu.
- Pencarian judul, hapus item dari daftar, bersihkan daftar.
- Bilah posisi (seek), volume, kecepatan putar 0,5×–2×, layar penuh, dan
  picture-in-picture bila browser mendukung.
- Tampilan khusus audio (piringan berputar) untuk berkas lagu.
- Pintasan papan ketik: `Spasi`/`K` putar-jeda, `N` berikutnya, `P`
  sebelumnya, `←`/`→` mundur/maju 10 detik, `F` layar penuh, `M` bisu.
  Tombol media sistem (next/previous track) juga didukung lewat Media Session.

Berkas tetap di perangkat: halaman ini memutarnya lewat *object URL* lokal
dan tidak mengunggah apa pun ke server.

## Format yang didukung

Karena berjalan di browser, format yang lancar adalah yang didukung browser:

- Video: MP4, WebM, MOV, M4V, OGV
- Audio: MP3, M4A, OGG, WAV, FLAC, AAC, Opus

Berkas **MKV dan AVI** tetap ditampilkan di daftar tetapi ditandai kuning
(`MKV?`/`AVI?`), karena browser sering tidak bisa memutarnya. Kalau gagal
diputar, berkas itu dilewati otomatis dan pemutaran lanjut ke berikutnya.
Untuk koleksi MKV/AVI, pemutar desktop seperti VLC tetap lebih cocok.

## Status

Ini contoh mandiri (*standalone example*) di folder `examples/` supaya tidak
mengganggu build monorepo maupun sandbox. Contoh ini **belum terintegrasi**
dengan player dan skin Video.js 10 di repo ini; integrasi itu langkah
berikutnya bila prototipenya terbukti enak dipakai.

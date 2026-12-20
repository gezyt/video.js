#!/bin/sh
# Pemasang tombol menu "Gezy Playlist" untuk Linux (Mint, Ubuntu, dan
# distro lain yang memakai berkas .desktop freedesktop).
#
# Pemakaian:
#   sh install-linux.sh              pasang tombol di menu aplikasi
#   sh install-linux.sh --uninstall  hapus tombol dari menu aplikasi
#
# Tombolnya membuka index.html di sebelah skrip ini dengan browser bawaan
# (xdg-open), jadi folder clone boleh di mana saja.

set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
DESKTOP_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
DESKTOP_FILE="$DESKTOP_DIR/gezy-playlist.desktop"

refresh_database() {
    if command -v update-desktop-database >/dev/null 2>&1; then
        update-desktop-database "$DESKTOP_DIR" 2>/dev/null || true
    fi
}

if [ "${1:-}" = "--uninstall" ]; then
    rm -f "$DESKTOP_FILE"
    refresh_database
    echo "Tombol Gezy Playlist sudah dihapus dari menu aplikasi."
    exit 0
fi

if [ ! -f "$SCRIPT_DIR/index.html" ] || [ ! -f "$SCRIPT_DIR/icon.svg" ]; then
    echo "Gagal: index.html dan icon.svg harus ada di folder yang sama dengan skrip ini ($SCRIPT_DIR)." >&2
    exit 1
fi

mkdir -p "$DESKTOP_DIR"
cat > "$DESKTOP_FILE" <<EOF
[Desktop Entry]
Type=Application
Name=Gezy Playlist
GenericName=Pemutar Playlist Lokal
Comment=Putar video dan lagu dari folder laptop secara berurutan
Exec=xdg-open $SCRIPT_DIR/index.html
Icon=$SCRIPT_DIR/icon.svg
Terminal=false
Categories=AudioVideo;Player;Audio;Video;
Keywords=playlist;video;lagu;musik;player;gezy;
StartupNotify=true
EOF
chmod +x "$DESKTOP_FILE"
refresh_database

echo "Tombol Gezy Playlist terpasang."
echo "Buka menu aplikasi lalu cari \"Gezy Playlist\", atau lihat di kategori Sound & Video."
echo "Klik kanan namanya untuk menambahkannya ke favorit atau panel."

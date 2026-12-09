#!/usr/bin/env bash
set -euo pipefail

# Pemasang skill blogger-theme untuk Linux/macOS.
# Default: symlink ke ~/.agents/skills/blogger-theme

usage() {
  cat <<'USAGE'
Pemakaian: ./install.sh [--copy] [--target DIR] [--force] [--help]

Opsi:
  --copy         Salin folder (bukan symlink). Cocok jika folder sumber akan dihapus.
  --target DIR   Folder tujuan skill (default: ~/.agents/skills/blogger-theme)
  --force        Ganti target yang sudah ada (akan di-backup otomatis).
  --help         Tampilkan bantuan ini.

Contoh:
  ./install.sh
  ./install.sh --copy
  ./install.sh --target "$HOME/.config/opencode/skills/blogger-theme"
USAGE
}

MODE="symlink"
TARGET="${HOME}/.agents/skills/blogger-theme"
FORCE="no"

while [ $# -gt 0 ]; do
  case "$1" in
    --copy) MODE="copy"; shift ;;
    --target) TARGET="${2:-}"; [ -n "$TARGET" ] || { echo "Error: --target butuh nilai" >&2; exit 1; }; shift 2 ;;
    --force) FORCE="yes"; shift ;;
    --help|-h) usage; exit 0 ;;
    *) echo "Opsi tidak dikenal: $1" >&2; usage; exit 1 ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE="$SCRIPT_DIR"

if [ ! -f "$SOURCE/SKILL.md" ]; then
  echo "Error: SKILL.md tidak ditemukan di $SOURCE" >&2
  exit 1
fi

mkdir -p "$(dirname "$TARGET")"

if [ -e "$TARGET" ] || [ -L "$TARGET" ]; then
  # Jika sudah menunjuk ke sumber yang sama, selesai.
  if [ -L "$TARGET" ]; then
    CURRENT="$(readlink -f "$TARGET" || true)"
    if [ "$CURRENT" = "$(readlink -f "$SOURCE")" ]; then
      echo "Sudah terpasang (symlink sudah benar): $TARGET -> $SOURCE"
      exit 0
    fi
  fi
  if [ "$FORCE" = "yes" ]; then
    BACKUP="${TARGET}.backup.$(date +%Y%m%d-%H%M%S)"
    echo "Target sudah ada, memindahkan ke backup: $BACKUP"
    mv "$TARGET" "$BACKUP"
  else
    echo "Error: target sudah ada: $TARGET" >&2
    echo "Gunakan --force untuk mengganti (backup otomatis), atau hapus manual." >&2
    exit 1
  fi
fi

if [ "$MODE" = "symlink" ]; then
  ln -s "$SOURCE" "$TARGET"
  echo "Berhasil memasang (symlink):"
  echo "  $TARGET -> $SOURCE"
else
  cp -R "$SOURCE" "$TARGET"
  echo "Berhasil memasang (copy): $TARGET"
fi

echo
echo "Cek: $TARGET/SKILL.md"
echo "Langkah berikutnya: reload/start ulang session agent Anda, lalu panggil skill 'blogger-theme'."

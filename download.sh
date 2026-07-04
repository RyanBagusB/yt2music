#!/data/data/com.termux/files/usr/bin/bash

BASE_DIR="/data/data/com.termux/files/home/music/webm"
AUDIO_DIR="$BASE_DIR/audio"
COVER_DIR="$BASE_DIR/covers"

mkdir -p "$AUDIO_DIR" "$COVER_DIR"

clear
echo "=== LocalTune Downloader ==="
echo "Tempel URL YouTube (ketik 'exit' untuk keluar)"
echo ""

while true; do
  read -p "URL > " URL

  # exit
  if [[ "$URL" == "exit" ]]; then
    echo ""
    echo "Keluar..."
    break
  fi

  # kosong
  if [[ -z "$URL" ]]; then
    echo "⚠️  URL kosong..."
    continue
  fi

  echo ""
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo "⏳ Mengunduh..."
  echo ""

  yt-dlp -f bestaudio[ext=webm] \
    --no-warnings \
    --embed-metadata \
    --write-thumbnail \
    --convert-thumbnails jpg \
    --newline \
    --progress \
    --paths "$BASE_DIR" \
    -o "audio/%(title)s.%(ext)s" \
    "$URL"

  STATUS=$?

  # pindahkan cover
  mv "$AUDIO_DIR"/*.jpg "$COVER_DIR"/ 2>/dev/null

  echo ""
  if [[ $STATUS -eq 0 ]]; then
    echo "✔️  Selesai."
  else
    echo "❌ Gagal mengunduh."
  fi

  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo ""
done

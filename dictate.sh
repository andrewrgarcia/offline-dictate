#!/usr/bin/env bash

# ---- system assumptions ----
# OS: Ubuntu 20.04+ (LTS)
# Dependencies: arecord (alsa-utils), whisper.cpp built locally
# ----------------------------

WHISPER_DIR="$HOME/whisper.cpp"
MODEL="$WHISPER_DIR/models/ggml-base.en.bin"

OUT_DIR="$HOME/dictation"
OUT_FILE="$OUT_DIR/dialogue.txt"
CHUNK="$OUT_DIR/chunk.wav"
CHUNK_SECONDS=6

mkdir -p "$OUT_DIR"
touch "$OUT_FILE"

echo "" >> "$OUT_FILE"
echo "=== offline-dictate session: $(date) ===" >> "$OUT_FILE"
echo ""

while true; do
  # record one chunk
  arecord -f S16_LE -r 16000 -c 1 -d "$CHUNK_SECONDS" "$CHUNK" \
    >/dev/null 2>&1

  # transcribe (silence whisper internals)
  TRANSCRIPT=$(
    "$WHISPER_DIR/build/bin/whisper-cli" \
      -m "$MODEL" \
      -f "$CHUNK" \
      -l en \
      2>/dev/null
  )

  # skip empty chunks
  if [ -z "$(echo "$TRANSCRIPT" | tr -d '[:space:]')" ]; then
    continue
  fi

  # print + append
  echo ""
  echo "[$(date '+%Y-%m-%d %H:%M:%S')]"
  echo "$TRANSCRIPT"

  {
    echo ""
    echo "[$(date '+%Y-%m-%d %H:%M:%S')]"
    echo "$TRANSCRIPT"
  } >> "$OUT_FILE"
done

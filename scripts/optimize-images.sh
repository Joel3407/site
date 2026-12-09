#!/usr/bin/env bash
# Turns every photo in inbox/ into a WebP in assets/img/, at most 1600px wide.
# Usage: bash scripts/optimize-images.sh
# Needs `cwebp` (pacman package: libwebp).

# Stop on the first error, and treat unset variables as mistakes.
set -eu

# Run from the repo root no matter where the script is called from.
cd "$(dirname "$0")/.."

if ! command -v cwebp >/dev/null; then
  echo "cwebp not found. Install it with: pkexec pacman -S --needed libwebp" >&2
  exit 1
fi

mkdir -p assets/img

# nullglob: if no file matches a pattern, the loop gets nothing instead of the pattern text.
shopt -s nullglob nocaseglob

count=0
for src in inbox/*.jpg inbox/*.jpeg inbox/*.png; do
  name=$(basename "${src%.*}")           # photo.JPG -> photo
  out="assets/img/${name}.webp"

  # Read the width from the file header; only shrink images wider than 1600px.
  # (cwebp's -resize 0 0 would keep the size, so we only pass -resize when needed.)
  width=$(python3 -I -c "
import struct,sys
d=open(sys.argv[1],'rb').read()
if d[:8]==b'\x89PNG\r\n\x1a\n':
    print(struct.unpack('>I',d[16:20])[0]); sys.exit()
i=2
while i<len(d):
    if d[i]!=0xFF: i+=1; continue
    m=d[i+1]
    if m in (0xC0,0xC1,0xC2):
        print(struct.unpack('>H',d[i+7:i+9])[0]); sys.exit()
    i+=2+struct.unpack('>H',d[i+2:i+4])[0]
" "$src")

  if [ "$width" -gt 1600 ]; then
    cwebp -quiet -q 80 -resize 1600 0 "$src" -o "$out"
  else
    cwebp -quiet -q 80 "$src" -o "$out"
  fi

  # Print the final size: these go into the HTML width and height attributes.
  size=$(python3 -I -c "
import struct,sys
d=open(sys.argv[1],'rb').read()
k=d[12:16]
if k==b'VP8 ': w,h=struct.unpack('<HH',d[26:30]); print(w&0x3fff,h&0x3fff)
elif k==b'VP8L':
    b=struct.unpack('<I',d[21:25])[0]; print((b&0x3fff)+1,((b>>14)&0x3fff)+1)
else:
    w=int.from_bytes(d[24:27],'little')+1; h=int.from_bytes(d[27:30],'little')+1; print(w,h)
" "$out")
  echo "$out  ->  width/height: $size"
  count=$((count + 1))
done

echo "Done: $count image(s) converted."

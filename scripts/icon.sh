set -eu
dir="$1/Dispa.iconset"
mkdir -p "$dir"
for size in 16 32 128 256 512; do
  for scale in 1 2; do
    suffix=""
    if [ "$scale" = 2 ]; then suffix="@2x"; fi
    px=$((size*scale))
    sips -z "$px" "$px" Icon.png --out "$dir/icon_${size}x${size}${suffix}.png" >/dev/null
  done
done
iconutil -c icns "$dir" -o "$2/Dispa.icns"

#!/usr/bin/env bash
# Download the pinned build tools into tools/ and verify their checksums.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p tools

fetch() {  # fetch <file> <url> <sha256>
  local file=tools/$1 url=$2 sum=$3
  if [ -f "$file" ] && echo "$sum  $file" | sha256sum -c --quiet - 2>/dev/null; then
    echo "ok       $file"; return
  fi
  echo "fetching $file"
  curl -fsSL -o "$file.part" "$url"
  echo "$sum  $file.part" | sha256sum -c --quiet -
  mv "$file.part" "$file"
}

# apktool: decode/rebuild resources and the manifest.
fetch apktool.jar \
  https://github.com/iBotPeaches/Apktool/releases/download/v2.10.0/apktool_2.10.0.jar \
  c0350abbab5314248dfe2ee0c907def4edd14f6faef1f5d372d3d4abd28f0431
# baksmali 2.1.3: deodexes Dalvik (KitKat) odex files; later versions mis-resolve some
# quickened instructions of this app.
fetch baksmali-2.1.3.jar \
  https://bitbucket.org/JesusFreke/smali/downloads/baksmali-2.1.3.jar \
  01ec5e42ccd197658314967e86e311a695bc86b2ace32fc4ad95e34d3595750a
# baksmali 2.5.2: turns the compiled shim into smali.
fetch baksmali.jar \
  https://bitbucket.org/JesusFreke/smali/downloads/baksmali-2.5.2.jar \
  d3116248cce4f82ec5a31eb7f95ee75daff42ddf6eed0ab573973dc53fbad2e5

#!/bin/sh
# Rebuild the checked-in Ghostscript resource with the macOS toolchain.
set -eu

export PATH=/usr/bin:/bin:/usr/sbin:/sbin
export MACOSX_DEPLOYMENT_TARGET=15.6
root=$(cd "$(dirname "$0")/.." && pwd)
work=$(mktemp -d /tmp/eps-ghostscript.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
cd "$work"

version=10.07.0
sha256=ed6ea62022e3f4d5a6569b6efc9361b63a6d118bfcad8f0beb897c37885b5cad
curl -fLsS --retry 3 -o source.tar.gz \
    "https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/download/gs10070/ghostscript-$version.tar.gz"
echo "$sha256  source.tar.gz" | shasum -a 256 -c -

# Configure separately for each CPU. Ghostscript's build tools run on the host.
for arch in arm64 x86_64; do
    mkdir "$arch"
    tar -xzf source.tar.gz -C "$arch" --strip-components=1
    (
        cd "$arch"
        CC="clang -arch $arch" CCAUX=clang CFLAGS="-ffile-prefix-map=$PWD=." \
            ./configure --build="$(./config.guess)" --host="$arch-apple-darwin$(uname -r)" \
            --with-drivers=bbox,pdfwrite,pngalpha --enable-compile-inits \
            --disable-cups --disable-dbus --disable-fontconfig --disable-gtk \
            --without-x --without-ijs --without-libpaper --without-libidn \
            --without-tesseract --disable-contrib --enable-mkromfs-quiet
        make -s -j"$(sysctl -n hw.ncpu)" bin/gs
        lipo bin/gs -verify_arch "$arch"
    )
done

lipo -create arm64/bin/gs x86_64/bin/gs -output parser
codesign --force --sign - --identifier gs parser
mv parser "$root/Resources/parser"

#!/usr/bin/env bash
# Wraps the Rust Missive binary (suite-rs crates/missive) into the `missive` .deb.
#   scripts/build_deb.sh <missive binary> <version> <out dir>
# Same layout as the Python builds (/opt/missive/Missive + /usr/bin/missive), so upgrades replace them in place and
# anything pointing at /opt/missive/Missive keeps working.
set -euo pipefail
bin=$1 version=$2 out=$3
here=$(cd "$(dirname "$0")/.." && pwd)
id=io.github.quezka.Missive
arch=$(dpkg --print-architecture)
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
install -Dm755 "$bin" "$stage/opt/missive/Missive"
mkdir -p "$stage/usr/bin"
ln -s /opt/missive/Missive "$stage/usr/bin/missive"
install -Dm644 "$here/packaging/$id.desktop" "$stage/usr/share/applications/$id.desktop"
install -Dm644 "$here/packaging/$id.metainfo.xml" "$stage/usr/share/metainfo/$id.metainfo.xml"
install -Dm644 "$here/missive/assets/icon.svg" "$stage/usr/share/icons/hicolor/scalable/apps/$id.svg"
"$bin" --write-icon "$stage/icon.png"
install -Dm644 "$stage/icon.png" "$stage/usr/share/icons/hicolor/256x256/apps/$id.png"
rm "$stage/icon.png"
mkdir -p "$stage/usr/share/doc/missive"
cat > "$stage/usr/share/doc/missive/copyright" <<COPY
Format: https://www.debian.org/doc/packaging-manuals/copyright-format/1.0/
Upstream-Name: Missive
Source: https://github.com/Quezka/missive

Files: *
Copyright: $(date +%Y) Quezka <arsdom15@gmail.com>
License: GPL-3.0-or-later
 On Debian systems, the full text of the GNU General Public License version 3
 can be found in /usr/share/common-licenses/GPL-3.
COPY
size=$(du -sk "$stage/opt" "$stage/usr" | awk '{s+=$1} END {print s}')
mkdir -p "$stage/DEBIAN"
cat > "$stage/DEBIAN/control" <<CONTROL
Package: missive
Version: $version
Architecture: $arch
Maintainer: Quezka <arsdom15@gmail.com>
Installed-Size: $size
Depends: libc6, libxkbcommon0, libwayland-client0, libvulkan1 | libegl1, libdbus-1-3
Recommends: gnome-keyring | kwalletmanager
Section: mail
Priority: optional
Homepage: https://github.com/Quezka/missive
Description: A calm, private mail client
 Missive reads your mail over IMAP without changing it and sends only what you
 write: threads, search, a safe view of HTML mail with remote pictures blocked.
CONTROL
mkdir -p "$out"
dpkg-deb --root-owner-group -Zxz --build "$stage" "$out/missive_${version}_${arch}.deb"

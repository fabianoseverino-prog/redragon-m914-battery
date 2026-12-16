#!/usr/bin/env bash
set -euo pipefail

PKG_DIR="build/pkg"
VERSION=$(awk "/^Version:/ {print \$2}" debian/control)
OUT="redragon-m914-battery_${VERSION}_all.deb"

rm -rf build
mkdir -p "${PKG_DIR}/DEBIAN" "${PKG_DIR}/usr/bin" "${PKG_DIR}/etc/udev/rules.d" "${PKG_DIR}/etc/xdg/autostart" "${PKG_DIR}/usr/share/applications"

cp debian/control debian/postinst "${PKG_DIR}/DEBIAN/"
chmod 755 "${PKG_DIR}/DEBIAN/postinst"

cp src/bin/m914-battery src/bin/m914-tray "${PKG_DIR}/usr/bin/"
chmod 755 "${PKG_DIR}/usr/bin/m914-battery" "${PKG_DIR}/usr/bin/m914-tray"

cp src/udev/99-redragon-m914.rules "${PKG_DIR}/etc/udev/rules.d/"
cp src/desktop/m914-tray.desktop "${PKG_DIR}/etc/xdg/autostart/"
cp src/desktop/m914-tray.desktop "${PKG_DIR}/usr/share/applications/"

dpkg-deb --build --root-owner-group "${PKG_DIR}" "${OUT}"
echo "Pacote gerado com sucesso: ${OUT}"

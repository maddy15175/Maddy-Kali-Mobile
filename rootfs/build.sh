
#!/usr/bin/env bash
set -euo pipefail

ROOTFS="${ROOTFS:-$PWD/kali-rootfs}"
ARCH="arm64"
RELEASE="kali-rolling"

mkdir -p "$ROOTFS"

apt-get update
apt-get install -y \
  debootstrap \
  qemu-user-static \
  binfmt-support

debootstrap \
  --arch="$ARCH" \
  --foreign \
  "$RELEASE" \
  "$ROOTFS" \
  http://http.kali.org/kali

cp /usr/bin/qemu-aarch64-static \
  "$ROOTFS/usr/bin/"

chroot "$ROOTFS" /debootstrap/debootstrap --second-stage

cat > "$ROOTFS/etc/apt/sources.list" <<'EOF'
deb http://http.kali.org/kali kali-rolling main contrib non-free non-free-firmware
EOF

chroot "$ROOTFS" apt-get update

chroot "$ROOTFS" apt-get install -y \
  phosh \
  phoc \
  phosh-mobile-settings \
  gnome-session-bin \
  gnome-settings-daemon \
  dbus \
  network-manager \
  sudo \
  openssh-server \
  weston \
  mesa-utils \
  kali-linux-default

echo "Maddy Kali ARM64 rootfs build complete."


#!/bin/bash
set -e

echo "================================"
echo "       CECURITY HACK 1.0"
echo "================================"

export DEBIAN_FRONTEND=noninteractive

apt-get update

apt-get install -y \
  live-build \
  debootstrap \
  squashfs-tools \
  xorriso \
  grub-pc-bin \
  grub-efi-amd64-bin \
  grub-common \
  ca-certificates

mkdir -p config/package-lists

cat > config/package-lists/cecurity.list.chroot <<'EOF'
linux-image-amd64
systemd-sysv
live-boot
live-config
sudo
network-manager
firefox-esr
xfce4
xfce4-terminal
xfce4-goodies
geany
git
curl
wget
nano
python3
python3-pip
python3-venv
nmap
whois
dnsutils
EOF

lb config \
  --distribution bookworm \
  --architectures amd64 \
  --binary-images iso-hybrid \
  --debian-installer false \
  --archive-areas "main contrib non-free non-free-firmware" \
  --iso-application "CECURITY HACK" \
  --iso-volume "CECURITY_HACK"

lb build

echo "CECURITY HACK BUILD COMPLETE!"


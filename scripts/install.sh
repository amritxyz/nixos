#!/usr/bin/env bash
# NixOS fresh-install script for the nyx flake.
# Run from the NixOS minimal ISO as root (or via sudo).
# This is DESTRUCTIVE: it wipes the disk configured in disko.nix.

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FLAKE_ATTR="nyx"
DISKO_FILE="${REPO_DIR}/disko.nix"
HOSTNAME="nyx"
USERNAME="void"

# helpers
c_red()   { printf '\033[31m%s\033[0m\n' "$*"; }
c_green() { printf '\033[32m%s\033[0m\n' "$*"; }
c_yel()   { printf '\033[33m%s\033[0m\n' "$*"; }
c_blue()  { printf '\033[34m%s\033[0m\n' "$*"; }

die() { c_red "ERROR: $*"; exit 1; }

confirm() {
  local prompt="$1"
  read -r -p "${prompt} [y/N] " ans
  [[ "${ans}" =~ ^[Yy]$ ]]
}

# 0. sanity
[[ $EUID -eq 0 ]] || die "Run as root (sudo bash scripts/install.sh)."
[[ -f "${REPO_DIR}/flake.nix" ]] || die "flake.nix not found in ${REPO_DIR}."
[[ -f "${DISKO_FILE}" ]] || die "disko.nix not found in ${REPO_DIR}."
command -v lsblk >/dev/null || die "lsblk missing."

c_blue "==> Repo: ${REPO_DIR}"

# 1. network
c_blue "==> Checking network..."
if ! ping -c 1 -W 2 nixos.org >/dev/null 2>&1; then
  c_yel "No network. Trying to bring up WiFi via nmcli..."
  if command -v nmcli >/dev/null; then
    nmcli device wifi list || true
    read -r -p "SSID: " ssid
    read -r -s -p "Password: " pw; echo
    nmcli device wifi connect "${ssid}" password "${pw}" || die "WiFi connect failed."
  else
    die "No network and nmcli not available."
  fi
fi
ping -c 1 -W 3 nixos.org >/dev/null || die "Still no network."
c_green "Network OK."

# 2. disk selection
c_blue "==> Disks:"
lsblk -d -o NAME,SIZE,MODEL,TYPE | grep -v loop || true

DISK_DEV="$(grep -E '^\s*device\s*=' "${DISKO_FILE}" | head -n1 | sed -E 's/.*"(.*)".*/\1/')"
[[ -n "${DISK_DEV}" ]] || die "Could not parse device from disko.nix."
c_yel "disko.nix targets: ${DISK_DEV}"
lsblk -no SIZE "${DISK_DEV}" 2>/dev/null || die "Device ${DISK_DEV} not found."

confirm "This will ERASE ${DISK_DEV}. Continue?" || die "Aborted."
read -r -p "Type the disk name exactly (${DISK_DEV}) to confirm: " typed
[[ "${typed}" == "${DISK_DEV}" ]] || die "Mismatch. Aborted."

# 3. disko
c_blue "==> Running disko (partition + format + mount)..."
nix --extra-experimental-features "nix-command flakes" \
  run github:nix-community/disko/latest -- \
  --mode disko "${DISKO_FILE}"
c_green "disko done."

lsblk -f
mount | grep -E '/mnt(/| )' || die "/mnt not mounted correctly."

# 4. hardware-configuration
c_blue "==> Generating hardware-configuration.nix..."
nixos-generate-config --root /mnt --no-filesystems
if [[ -f /mnt/etc/nixos/hardware-configuration.nix ]]; then
  # Merge: keep our repo's trimmed file, but splice in kernel modules
  # from the generated one so hardware-specific drivers are present.
  cp /mnt/etc/nixos/hardware-configuration.nix \
     "${REPO_DIR}/hardware-configuration.generated.nix"
  c_yel "Generated hardware file saved as hardware-configuration.generated.nix."
  c_yel "Compare boot.initrd.availableKernelModules / boot.kernelModules and merge if needed."
fi

# 5. pre-flight checks
c_blue "==> Pre-flight checks..."
grep -q "hostName = \"${HOSTNAME}\"" "${REPO_DIR}/configuration.nix" \
  || die "configuration.nix hostName is not ${HOSTNAME}."
grep -q "users.users.${USERNAME}" "${REPO_DIR}/configuration.nix" \
  || die "configuration.nix has no users.users.${USERNAME}."
grep -q "home.username = \"${USERNAME}\"" "${REPO_DIR}/home/default.nix" \
  || die "home/default.nix home.username is not ${USERNAME}."
grep -q "nixosConfigurations.${FLAKE_ATTR}" "${REPO_DIR}/flake.nix" \
  || die "flake.nix has no nixosConfigurations.${FLAKE_ATTR}."
c_green "Pre-flight OK."

# 6. update flake inputs
c_blue "==> Updating flake inputs..."
( cd "${REPO_DIR}" && nix --extra-experimental-features "nix-command flakes" flake update )
c_green "Flake updated."

# 7. install
c_blue "==> Installing NixOS (this builds the whole system)..."
nixos-install --flake "${REPO_DIR}#${FLAKE_ATTR}"
c_green "NixOS installed."

# 8. post-install
c_blue "==> Post-install: cloning repo into user's home..."
mkdir -p /mnt/home/${USERNAME}/.local/git-repos
if [[ -d "${REPO_DIR}/.git" ]]; then
  # Copy the working repo (includes uncommitted changes)
  cp -a "${REPO_DIR}" "/mnt/home/${USERNAME}/.local/git-repos/nixos"
else
  c_yel "No .git in ${REPO_DIR}; skipping repo copy. Clone manually after boot."
fi
chown -R 1000:100 /mnt/home/${USERNAME}/.local/git-repos/nixos 2>/dev/null || true

# Seed the user password so first login works without a trip through root
c_blue "==> Setting password for ${USERNAME}..."
nixos-enter --root /mnt -c "passwd ${USERNAME}" || \
  c_yel "Could not set user password inside chroot; set it after first boot with 'passwd'."

# 9. done
cat <<EOF

$(c_green "=== Install complete ===")

Next steps:
  1. Remove the USB stick.
  2. Reboot:  reboot
  3. Log in as '${USERNAME}' at the greetd/tuigreet prompt.
  4. Rebuild from the cloned repo:
       sudo nixos-rebuild switch --flake ~/.local/git-repos/nixos#${FLAKE_ATTR}
     (or just run 'nrs', which is aliased to this.)

Notes:
  - Generated hardware file (for reference only):
      ${REPO_DIR}/hardware-configuration.generated.nix
    Compare its initrd/kernel modules with the trimmed one in the repo
    and merge anything missing (nvme, kvm-intel/amd, card readers, etc).
  - If the greetd login fails, check:
      journalctl -b -u greetd
  - If Home Manager activation complained about existing files,
    look for '*.backup' files in ~/.config and remove or merge them.

EOF

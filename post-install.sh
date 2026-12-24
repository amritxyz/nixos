#!/usr/bin/env bash
# Run once per user after first login. These live in your own git repos, outside Nix.
set -euo pipefail

clone() { [ -d "$2" ] || git clone --depth=1 "$1" "$2"; }

clone https://codeberg.org/amrit/nvim.git "$HOME/.config/nvim"
clone https://codeberg.org/amritxyz/arch-wall.git "$HOME/.local/share/arch-wall"
wget -q --show-progress -O "$HOME/.local/share/arkenfox.js" \
	https://codeberg.org/amritxyz/user.js/raw/branch/main/fast.js
echo "Done. To apply user.js to Firefox run firefox.sh (it WIPES the default Firefox profile)."
echo "For GPG and pass run pass-setup.sh."

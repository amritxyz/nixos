#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

# 1. Make sure the flake inputs are current
nix flake update

# 2. Partition / format / mount using disko.
#    WARNING: this erases the disk configured in disko.nix.
sudo nix run github:nix-community/disko -- --mode disko ./disko.nix

# 3. Install NixOS
sudo nixos-install --flake .#nyx

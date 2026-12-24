# nyx

## Before installing (the disk gets erased)
Copy these off the machine: `~/.config/gnupg`, `~/.local/share/pass`, SSH keys,
Firefox profile, everything you care about in `~/.local` and `/opt/void`.

## Install
Boot the NixOS 26.11 ISO (UEFI), connect to the network (`nmtui`), copy this folder over, then:

    sudo bash install.sh

Reboot, log in on tty1 (Mango starts), then run once per user:

    bash /home/void/.local/git-repos/nixos/post-install.sh

(The `work` user cannot read void's home: clone the repo or copy that script for them.)

## Daily use
- Edited app configs or dotfiles: `hms` (your user only, no sudo, lasts until reboot). Then `nrs` to keep them.
- Packages, services, users, system: `nrs` (full rebuild). Commit `flake.lock` and `hosts/nyx/hardware.nix`.
- Update versions: `nix flake update`, then `nrs`. Roll back from the boot menu.
- Apps: `home/packages.nix` (nixos-unstable, both users). System tools: `modules/packages.nix` (26.11).
  Newest apps only: `nix flake update nixpkgs-unstable`, then `nrs`.
- Users: `users.nix`. Work-only packages: `home/work.nix`. Fill in the work git identity.
- C/SDL/raylib: `nix develop ~/.local/git-repos/nixos#c` (also `#mingw`, `#wasi`).
- App configs: `home/generated/*.nix`. Theme colors: `home/generated/theme.nix`.

## Where things differ from the Arch setup
- Mango is 0.19.4 from nixpkgs.
- Docker is rootless (no docker group). `work` has no sudo (`admin = false`).
- gpg-agent uses the fuzzel pinentry, managed by Home Manager.
- Raylib comes from nixpkgs, not your fork. wine-mono, the music/books tarballs and postgres are not included.
- Old Hyprland/wofi config is dropped.

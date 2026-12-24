# Mirrors dotfiles/packages/*.lst. Library headers (sdl, raylib...) live in shells.nix.
{ pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; [
    # base
    (lib.lowPrio clang) clang-tools file
    gcc gnumake binutils pkg-config autoconf automake patch
    pulsemixer brightnessctl wlr-randr
    # intel
    libva-utils
    # daemons, deps
    mako kanshi wl-mirror libnotify polkit_gnome adwaita-icon-theme fcft glib
    libsForQt5.qtwayland libsForQt5.qt5ct qt6.qtwayland kdePackages.qt6ct
    nettools inetutils
    # wm (used by keybinds and scripts)
    fuzzel slurp swaybg grim wl-clipboard wl-clip-persist wtype waylock waybar
    cliphist playerctl pulseaudio satty xclip xdg-utils
    # apps, bloat
    foot qbittorrent neovim zathura firefox sqlitebrowser libreoffice
    # cli
    git wget curl fzf cmatrix calcurse fastfetch hugo unzip zip p7zip unrar
    man-pages yt-dlp bc tree dmidecode bash-completion pass gh tree-sitter
    # terminal
    lf (tesseract.override { enableLanguages = [ "eng" "nep" ]; }) tmux bleachbit
    ripgrep newsboat aerc senpai soju chafa ffmpegthumbnailer mediainfo lesspipe
    atool bmon btop poppler-utils
    # media
    mpv cmus imv darktable imagemagick ffmpeg wf-recorder audacity
    # dev, build
    git-lfs git-filter-repo zig zls rustup go jdk nodejs php
    (python3.withPackages (p: [ p.pip ])) pyright typescript wabt wasmtime
    cmake ninja meson maven typst
    # dev_ext, windows compat, ext, android
    gdb valgrind openssh openssl sshfs docker-compose
    wineWow64Packages.stable emscripten android-tools scrcpy
  ];
}

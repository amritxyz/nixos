{ pkgs, lib, ... }:
let
	tesseract = pkgs.tesseract.override {
		tesseractLanguages = [ "eng" "nep" ];
	};

	qt5ct = pkgs.libsForQt5.qt5ct;
	qt6ct = pkgs.qt6Packages.qt6ct;
in
{
	home.packages = with pkgs; [
		# base
		gcc
		gnumake
		pkg-config
		binutils
		gnused
		gnutar
		gzip
		bzip2
		xz
		patch
		diffutils
		findutils
		file
		pulsemixer
		brightnessctl
		btop
		xdg-desktop-portal-wlr
		xdg-desktop-portal-gtk
		wlr-randr

		# fonts
		hack-font
		dejavu_fonts
		liberation_ttf
		carlito
		caladea
		nerd-fonts.symbols-only
		inter
		noto-fonts
		noto-fonts-emoji
		gsfonts

		# daemons
		bluez
		mako
		kanshi
		wl-mirror

		# deps
		libnotify
		polkit_gnome
		adwaita-icon-theme
		qt5ct
		qt6ct
		fcft

		# terminal
		lf
		tesseract
		tmux
		bleachbit
		ripgrep
		newsboat
		aerc
		senpai
		soju
		chafa
		ffmpegthumbnailer
		mediainfo
		lesspipe
		atool
		bmon

		# cli
		wget
		fzf
		curl
		cmatrix
		calcurse
		fastfetch
		hugo
		unzip
		man-db
		man-pages
		yt-dlp
		bc
		tree
		dmidecode
		bash-completion
		pass
		gh
		tree-sitter-cli

		# media
		mpv
		cmus
		imv
		darktable
		imagemagick
		wf-recorder
		audacity

		# wm
		fuzzel
		slurp
		swaybg
		grim
		mango
		wl-clipboard
		wl-clip-persist
		wtype
		waylock
		waybar

		# apps
		foot
		qbittorrent
		neovim
		zathura
		zathura-pdf-poppler

		# dev
		git-lfs
		git-filter-repo
		zls
		rustup
		go
		jdk
		nodejs
		npm
		php
		python3
		python3Packages.pip
		pyright
		typescript
		wabt
		wasmtime

		# build
		cmake
		ninja
		meson
		maven

		# dev_ext
		gdb
		valgrind
		openssh
		openssl
		sshfs
		docker
		docker-compose

		# android
		android-tools
		scrcpy

		# bloat
		sqlitebrowser
		firefox

		# deps_ext
		net-tools
		inetutils

		# libs
		glew
		glfw

		# bat
		tlp

		# tex
		typst

		# sdl
		sdl3
		sdl3-ttf
		sdl3-image
		SDL2
		SDL2_ttf
		SDL2_image
		raylib

		# qt theme
		kvantum
	]
	++ lib.optionals pkgs.stdenv.hostPlatform.isx86_64 [
		vulkan-intel
		intel-media-driver
		libvpl
		vpl-gpu-rt
		libva-utils
	];
}

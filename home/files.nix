{ config, lib, pkgs, ... }:
let
	configDirs = [
		"aerc"
		"btop"
		"cmus"
		"fastfetch"
		"fontconfig"
		"foot"
		"fuzzel"
		"fzf"
		"gnupg"
		"gtk-2.0"
		"imv"
		"kanshi"
		"lf"
		"mako"
		"mango"
		"mpv"
		"newsboat"
		"npm"
		"pulse"
		"python"
		"shell"
		"sqlitebrowser"
		"tmux"
		"waybar"
		"wget"
		"xdg-desktop-portal"
		"zathura"
	];
in
{
	xdg.configFile =
		lib.genAttrs configDirs (name: {
			source = (../config) + "/${name}";
			recursive = true;
		})
	// {
		"autostart".source = ../config/autostart;
		"mimeapps.list".source = ../config/mimeapps.list;
		"user-dirs.dirs".source = ../config/user-dirs.dirs;

		# Home Manager owns settings.ini, but not these CSS files.
		"gtk-3.0/gtk.css".source = ../config/gtk-3.0/gtk.css;
		"gtk-4.0/gtk.css".source = ../config/gtk-4.0/gtk.css;
	};

	home.file.".local/bin" = {
		source = ../local/bin;
		recursive = true;
	};

	home.file.".local/share" = {
		source = ../local/share;
		recursive = true;
	};
}

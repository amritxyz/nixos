{ pkgs, ... }:
{
	gtk = {
		enable = true;

		theme = {
			name = "Adwaita-dark";
			package = pkgs.gnome-themes-extra;
		};

		iconTheme = {
			name = "Adwaita";
			package = pkgs.adwaita-icon-theme;
		};

		gtk3.extraConfig = {
			gtk-application-prefer-dark-theme = "true";
		};

		gtk4.extraConfig = {
			gtk-application-prefer-dark-theme = "true";
		};
	};

	dconf.settings = {
		"org/gnome/desktop/interface" = {
			color-scheme = "prefer-dark";
			gtk-theme = "Adwaita-dark";
			cursor-theme = "Adwaita";
			cursor-size = 16;
			font-name = "sans 12";
			monospace-font-name = "mono 9";
		};

		"org/gnome/desktop/wm/preferences" = {
			button-layout = "none";
			action-double-click-titlebar = "none";
			action-middle-click-titlebar = "none";
			titlebar-font = "none";
		};
	};
}

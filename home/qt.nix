{ ... }:
{
	xdg.configFile = {
		"qt5ct".source = ../config/qt5ct;
		"qt6ct".source = ../config/qt6ct;
	};

	home.sessionVariables = {
		QT_QPA_PLATFORM = "wayland;xcb";
		QT_QPA_PLATFORMTHEME = "qt5ct";
		QT_AUTO_SCREEN_SCALE_FACTOR = "1";
		QT_STYLE_OVERRIDE = "kvantum";

		SDL_VIDEODRIVER = "wayland,x11";
		MOZ_ENABLE_WAYLAND = "1";
		ELECTRON_OZONE_PLATFORM_HINT = "wayland";
		NIXOS_OZONE_WL = "1";
	};
}

{ config, pkgs, lib, ... }:
{
	imports = [
		./hardware-configuration.nix
	];

	# Boot
	boot.loader.systemd-boot.enable = true;
	boot.loader.efi.canTouchEfiVariables = true;
	boot.kernelPackages = pkgs.linuxPackages_latest;

	# Networking
	networking.hostName = "nyx";
	networking.networkmanager.enable = true;
	networking.firewall.enable = false;

	# Locale / time
	time.timeZone = "Asia/Kathmandu";
	i18n.defaultLocale = "en_US.UTF-8";
	console.keyMap = "us";

	# X11 / XWayland and keyboard
	services.xserver = {
		enable = true;
		autoRepeatDelay = 250;
		autoRepeatInterval = 50;
		xkb = {
			layout = "us";
			variant = "";
			options = "caps:swapescape,ctrl:menu_rctrl";
		};
	};

	services.libinput.enable = true;

	# User
	users.users.void = {
		isNormalUser = true;
		description = "void";
		extraGroups = [
			"networkmanager"
			"wheel"
			"docker"
		];
		shell = pkgs.bash;
		packages = with pkgs; [];
	};

	# Nix
	nixpkgs.config.allowUnfree = true;

	nix.settings = {
		experimental-features = [ "nix-command" "flakes" ];
		auto-optimise-store = true;
		trusted-users = [ "root" "@wheel" ];
	};

	nix.gc = {
		automatic = true;
		dates = "weekly";
		options = "--delete-older-than 30d";
	};

	# System packages needed before Home Manager / by greetd
	environment.systemPackages = with pkgs; [
		mango
		greetd.tuigreet
		xdg-desktop-portal-wlr
		xdg-desktop-portal-gtk
		git
		wget
		curl
		firefox
	];

	environment.sessionVariables = {
		NIXOS_OZONE_WL = "1";
		MOZ_ENABLE_WAYLAND = "1";
		ELECTRON_OZONE_PLATFORM_HINT = "wayland";
	};

	# Portals for Mango / wlroots
	xdg.portal = {
		enable = true;
		extraPortals = with pkgs; [
			xdg-desktop-portal-wlr
			xdg-desktop-portal-gtk
		];

		config = {
			common = {
				"org.freedesktop.impl.portal.ScreenCast" = "wlr";
				"org.freedesktop.impl.portal.Screenshot" = "wlr";
				"org.freedesktop.impl.portal.FileChooser" = "gtk";
			};

			mango = {
				default = [ "wlr" "gtk" ];
				"org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
				"org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
				"org.freedesktop.impl.portal.FileChooser" = [ "gtk" ];
			};
		};
	};

	# Login manager: greetd -> Mango
	services.greetd = {
		enable = true;
		settings.default_session = {
			command = "${pkgs.greetd.tuigreet}/bin/tuigreet --time --remember --cmd mango";
			user = "greeter";
		};
	};

	services.displayManager.sessionPackages = [ pkgs.mango ];

	# Desktop services
	programs.dconf.enable = true;

	programs.gnupg.agent = {
		enable = true;
		enableSSHSupport = true;
	};

	hardware.bluetooth.enable = true;
	hardware.bluetooth.powerOnBoot = true;

	hardware.graphics = {
		enable = true;
		extraPackages = with pkgs; [
			intel-media-driver
			libvpl
			vpl-gpu-rt
			vulkan-intel
		];
	};

	services.tlp.enable = true;
	services.udisks2.enable = true;
	services.gvfs.enable = true;
	services.fstrim.enable = true;
	services.openssh.enable = true;
	services.gnome.gnome-keyring.enable = true;
	services.upower.enable = true;

	virtualisation.docker.enable = true;

	system.stateVersion = "25.05";
}

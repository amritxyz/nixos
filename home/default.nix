{ config, pkgs, lib, ... }:
{
	imports = [
		./git.nix
		./gtk.nix
		./qt.nix
		./shell.nix
		./files.nix
		./packages.nix
	];

	home.username = "void";
	home.homeDirectory = "/home/void";
	home.stateVersion = "25.05";
}

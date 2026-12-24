{
  description = "nyx - reproducible NixOS";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, disko, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      users = import ./users.nix;
      host = import ./hosts/nyx/vars.nix;
    in
    {
      nixosConfigurations.nyx = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit users host; };
        modules = [
          disko.nixosModules.disko
          home-manager.nixosModules.home-manager
          ./hosts/nyx
        ];
      };

      userNames = toString (builtins.attrNames users);
      packages.${system}.disko = disko.packages.${system}.disko;
      devShells.${system} = import ./shells.nix { inherit pkgs; };
    };
}

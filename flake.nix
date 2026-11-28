{

  description = "nix flake config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nullshell = {
      url = "github:x3ng/nullshell/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-hardware = {
      url = "github:NixOS/nixos-hardware";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      nixos-hardware,
      home-manager,
      nullshell,
      disko,
      ...
    }:
    {
      nixosConfigurations."ocean" = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit nixos-hardware; };
        modules = [
          disko.nixosModules.disko
          nullshell.nixosModules.default
          ./hosts/ocean
        ];
      };

      homeConfigurations."xen@ocean" = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.x86_64-linux;
        modules = [
          ./home/home.nix
        ];
      };
    };
}

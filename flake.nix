{

  description = "nix flake config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    openchamber.url = "github:openchamber/openchamber";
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
      openchamber,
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

      homeConfigurations.xen = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.x86_64-linux;
        extraSpecialArgs = { inherit openchamber; };
        modules = [
          ./home/home.nix
        ];
      };
    };
}

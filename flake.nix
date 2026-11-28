{
  description = "Nixos config flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dolphin-overlay.url = "github:MattiDragon/dolphin-overlay";

  };

  outputs =
    {
      self,
      nixpkgs,
      dolphin-overlay,
      ...
    }@inputs:
    {
      nixosConfigurations.pavilion = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/pavilion/configuration.nix
          inputs.home-manager.nixosModules.default
          { nixpkgs.overlays = [ dolphin-overlay.overlays.default ]; }
        ];
      };
      nixosConfigurations.precision = nixpkgs.lib.nixosSystem {
        modules = [
          ./hosts/precision/configuration.nix
          inputs.home-manager.nixosModules.default
        ];
      };
    };
}

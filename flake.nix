{
  description = "Nixos config flake";

  outputs = {...} @ args: let
    inputs = (import ./.tack) {
      overrides = args.tackOverrides or {};
    };
    inherit (inputs) nixpkgs;
  in {
    nixosConfigurations.pavilion = nixpkgs.lib.nixosSystem {
      specialArgs = {inherit inputs;};
      modules = [
        ./hosts/pavilion/configuration.nix
        inputs.home-manager.nixosModules.default
      ];
    };

    nixosConfigurations.precision = nixpkgs.lib.nixosSystem {
      specialArgs = {inherit inputs;};
      modules = [
        ./hosts/precision/configuration.nix
        inputs.home-manager.nixosModules.default
      ];
    };
  };
}

{
  inputs,
  ...
}:

{
  imports = [
    ../common/configuration.nix
    ../common/programs.nix
    ../common/services.nix

    ./hardware-configuration.nix
    ./config/packages/system.nix
    ./config/packages/devtools.nix
    ./config/services.nix
    ./config/programs.nix
    ./config/security.nix
  ];

  networking.hostName = "pavilion";

  home-manager = {
    extraSpecialArgs = { inherit inputs; };
    users = {
      "sachin" = import ./home.nix;
    };
  };
}

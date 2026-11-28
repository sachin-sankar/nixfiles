{ ... }:
{
  imports = [
    ../common/configuration.nix
    ../common/programs.nix
    ../common/services.nix

    ./hardware-configuration.nix
    ./units/netwatch-service.nix
    ./containers.nix
    ./packages.nix
    ./services.nix
    ./gaming.nix
  ];

  networking.hostName = "precision";
  console.keyMap = "sv-latin1";
}

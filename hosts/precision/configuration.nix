{ ... }:
{
  imports = [
    ../common/configuration.nix
    ../common/programs.nix
    ../common/services.nix

    ./services.nix
    ./hardware-configuration.nix

    ./units/netwatch-service.nix
    ./containers.nix
    ./gaming.nix
    ./packages.nix
  ];

  networking.hostName = "precision";
  console.keyMap = "sv-latin1";
}

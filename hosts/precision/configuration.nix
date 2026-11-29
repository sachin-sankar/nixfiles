{ ... }:
{
  imports = [
    ../common/configuration.nix
    ../common/programs.nix
    ../common/services.nix
    ../common/packages.nix

    ./services.nix
    ./packages.nix
    ./programs.nix
    ./hardware-configuration.nix

    ./units/netwatch-service.nix
    ./containers.nix
    ./gaming.nix
  ];

  networking.hostName = "precision";
  console.keyMap = "sv-latin1";
}

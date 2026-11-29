{ ... }:
{
  imports = [
    ../common/configuration.nix

    ./packages.nix
    ./programs.nix
    ./services.nix
    ./hardware-configuration.nix

    ./units/netwatch-service.nix
    ./gaming.nix
  ];

  networking.hostName = "precision";
  console.keyMap = "sv-latin1";
}

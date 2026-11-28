{
  ...
}:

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

  ];

  networking.hostName = "pavilion";

}

{
  ...
}:

{
  imports = [
    ../common/configuration.nix

    ./services.nix
    ./packages.nix
    ./programs.nix
    ./hardware-configuration.nix
  ];

  networking.hostName = "pavilion";

}

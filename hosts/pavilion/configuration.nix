{
  ...
}:

{
  imports = [
    ../common/configuration.nix
    ../common/programs.nix
    ../common/services.nix

    ./services.nix
    ./hardware-configuration.nix

    ./config/packages/system.nix
    ./config/packages/devtools.nix
    ./config/security.nix
    ./programs.nix
  ];

  networking.hostName = "pavilion";

}

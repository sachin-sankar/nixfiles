{...}: {
  imports = [
    ../common/configuration.nix

    ./services.nix
    ./packages.nix
    ./programs.nix
    ./hardware-configuration.nix
  ];

  networking.hostName = "pavilion";
  virtualisation.waydroid.enable = true;
  networking.nftables.enable = true;

  nix = {
    distributedBuilds = true;
    buildMachines = [
      {
        hostName = "100.88.73.86";
        sshUser = "sachin";
        sshKey = "/root/.ssh/nix_builder";
        systems = ["x86_64-linux"];
      }
    ];
  };
}

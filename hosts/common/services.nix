_: {
  services = {
    tuned.enable = true;
    upower.enable = true;
    udisks2.enable = true;
    playerctld.enable = true;
    gvfs.enable = true;
    tailscale.enable = true;
    bootvine.enable = true;
    displayManager.ly.enable = true;

    openssh = {
      enable = true;
      settings = {
        PermitRootLogin = "no";
        PasswordAuthentication = true;
      };
    };

    logind = {
      enable = true;
      settings.Login = {
        HandleLidSwitch = "ignore";
        HandleLidSwitchExternalPower = "ignore";
        HandleLidSwitchDocked = "ignore";
      };
    };
  };

  home-manager.users.sachin.services = {
    gnome-keyring.enable = true;
    udiskie.enable = true;
  };
}

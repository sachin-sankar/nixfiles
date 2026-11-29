{
  inputs,
  pkgs,
  ...
}: {
  imports = [
    ./packages.nix
    ./programs.nix
    ./services.nix

    ./security.nix
    ./units/check-downloads.nix
  ];

  networking = {
    networkmanager.enable = true;
    firewall.enable = false;
  };

  boot.loader = {
    efi.canTouchEfiVariables = true;
    systemd-boot = {
      enable = true;
      editor = false;
      configurationLimit = 10;
      consoleMode = "max";
    };
  };

  users = {
    defaultUserShell = pkgs.zsh;
    users."sachin" = {
      isNormalUser = true;
      description = "sachin";
      extraGroups = [
        "networkmanager"
        "wheel"
        "docker"
        "gamemode"
      ];
      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAID5GbRgWQOo79vZ5FWsSXhUGLHcLxNq8SCQqmlYBcBpO sachin@pavilion"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINLjEIgTqgcC1Gf0Sx02HsrCYo54eb+FGjxtdi1++UoB root@pavilion"
      ];
    };
  };

  systemd.targets = {
    sleep.enable = false;
    suspend.enable = false;
    hibernate.enable = false;
    "hybrid-sleep".enable = false;
  };

  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 100;
    priority = 100;
  };

  fonts.packages = with pkgs; [
    ioskeley-mono.term-nf
  ];

  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      trusted-users = [
        "root"
        "sachin"
      ];
    };
  };

  virtualisation.docker.enable = true;

  nixpkgs.config.allowUnfree = true;

  time.timeZone = "Asia/Kolkata";

  i18n = {
    defaultLocale = "en_IN";
    extraLocaleSettings = {
      LC_ADDRESS = "en_IN";
      LC_IDENTIFICATION = "en_IN";
      LC_MEASUREMENT = "en_IN";
      LC_MONETARY = "en_IN";
      LC_NAME = "en_IN";
      LC_NUMERIC = "en_IN";
      LC_PAPER = "en_IN";
      LC_TELEPHONE = "en_IN";
      LC_TIME = "en_IN";
    };
  };

  home-manager = {
    extraSpecialArgs = {inherit inputs;};
    users = {
      "sachin" = import ./home.nix;
    };
  };

  system.stateVersion = "26.05";
}

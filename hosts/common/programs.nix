{ ... }: {

  programs = {
    nix-ld.enable = true;
    zoxide.enable = true;
    dconf.enable = true;
    lazygit.enable = true;
    bat.enable = true;
    starship.enable = true;

    niri = {
      enable = true;
      useNautilus = false;
    };

    localsend = {
      enable = true;
    };

    zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestions.enable = true;
      syntaxHighlighting.enable = true;
    };

    neovim = {
      enable = true;
      defaultEditor = true;
    };

    nh = {
      enable = true;
      flake = "/home/sachin/nixfiles";
    };
  };
}

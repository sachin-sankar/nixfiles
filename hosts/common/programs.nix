{pkgs, ...}: {
  programs = {
    nix-ld.enable = true;
    zoxide.enable = true;
    dconf.enable = true;
    lazygit.enable = true;
    bat.enable = true;
    starship.enable = true;
    steam.enable = true;

    niri = {
      enable = true;
      useNautilus = false;
    };

    localsend = {
      enable = true;
    };

    zsh = {
      enable = true;
      autosuggestions.enable = true;
      zsh-autoenv.enable = true;
      syntaxHighlighting.enable = true;
      ohMyZsh = {
        enable = true;
        theme = "robbyrussell";
        plugins = [
          "git"
          "npm"
          "history"
          "node"
          "rust"
          "deno"
        ];
      };
    };

    neovim = {
      enable = true;
      defaultEditor = true;
    };

    nh = {
      enable = true;
      flake = "/home/sachin/nixfiles";
    };

    devenv = {
      enable = true;
      enableZshIntegration = true;
      enableBashIntegration = true;
    };
  };

  home-manager.users.sachin.programs = {
    gh.enable = true;
    git = {
      enable = true;
      settings = {
        init.defaultBranch = "main";
        push.autoSetupRemote = true;
        pull.rebase = true;
        fetch.prune = true;
        user = {
          name = "Sachin Sankar";
          email = "mail.sachinsankar@gmail.com";
          signingkey = "9A94D74DAEBEF6984BD8EEF06DB07F269480470F";
        };
        commit.gpgsign = true;
        tag.gpgsign = false;
      };
    };

    yazi = {
      enable = true;
      settings = {
        mgr = {
          show_hidden = true;
        };
        plugin.prepend_previewers = [
          {
            url = "*.md";
            run = "piper -- CLICOLOR_FORCE=1 glow -w=$w -s=dark \"$1\"";
          }
        ];
      };
      plugins = {
        mount = pkgs.yaziPlugins.mount;
        ouch = pkgs.yaziPlugins.ouch;
        piper = pkgs.yaziPlugins.piper;
        wl-clipboard = pkgs.yaziPlugins.wl-clipboard;
      };
      keymap = {
        mgr.prepend_keymap = [
          {
            on = [
              "g"
              "m"
            ];
            run = "cd /run/media/sachin";
            desc = "Go to Media Drives";
          }
          {
            on = "M";
            run = "plugin mount";
            desc = "Mount manager";
          }
          {
            on = "C";
            run = "plugin ouch";
            desc = "Compress selected files";
          }
          {
            on = "<C-y>";
            run = "plugin wl-clipboard";
            desc = "Yank file to clipboard";
          }
        ];
      };
    };
  };
}

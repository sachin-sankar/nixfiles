{ ... }: {
  programs = {
    steam.enable = true;
    gamemode.enable = true;
    java.enable = true;
  };

  home-manager.users.sachin.programs = {
    yazi = {
      enable = true;
      settings = {
        mgr = {
          show_hidden = true;
        };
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
        ];
      };
    };
  };
}

{ pkgs, ... }: {

  services = {
    ollama = {
      enable = true;
      environmentVariables = {
        OLLAMA_ORIGINS = "*";
      };
      package = pkgs.ollama-vulkan;
    };

    xserver = {
      enable = true;
      videoDrivers = [ "amdgpu" ];
      xkb = {
        layout = "us";
        variant = "";
      };
    };

    syncthing = {
      enable = true;
      systemService = true;
      openDefaultPorts = true;
      overrideFolders = false;
      dataDir = "/home/sachin";
      user = "sachin";
    };
  };

  home-manager.users.sachin.services = {
    gnome-keyring.enable = true;
    udiskie.enable = true;
  };
}

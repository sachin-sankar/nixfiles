{pkgs, ...}: {
  imports = [./devtools.nix];
  environment.systemPackages = with pkgs; [
    # CLI
    kitty
    fzf
    mediainfo
    lsd
    rclone
    rsync
    fastfetch
    ripgrep
    wget
    gallery-dl
    aria2
    yt-dlp
    protonup-rs
    gum
    glow
    jq
    ouch-rar
    tack
    rom

    #GUI
    noctalia
    gnome-disk-utility
    mpv

    #LIB
    ntfs3g
    cliphist
    wl-clipboard
    file
    xwayland-satellite
  ];
}

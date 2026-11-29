{
  pkgs,
  inputs,
  ...
}: {
  environment.systemPackages = with pkgs; [
    # CLI
    btop-rocm
    restic
    mkvtoolnix-cli
    skills
    markitdown
    plantuml
    mat2
    exiftool
    sshfs
    rendercv
    markitdown
    omniroute

    # GUI
    rclone-browser
    bulky
    jellyfin-mpv-shim
    losslesscut
    mpv
    nomacs
    obsidian
    qbittorrent
    lutris
    proton-vpn
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    kdePackages.dolphin

    # LIB
    kdePackages.ffmpegthumbs
    kdePackages.kio-extras
    ffmpeg
    openssl
    protontricks
  ];
}

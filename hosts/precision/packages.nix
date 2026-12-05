{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    #CLI
    btop-cuda
    nvtop
    jq
    dix
    pnpm
    uv
    screen
  ];
}

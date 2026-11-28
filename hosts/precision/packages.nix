{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [

    #CLI
    btop-cuda
    nvtopPackages.nvidia
    jq
    dix
    pnpm
    uv
    screen
  ];
}

{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    go
    gcc
    typst
    rustc

    ty
    ruff
    templ
    gopls
    nixfmt
    bash-language-server
    docker-language-server
    docker-compose-language-service
    stylua
    lua-language-server
    tailwindcss-language-server
    tinymist
    oxlint
    oxfmt
    yaml-language-server
    yamllint
    taplo
    shfmt
    typstyle
    nixd
    vtsls
    texlab
    tex-fmt
    rust-analyzer

    pnpm
    bun
    uv
    docker
    docker-buildx
    docker-compose
    just
    github-cli
    cargo
    commitizen
    nixpkgs-track
    prek
    statix
    deadnix
  ];
}

{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    gcc

    #PYTHON
    ty
    ruff
    uv

    #GOLANG
    go
    templ
    gopls

    #RUST
    rustc
    rust-analyzer
    cargo

    #TYPST
    typst
    tinymist
    typstyle

    #NIX
    nixfmt
    statix
    deadnix
    nixd
    alejandra

    #DOCKER
    docker
    docker-buildx
    docker-compose
    docker-language-server
    docker-compose-language-service

    #LUA
    stylua
    lua-language-server

    #YAML/TOML
    yaml-language-server
    yamllint
    taplo

    #SHELL/BASH
    bash-language-server
    shfmt

    #TEX
    miktex
    texlab
    tex-fmt

    #WEB
    tailwindcss-language-server
    oxlint
    oxfmt
    vtsls
    pnpm
    bun

    #TOOLS
    just
    commitizen
    nixpkgs-track
    prek
    repomix
  ];
}

{ pkgs ? import <nixpkgs> { } }:

pkgs.buildEnv {
  name = "amenonuboko-packages";
  paths = with pkgs; [
    # Build tools (base-devel equivalent)
    gcc
    gnumake
    binutils
    pkg-config
    autoconf
    automake
    libtool
    patch

    # Core utilities
    git
    less
    man-db
    man-pages
    man-pages-posix
    which
    curl
    wget
    unzip
    zip
    gnutar

    # Shell & terminal multiplexer
    tmux
    zsh

    # Modern CLI tools
    eza
    bat
    ripgrep
    fd
    fzf
    jq
    wl-clipboard
    ghq
    starship
    wezterm
  ];
}

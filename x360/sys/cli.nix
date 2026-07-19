{ config, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Editors
    vim
    neovim
    neovim-remote
    micro

    # Search / navigation / files
    ripgrep
    fd
    fzf
    fselect
    tre
    bat
    eza
    zoxide
    yazi
    stow
    trashy
    kondo

    # TUI / multiplexers / monitoring
    btop
    tmux
    screen
    zellij
    fastfetch

    # Git & source control
    git
    git-lfs
    git-doc
    lazygit
    delta
    mercurial

    # Shells / data wrangling
    nushell
    jq

    # Archives
    unzip
    zip
    p7zip
    bzip2

    # Network
    wget
    curl
    inetutils
    dig
    socat
    sshfs
    caddy

    # Build / toolchain
    gcc
    gnumake
    cmake
    just
    gdb
    pkg-config
    openssl

    # Media / docs
    ffmpeg
    (imagemagick.override { fftwSupport = true; })
    sox
    pandoc
    poppler-utils

    # Misc utils
    entr
    inotify-tools
    dos2unix
    desktop-file-utils
    tree-sitter
    tldr
    cloc
    exercism
    gh
    timer
    libnotify
    testdisk
    nix-search-cli
    e2fsprogs
    busybox
    man-pages
    man-pages-posix

    # Allow neovim -> system clipboard
    wl-clipboard
  ];
}

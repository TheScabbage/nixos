{ config, pkgs, lib, ... }: {
  imports = [
    ./hardware-configuration.nix
    ./sys/game.nix
    ./sys/music.nix
    ./sys/programming.nix
    ./sys/term.nix
    ./sys/bluetooth.nix
    ./sys/de/dm.nix
    ./sys/de/kde.nix
    #./sys/de/hyprland.nix
    ./sys/shell/fish.nix
    ./sys/keylogging.nix
    ./sys/postgres.nix
  ];

  # Settings for stateful data, like file locations and database versions
  system.stateVersion = "23.05";

  # Enable flakes
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.settings.max-jobs = 4;
  nix.settings.cores = 8;


  nix.settings.trusted-users = [ "root" "scabbage" ];
  nix.settings.substituters = [
    "https://cache.nixos.org/"
    "https://ghostty.cachix.org"
  ];

  networking.hosts = {
    "143.198.73.121" = [ "cluster0" ];
    "164.92.120.105" = [ "matchmaker0" ];
    "2604:a880:4:1d0::7a4:0" = [ "matchmaker0" ];
  };

  networking.hostName = "bytebox";
  networking.nameservers = [ 
    #"1.1.1.1"
    "8.8.8.8"
    "9.9.9.9"
  ];

  services.resolved.enable = true;

  boot.loader.systemd-boot.enable = true;
  systemd.user.settings.Manager = {
    DefaultTimeoutStopSec = "30s";
    DefaultTimeoutKillSec = "10s";
  };

  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.grub.configurationName = "Nix";
  boot.loader.grub.extraGrubInstallArgs = [ "--bootloader-id=Nix" ];
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.networkmanager.enable = true;
  networking.firewall.enable = false;

  time.timeZone = "Australia/Perth";

  i18n.defaultLocale = "en_AU.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_AU.UTF-8";
    LC_IDENTIFICATION = "en_AU.UTF-8";
    LC_MEASUREMENT = "en_AU.UTF-8";
    LC_MONETARY = "en_AU.UTF-8";
    LC_NAME = "en_AU.UTF-8";
    LC_NUMERIC = "en_AU.UTF-8";
    LC_PAPER = "en_AU.UTF-8";
    LC_TELEPHONE = "en_AU.UTF-8";
    LC_TIME = "en_AU.UTF-8";
  };

  programs.dconf.enable = true;

  # Keyboard
  # Switch to US layout and emulate Dvorak in hardware instead
  services.xserver.xkb = {
    layout = "us";
    #variant = "dvorak";
  };

  #console.keyMap = "dvorak";
  console.keyMap = "us";

  # Enable sound with pipewire.
  security.rtkit.enable = true;

  #services.forgejo = {
  #  enable = true;
  #  database.type = "sqlite3";
  #  # Enable support for Git Large File Storage
  #  lfs.enable = true;
  #  settings = {
  #    #server = {
  #    #  DOMAIN = "git.example.com";
  #    #  # You need to specify this to remove the port from URLs in the web UI.
  #    #  ROOT_URL = "https://${srv.DOMAIN}/"; 
  #    #  HTTP_PORT = 3000;
  #    #};
  #    # You can temporarily allow registration to create an admin user.
  #    service.DISABLE_REGISTRATION = false;
  #    # Add support for actions, based on act: https://github.com/nektos/act
  #    actions = {
  #      ENABLED = true;
  #      DEFAULT_ACTIONS_URL = "github";
  #    };
  #    # Sending emails is completely optional
  #    # You can send a test email from the web UI at:
  #    # Profile Picture > Site Administration > Configuration >  Mailer Configuration 
  #    #mailer = {
  #    #  ENABLED = true;
  #    #  SMTP_ADDR = "mail.example.com";
  #    #  FROM = "noreply@${srv.DOMAIN}";
  #    #  USER = "noreply@${srv.DOMAIN}";
  #    #};
  #  };
  #  #secrets = {
  #  #  mailer.PASSWD = config.age.secrets.forgejo-mailer-password.path;
  #  #};
  #};

  #services.gitea-actions-runner = {
  #  package = pkgs.forgejo-runner;
  #  #stateDir = "/home/scabbage/gitea";
  #  instances.default = {
  #    enable = true;
  #    name = "local-runner";
  #    url = "http://localhost:3000";
  #    tokenFile = "/etc/forgejo/token";
  #    labels = [
  #      "ubuntu-latest:docker://node:20-bookworm"
  #    ];
  #  };
  #};

  services.pipewire = {
    enable = true;
    #wireplumber.enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };

  environment.variables = {
    YDOTOOL_SOCKET    = "/tmp/ydotools";
    GSETTINGS_BACKEND = "keyfile";
    DOTNET_CLI_TELEMETRY_OPTOUT = "true";
    DOTNET_SYSTEM_GLOBALIZATION_INVARIANT = "true";
    #PAGER = "sh -c 'col -bx | bat -l man -p'";
    #MANPAGER = "sh -c 'col -bx | bat -l man -p'";
    DOTNET_ROOT = "${pkgs.dotnet-sdk_10}/share/dotnet";
  };

  systemd.services.gsr-kms-server = {
    enable = true;
    serviceConfig = {
      AmbientCapabilities = "CAP_SYS_ADMIN";
      ExecStart = "/run/current-system/sw/bin/gsr-kms-server";
    };
  };

  #virtualisation.libvirtd.enable = true;

  # User account
  users.users.scabbage = {
    shell = pkgs.fish;
    isNormalUser = true;
    description = "scabbage";
    extraGroups = [ "audio" "networkmanager" "wheel" "libvirtd" "dialout" "docker" "plugdev" "input" "uinput" "wireshark" "kvm" "adbusers" ];
    packages = with pkgs; [
      gimp
      krita
      glava
      obs-studio
      vlc
      prismlauncher
      prusa-slicer
      inkscape
      rnote
      qdirstat
      verilator
    ];
  };

  # Allow unfree
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.permittedInsecurePackages = [
    "dotnet-runtime-6.0.36"
    "dotnet-runtime-7.0.20"
    "dotnet-sdk-6.0.428"
    "dotnet-sdk-7.0.410"
    "electron-39.8.10" # needed for bitwarden desktop
    "sidequest-0.10.42"
  ];

  # Graphics
  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;
  hardware.amdgpu.opencl.enable = true;
  #hardware.amdgpu.amdvlk.enable = true;

  # OpenSSH
  services.openssh.enable = true;
  services.openssh.settings.PasswordAuthentication = false;

  services.tailscale.enable = true;
  services.tailscale.extraSetFlags = [ "--operator=scabbage" ];
  systemd.services.taildrop-receive = {
    description = "Auto-accept Taildrop files";
    after = [ "tailscaled.service" ];
    wants = [ "tailscaled.service" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      User = "scabbage";
      ExecStart = "${pkgs.tailscale}/bin/tailscale file get --loop --wait --conflict=rename /home/scabbage/downloads";
      Restart = "on-failure";
      RestartSec = 5;
    };
  };

  # Flatpak
  services.flatpak.enable = true;

  services.udev.extraRules = ''
# Rules for Oryx web flashing and live training
KERNEL=="hidraw*", ATTRS{idVendor}=="16c0", MODE="0664", GROUP="plugdev"
KERNEL=="hidraw*", ATTRS{idVendor}=="3297", MODE="0664", GROUP="plugdev"

# Legacy rules for live training over webusb (Not needed for firmware v21+)
  # Rule for all ZSA keyboards
  SUBSYSTEM=="usb", ATTR{idVendor}=="3297", GROUP="plugdev"
  # Rule for the Moonlander
  SUBSYSTEM=="usb", ATTR{idVendor}=="3297", ATTR{idProduct}=="1969", GROUP="plugdev"
  # Rule for the Ergodox EZ
  SUBSYSTEM=="usb", ATTR{idVendor}=="feed", ATTR{idProduct}=="1307", GROUP="plugdev"
  # Rule for the Planck EZ
  SUBSYSTEM=="usb", ATTR{idVendor}=="feed", ATTR{idProduct}=="6060", GROUP="plugdev"

# Wally Flashing rules for the Ergodox EZ
ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789B]?", ENV{ID_MM_DEVICE_IGNORE}="1"
ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789A]?", ENV{MTP_NO_PROBE}="1"
SUBSYSTEMS=="usb", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789ABCD]?", MODE:="0666"
KERNEL=="ttyACM*", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789B]?", MODE:="0666"

# Keymapp / Wally Flashing rules for the Moonlander and Planck EZ
SUBSYSTEMS=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="df11", MODE:="0666", SYMLINK+="stm32_dfu"
# Keymapp Flashing rules for the Voyager
SUBSYSTEMS=="usb", ATTRS{idVendor}=="3297", MODE:="0666", SYMLINK+="ignition_dfu"
  '';

  systemd.user.services.neovim-prewarm = {
    description = "Prewarm Neovim";
    after = [ "graphical-session.target" ];
    wantedBy = [ "graphical-session.target" ];

    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.neovim}/bin/nvim +q";
      RemainAfterExit = false;
    };
  };

  services.syncthing = {
    enable = true;
    user = "scabbage";
    dataDir = "/home/scabbage/documents/scabbagenotes";
    configDir = "/home/scabbage/.config/syncthing";
    
  };

  # Sets up all the libraries to load
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    libGL
    vulkan-loader
    libxkbcommon
    wayland
    libx11
    libxcursor
    libxrandr
    libxi
    libxext
    alsa-lib
    libpulseaudio
    udev
    gtk3

    #stdenv.cc.cc 
    #zlib
    #openssl
    #openssl.dev
    #udev
    #libevdev
    #icu
    #glew
    #glfw2
    #libllvm
  ];

  programs.gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
  };

  services.pcscd.enable = true;

  virtualisation.docker.enable = true;

  #virtualisation.virtualbox.host.enable = true;
  users.extraGroups.vboxusers.members = [ "scabbage" ];

  #services.locate.enable = true;

  # Enable manpages
  documentation.dev.enable = true;
  documentation.man = {
    # In order to enable to mandoc man-db has to be disabled.
    man-db.enable = false;
    mandoc.enable = true;
  };
  documentation.man.cache.enable = true;

  programs.wireshark.enable = true;

  programs.gpu-screen-recorder.enable = true;

  # Make neovim the default text editor
  environment.variables.EDITOR = "nvim";

  services.printing = {
    enable = true;
    drivers = [pkgs.brlaser];
  };

  ## System Packages
  environment.systemPackages = with pkgs; [
    ##  CLI Tools
    vim
    neovim
    neovim-remote
    micro
    glogg
    ripgrep
    tre
    btop
    wget
    curl
    tmux
    screen
    zellij
    bat
    eza
    fzf
    stow
    yazi
    lazygit
    delta
    trashy
    kondo
    appimage-run
    man-pages
    man-pages-posix
    inetutils
    screenkey
    jq
    caddy
    nushell
    (imagemagick.override { fftwSupport = true; })
    sshfs
    testdisk
    nix-search-cli
    sox
    csound
    socat
    bubblewrap
    passt
    espeak

    whisper-cpp
    piper-tts

    gpu-screen-recorder
    #mpv
    fd
    fselect
    zoxide
    tldr
    unzip
    p7zip
    gnupg
    docker-compose
    ffmpeg
    dos2unix
    entr
    gcc
    wxwidgets_3_2
    tbb
    openssl
    pkg-config
    evtest
    gh
    dig
    conda
    cloc
    exercism
    ollama
    tree-sitter
    evemu
    ydotool
    kdotool
    busybox
    wlr-randr
    wmctrl
    desktop-file-utils
    pandoc
    inotify-tools
    bzip2
    e2fsprogs
    zip
    appimage-run
    monero-cli
    monero-gui
    p2pool
    timer
    wireshark
    proton-vpn
    syncthing
    syncthingtray
    libnotify
    siril
    spirv-tools
    zathura
    poppler-utils

    # Crypto
    libargon2
    ecdsautils

    dotnet-runtime
    dotnet-sdk
    #dotnet-runtime_6
    #dotnet-sdk_6

    # Source control
    git
    git-lfs
    git-doc
    mercurial
    pijul

    gnumake
    cmake
    just
    libllvm
    ilspycmd
    gdb
    #xorg.libX11
    #xorg.libX11.dev
    #xorg.libXcursor
    #xorg.libXinerama
    #xorg.libXrandr
    #xorg.libXi
    logkeys
    calcurse
    scanmem
    kooha
    zenity
    cdrdao
    cdparanoia
    kdePackages.audiocd-kio

    # Phat GUI Apps
    ghostty
    neovide
    #librewolf
    firefox
    ladybird
    ungoogled-chromium
    brave
    vscode
    unityhub
    godot
    qbittorrent
    bitwarden-desktop
    thunderbird
    davinci-resolve
    shotcut
    kdePackages.kdenlive
    obsidian
    libreoffice
    kdePackages.kcalc
    kdePackages.spectacle
    kdePackages.kconfig
    kdePackages.qttools
    kdePackages.kpmcore
    shutter
    #rustdesk
    #rustdesk-server
    #xemu
    #rpcs3
    #qemu_full
    #virt-manager
    ksnip
    qpwgraph
    gparted
    qimgv
    wine64
    freetype
    #winePackages.stagingFull
    cups
    parsec-bin
    usbimager
    lorien
    qmk
    mediawriter
    input-leap
    zulip
    meshlab
    #f3d
    gpu-screen-recorder-gtk
    deskflow
    frame-media-converter
    f3d
    moonlight-qt

    # Talk with monkeys
    signal-desktop # kinda unreliable cuz it often locks the user out when not updated
    signal-cli
    discord
    #( discord.override { withVencord = true; })
    ( vesktop.override { withSystemVencord = false; })

    # Allow neovim -> system clipboard
    #xclip
    wl-clipboard

    ## Programming
    # Java
    jdk
    jdt-language-server
    kotlin-language-server

    # PHP
    php83
    php83Packages.composer

    # Others
    odin
    ocaml
    vala
    nodejs_22
    ghc

    # DE Shit
    electron

    freetype
    sqlite
    libxml2
    xml2

    # printing
    brlaser
    kdePackages.print-manager

    # Vanity
    fastfetch
  ];

nixpkgs.config.android_sdk.accept_license = true;

fonts.packages = with pkgs; [
  jetbrains-mono
  helvetica-neue-lt-std
  xkcd-font
  # Nerd fonts on 24.11
  #nerdfonts

  # Nerd fonts on Unstable
  noto-fonts
  nerd-fonts.noto
  nerd-fonts.hack
  nerd-fonts.fira-mono
  nerd-fonts.fira-code
];

}

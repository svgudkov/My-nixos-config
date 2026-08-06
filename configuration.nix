# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, noctalia, zen-browser, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      noctalia.nixosModules.default
    ];

  # Bootloader.
  boot.loader.grub = {
  enable = true;
  device = "nodev";
  useOSProber = true;
  efiSupport = true;
  };

  boot.loader.efi.canTouchEfiVariables = true;

  #SDDM
  # services.displayManager.sddm = {
  #enable = true;
  #wayland.enable = true;
  #};

  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd niri-session";
        user = "greeter";
      };
    };
  };


  programs.steam = {
  enable = true;
  };


  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  services.udisks2.enable = true;
  boot.supportedFilesystems = [ "ntfs" "exfat" ];

  # Set your time zone.
  time.timeZone = "Europe/Moscow";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ru_RU.UTF-8";
    LC_IDENTIFICATION = "ru_RU.UTF-8";
    LC_MEASUREMENT = "ru_RU.UTF-8";
    LC_MONETARY = "ru_RU.UTF-8";
    LC_NAME = "ru_RU.UTF-8";
    LC_NUMERIC = "ru_RU.UTF-8";
    LC_PAPER = "ru_RU.UTF-8";
    LC_TELEPHONE = "ru_RU.UTF-8";
    LC_TIME = "ru_RU.UTF-8";
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us,ru";
    variant = "";
    options = "grp:alt_shift_toggle";
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."tokiyomi" = {
    isNormalUser = true;
    description = "tokiyomi";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  nix.settings.trusted-users = [ "root" "tokiyomi" ];

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
    firefox
    kitty
    fish
    git
    neovim
    xwayland-satellite
    noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
    alacritty
    telegram-desktop
    obsidian
    kdePackages.dolphin
    yazi
    starship
    eza
    hicolor-icon-theme 
    adwaita-icon-theme 
    papirus-icon-theme
    capitaine-cursors
    zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    fastfetch
    kdePackages.ark
    clang
    gcc
    go
    steam
    lutris
    jdk
    noto-fonts
    noto-fonts-cjk-sans   # китайский/японский/корейский, если нужно
    noto-fonts-color-emoji
    jetbrains-mono
    fira-code
    nerd-fonts.jetbrains-mono   # с иконками для nvim/tmux/starship
    nerd-fonts.fira-code
    inter
    liberation_ttf
    pgadmin4-desktopmode
    postman
    postgresql
    docker
    lazygit
    lazydocker
    ntfs3g
    lavat
    cava
    qbittorrent
    p7zip
    pkg-config
    btop
    alsa-lib
    openssl
    freetype
    vscode
    devenv
    thunar
    zathura
    zed
    helix
    fetch
    busybox
    libertinus
    vlc
    libdisplay-info
    cmake
    tuigreet
    python3
    discord
    jetbrains.idea
    unzip
    nodejs
    rustc
    cargo
    rust-analyzer
    rustfmt
    clippy
  ];

  fonts.packages = with pkgs; [
  jetbrains-mono
];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?

 
  nix.settings.experimental-features = [ "nix-command" "flakes"];

  #niriandnoctalia
  programs.niri.enable = true;
  
  security.polkit.enable = true;
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.swaylock = {};



  
  hardware.bluetooth.enable = true;
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;
  
  nix.settings = {
   extra-substituters = [ "https://noctalia.cachix.org" ];
   extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
  };  


  #programs.throne ={
   #enable = true;
   #tunMode.enable = true;
  #};

  #  programs.throne =
   # let
     # pkgs-from-pr = import (fetchTarball { # before copying, ensure the below revision hash is the latest in the PR
      # url = "https://github.com/NixOS/nixpkgs/archive/0cbdc25b4df6051689052125cb550485f09dfb59.tar.gz";
       # sha256 = "sha256:1791gf9cnsfkcfv2dg15yb4y5yb8nj8lzavm3j7a0c7x7h22cq35";
      #}) { inherit (pkgs.stdenv.hostPlatform) system; };
    #in
    #{
     # enable = true;
      #package = pkgs-from-pr.throne;
      #tunMode.enable = true; # if you need it
    #};

  #HAPP
  services.happ.enable = true;



  programs.nix-ld.enable = true;



  hardware.steam-hardware.enable = true;
  hardware.xpadneo.enable = true;

  virtualisation.docker = {
  enable = true;
  };

  services.postgresql = {
   enable = true;
  };


  services.qbittorrent = {
  enable = true;
  openFirewall = true;
};

fonts.fontconfig.enable = true;

#nixpkgs.overlays = [
 # (final: prev: {
  #  niri = prev.niri.override {
   #   libdisplay-info = prev.libdisplay-info_0_2;
    #};
  #})
#];

programs.obs-studio = {
    enable = true;

    plugins = with pkgs.obs-studio-plugins; [
      wlrobs
      obs-backgroundremoval
      obs-pipewire-audio-capture
      obs-vaapi #optional AMD hardware acceleration
      obs-gstreamer
      obs-vkcapture
    ];
  };



}

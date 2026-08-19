# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, noctalia, zen-browser, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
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
  #services.displayManager.sddm = {
   #enable = true;
  # wayland.enable = true;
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

services.xserver.videoDrivers = [ "amdgpu" ];

hardware.graphics = {
  enable = true;
  enable32Bit = true;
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
     throne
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
     noto-fonts-cjk-sans
     noto-fonts-color-emoji
     jetbrains-mono
     fira-code
     nerd-fonts.jetbrains-mono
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
     discord
     jetbrains.idea
     thunar
     zathura
     devenv
     libertinus
     vlc
     libdisplay-info
     cmake
     tuigreet
     tmux
     python3
     unzip
     nodejs
     rustc
     cargo
     rust-analyzer
     rustfmt
     clippy
     powertop
     rocmPackages.clr.icd
     fd
  ];


  fonts.packages = with pkgs; [
    jetbrains-mono
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
    go-font
    nerd-fonts.go-mono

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

  #NiriAndNoctalia
  programs.niri.enable = true;

  security.polkit.enable = true;
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.swaylock = {};

  hardware.bluetooth.enable = true;
  services.upower.enable = true;


  nix.settings = {
   extra-substituters = [ "https://noctalia.cachix.org" ];
   extra-trusted-public-keys = [ "noctalia.cachix.org=1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
  };

  programs.throne = {
   enable = true;
   tunMode.enable = true;
  };

  #HAPP
  services.happ.enable = true;

  programs.nix-ld.enable = true;
  hardware.steam-hardware.enable = true;
  hardware.xpadneo.enable = true;

  virtualisation.docker = {
  enable = true;
  enableOnBoot = false;   # не стартовать демон автоматически при загрузке
};

  services.postgresql = {
   enable = true;
  };
  systemd.services.postgresql.wantedBy = pkgs.lib.mkForce [ ];

  services.qbittorrent = {
   enable = true;
   openFirewall = true;
  };

#BATTERY

services.tlp = {
  enable = true;
  pd.enable = true;   # заменяет power-profiles-daemon, тот же D-Bus API
  settings = {
    RUNTIME_PM_ON_BAT = "auto";

    START_CHARGE_THRESH_BAT0 = 20;
    STOP_CHARGE_THRESH_BAT0 = 90;
  };
};

services.power-profiles-daemon.enable = false;

boot.kernelParams = [
  "amd_pstate=active"
  "amdgpu.dpm=1"
];

# Если есть NixOS-модуль для этого — можно и через environment.sessionVariables
environment.sessionVariables = {
  AMD_VULKAN_ICD = "RADV";
};



systemd.services.powertop-auto-tune = {
  description = "PowerTOP auto tune";
  after = [ "multi-user.target" ];
  wantedBy = [ "multi-user.target" ];
  serviceConfig.Type = "oneshot";
  serviceConfig.ExecStart = "${pkgs.powertop}/bin/powertop --auto-tune";
};

environment.etc."niri-power-refresh.sh" = {
  mode = "0755";
  text = ''
    #!${pkgs.bash}/bin/bash
    set -euo pipefail

    OUTPUT="eDP-1"           
    MODE_AC="2880x1800@120.001"  
    MODE_BAT="2880x1800@60.001"

    AC_ONLINE=$(cat /sys/class/power_supply/ADP1/online 2>/dev/null || echo 1)

    if [ "$AC_ONLINE" = "1" ]; then
      ${pkgs.niri}/bin/niri msg output "$OUTPUT" mode "$MODE_AC"
    else
      ${pkgs.niri}/bin/niri msg output "$OUTPUT" mode "$MODE_BAT"
    fi
  '';
};

systemd.user.services.niri-power-refresh = {
  description = "Switch niri refresh rate based on AC status";
  serviceConfig = {
    Type = "oneshot";
    ExecStart = "/etc/niri-power-refresh.sh";
  };
};

systemd.user.timers.niri-power-refresh = {
  wantedBy = [ "timers.target" ];
  timerConfig = {
    OnBootSec = "10s";
    OnUnitActiveSec = "15s";
  };
};

nixpkgs.overlays = [
  (final: prev: {
    python313 = prev.python313.override {
      packageOverrides = pyFinal: pyPrev: {
        nanoemoji = pyPrev.nanoemoji.overrideAttrs (old: {
          src = prev.fetchFromGitHub {
            owner = "googlefonts";
            repo = "nanoemoji";
            rev = "refs/tags/v0.16.0";
            hash = "sha256-FysyKC01XBnRiur5RR9fcsTxQqE8x0JJHSoe3q6JtKc=";
          };
        });
        gftools = pyPrev.gftools.overrideAttrs (old: {
          src = prev.fetchFromGitHub {
            owner = "googlefonts";
            repo = "gftools";
            rev = "refs/tags/v0.9.998";
            hash = "sha256-wR2X1IEeEbQpedAgA44Es7CE/yCOs3TJemMYuL15fWw="; # НЕ тот же, что у nanoemoji!
          };
        });
      };
    };

    python313Packages = final.python313.pkgs;

    jetbrains-mono = prev.jetbrains-mono.override {
      python313Packages = final.python313Packages;
    };
  })
];


}

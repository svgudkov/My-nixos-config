{
  description = "NixOS Niri";

  inputs = {
   nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
   claude-desktop.url = "github:aaddrick/claude-desktop-debian";
   noctalia = {
    url = "github:noctalia-dev/noctalia/legacy-v4";
    inputs.nixpkgs.follows = "nixpkgs";
   };
  zen-browser = {
    url = "github:youwen5/zen-browser-flake";
    inputs.nixpkgs.follows = "nixpkgs";
   };
   happ-nixos = {
    url = "git+https://codeberg.org/VOXEL0798/happ.flake.git";
    inputs.nixpkgs.follows = "nixpkgs";
   };
   helium-flake = {
     url = "github:oxcl/nix-flake-helium-browser";
     inputs.nixpkgs.follows = "nixpkgs";
   };
  };

  outputs = { self, nixpkgs, noctalia, zen-browser, happ-nixos, claude-desktop, helium-flake, ... }: {
   nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    specialArgs = { inherit noctalia zen-browser; };
    modules = [ 
    happ-nixos.nixosModules.default
    ./configuration.nix 
    ({ pkgs, ... }: {
          nixpkgs.overlays = [ claude-desktop.overlays.default helium-flake.overlays.default ];
          environment.systemPackages = [ pkgs.claude-desktop pkgs.helium ];
        })
    ];
    };
   };
}

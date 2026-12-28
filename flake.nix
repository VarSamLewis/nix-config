# Flake entry point for the modular NixOS configuration.
#
# This file declares every external dependency (input) and wires them together
# into a buildable NixOS system. The actual system options are split across the
# `system/` and `home/` modules so the configuration stays easy to navigate as
# it grows.
#
# The `homeModules.default` output exposes the user-agnostic home-manager
# modules under `home/` for reuse on non-NixOS hosts (Ubuntu, WSL). Import it
# from another flake and pass `username` via `extraSpecialArgs`; the portable
# subset never bakes in or discovers a user.
{
  description = "Modular NixOS configuration with home-manager";

  # ===========================================================================
  # INPUTS: external dependencies pinned by flake.lock
  # ===========================================================================
  inputs = {
    # The main Nix package collection. Tracking unstable gives the newest
    # packages; the exact revision is locked.
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    # home-manager manages user-level state such as dotfiles, shells and
    # user services. Following `nixpkgs` keeps system and user packages in sync.
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Community-maintained hardware quirks and power-saving profiles for common
    # laptops and motherboards.
    nixos-hardware = {
      url = "github:NixOS/nixos-hardware/master";
    };

    # Official Hyprland flake. We use its package instead of the one in nixpkgs
    # to get the latest upstream features and fixes.
    hyprland = {
      url = "github:hyprwm/Hyprland";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Zen browser flake. Zen is a Firefox-based browser with a focus on
    # minimalism and customization.
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Epic Games Lore VCS. Not in nixpkgs, so we use a community flake.
    lore = {
      url = "github:Based-A/lore-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Use OpenCode's upstream flake so its releases can advance independently
    # of the NixOS package set and system-wide upgrades.
    opencode.url = "github:anomalyco/opencode";
  };

  # ===========================================================================
  # OUTPUTS: buildable systems produced by this flake
  # ===========================================================================
  outputs = inputs@{ self, nixpkgs, home-manager, nixos-hardware, hyprland, zen-browser, lore, ... }:
    let
      # Target architecture. Change to "aarch64-linux" for ARM machines.
      system = "x86_64-linux";

      # The account that owns the home-manager configuration. Defined once here
      # and passed into every module via specialArgs.
      username = "saml";

      # Network hostname and the name used to select this system with
      # `nixos-rebuild switch --flake .#<hostname>`.
      hostname = "nixos";
    in {
      # Reusable home-manager module (user-agnostic). Import from another
      # flake and pass `username` (and, for the desktop stack, `isDesktop =
      # true`) via `extraSpecialArgs` to deploy on non-NixOS hosts. The
      # portable subset leaves `isDesktop` at its default (false).
      homeModules.default = ./home;

      # Standalone home-manager configuration for the local user. Lets you run
      # `home-manager switch --flake .#saml` to apply user config quickly,
      # without a full `nixos-rebuild` (and without sudo). The NixOS-module
      # version below also applies user config during `nixos-rebuild`, so this
      # is a fast, sudo-less way to iterate on user-only changes.
      homeConfigurations.${username} = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.${system};
        modules = [
          ./home
          # NixOS supplies this through its shared package set; standalone
          # Home Manager needs its own unfree-package setting.
          { nixpkgs.config.allowUnfree = true; }
        ];
        extraSpecialArgs = {
          inherit username inputs;
          isDesktop = true;
        };
      };

      nixosConfigurations.${hostname} = nixpkgs.lib.nixosSystem {
        inherit system;

        # specialArgs injects extra variables into every module. `username` is
        # used by system/users.nix and home/*.nix; `inputs` lets modules reach
        # external flakes (e.g. the upstream Hyprland package).
        specialArgs = { inherit username inputs; };

        modules = [
          # Host-specific module: imports hardware scan and wires the system modules.
          ./hosts/nixos

          # Generic hardware quality-of-life modules.
          nixos-hardware.nixosModules.common-pc
          nixos-hardware.nixosModules.common-pc-ssd

          # home-manager as a NixOS module. The user configuration lives under
          # `home/` and is rebuilt together with the system.
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "backup";
            home-manager.users.${username} = import ./home;
            # `isDesktop = true` selects the Hyprland/wofi/waybar/theme-switch
            # entries from `home/dotfiles-desktop.nix`. Portable clones leave
            # `isDesktop` at its default (false) and never import that module.
            home-manager.extraSpecialArgs = { inherit username inputs; isDesktop = true; };
          }
        ];
      };
    };
}

# Modular NixOS configuration

A NixOS flake that also exposes a user-agnostic home-manager module
(`homeModules.default`) for reuse on non-NixOS hosts (Ubuntu, WSL). All
system-level and desktop stack files are tracked; only secrets, runtime
state and backup/editor junk are gitignored.

## Layout

```
.
├── flake.nix              # Flake inputs/outputs; entry point
├── flake.lock             # Pinned dependency revisions
├── .gitignore             # Excludes only backup/editor junk + secrets dirs
├── hosts/                 # NixOS-only, tracked
│   └── nixos/
│       ├── default.nix
│       └── hardware-configuration.nix
├── system/                # NixOS-level modules, tracked
│   ├── default.nix
│   ├── nix.nix  boot.nix  networking.nix  locale.nix  users.nix
│   ├── packages.nix  desktop.nix  audio.nix  hardware.nix  services.nix
│   └── shell.nix  binaries.nix
├── home/                  # home-manager modules, tracked
│   ├── default.nix        # Aggregator; `username` is a required parameter
│   ├── shell.nix          # Zsh, starship, zoxide
│   ├── git.nix            # Git settings
│   ├── ssh.nix            # SSH config
│   ├── dotfiles.nix       # Dotfiles; imports dotfiles-desktop.nix
│   │                      # only when `isDesktop = true`
│   └── dotfiles-desktop.nix   # Desktop stack: hypr/wofi/waybar/wallpapers
│                              # + theme-switch + reapplyTheme
├── dotfiles/              # Raw app configs (all tracked)
│   ├── alacritty/  nvim/  opencode/  tmux/
│   ├── themes/  scripts/
│   └── hypr/  waybar/  wofi/  wallpapers/
└── scripts/
    └── sync-dotfiles.sh   # Helper: copy live ~/.config -> dotfiles/
```

### What's tracked

Everything in the repo is committed. The `.gitignore` only excludes backup
files (`*.bak`, `*.backup*`), editor junk, and secrets/runtime dirs. Porting
to a non-NixOS host still applies `homeModules.default` only — the desktop
Wayland stack is opt-in via `isDesktop = true` in `extraSpecialArgs`.

## Rebuild (NixOS desktop)

```bash
cd /etc/nixos
sudo nixos-rebuild switch --flake .#nixos
```

## Reuse on a non-NixOS host (Ubuntu / WSL)

The flake exposes `homeModules.default` — a user-agnostic home-manager module.
Add this repo as a flake input and inject the local username via
`extraSpecialArgs`:

```nix
# target machine's flake.nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  inputs.home-manager = {
    url = "github:nix-community/home-manager";
    inputs.nixpkgs.follows = "nixpkgs";
  };
  inputs.portable.url = "github:<you>/nixos-config";

  outputs = { self, nixpkgs, home-manager, portable, ... }:
    let
      system = "x86_64-linux";
      username = "sam";   # the local user on this machine
    in {
      homeConfigurations.${username} = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.${system};
        modules = [ portable.homeModules.default ];
        extraSpecialArgs = { inherit username; };  # user injected here
      };
    };
}
```

Then:

```bash
nix run github:nix-community/home-manager -- switch --flake .#sam
```

The portable module leaves `isDesktop` at its default (`false`), so
`dotfiles-desktop.nix` is never imported and no Hyprland/wofi/waybar paths are
referenced. To get the desktop stack on a Wayland host, pass
`isDesktop = true` through `extraSpecialArgs`.

## Update dotfiles after editing live `~/.config`

During the transition, some apps are still configured via raw files. Run the
helper script to copy changes from your live `~/.config` back into the repo:

```bash
cd /etc/nixos
./scripts/sync-dotfiles.sh            # default set
./scripts/sync-dotfiles.sh hypr nvim  # specific folders
sudo nixos-rebuild switch --flake .#nixos
```

## Secrets removed from dotfiles

These folders are excluded from the repo because they contain runtime state or
secrets:

- `dotfiles/pulse/` — PulseAudio cookie.
- `dotfiles/mozilla/` — Firefox profiles (cookies, history, passwords).
- `dotfiles/go/telemetry/` — Go telemetry state.

Use `sops-nix` or `agenix` for any secret that *must* live in the repo.

## Hyprland from upstream flake

`system/desktop.nix` uses the Hyprland package from the official `hyprland`
flake input rather than the one in nixpkgs.

## Update flake inputs

```bash
nix flake update
sudo nixos-rebuild switch --flake .#nixos
```

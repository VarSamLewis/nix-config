# Plan: Clone nix-config onto Arch with Hyprland via Nix

## Goal
Get this flake's user config (Hyprland, tmux, neovim, shell, all dotfiles)
running on an Arch machine with Hyprland installed through the Nix package
manager (using the standalone home-manager output).

## What already works on Arch (no change needed)
- `homeConfigurations.saml` with `isDesktop = true` deploys all dotfiles
  (hypr, wofi, waybar, tmux, themes, scripts) via home-manager symlinks.
- All user packages in `home/packages.nix` install via Nix (except Hyprland —
  see fix below).
- Theme-switching system + activation hooks work.
- `home.stateVersion = "26.05"` is fine: flake.lock pins a recent unstable
  home-manager, same on Arch.

## Fix: install Hyprland via user packages (already enabled at NixOS level)
`system/desktop.nix` enables `programs.hyprland` ONLY through `nixos-rebuild`;
the standalone output never installs it. Add it to `home/packages.nix`
(additive — harmless on NixOS since it's already installed system-wide):

```nix
# Window manager (Wayland)
inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.default
inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland-plugins
```

No need to move/remove Hyprland from `system/desktop.nix` — that only runs
during `nixos-rebuild` on NixOS and doesn't affect the Arch standalone path.

## Arch setup steps (manual, on the Arch box)
1. Install Nix:
   ```bash
   sudo pacman -S --needed curl git
   curl -L https://nixos.org/nix/install | sh
   source ~/.nix-profile/etc/profile.d/nix-daemon.sh
   ```
2. Enable flakes:
   ```bash
   mkdir -p ~/.config/nix
   echo "experimental-features = nix-command flakes" > ~/.config/nix/nix.conf
   ```
3. Clone:
   ```bash
   git clone git@github.com:VarSamLewis/nix-config.git ~/nix-config
   cd ~/nix-config
   ```
4. Add Hyprland to user packages (the edit above if not yet in repo).
5. Install NixOS-only system deps via pacman:
   ```bash
   sudo pacman -S pipewire wireplumber pipewire-pulse \
     wl-clipboard xdg-desktop-portal xdg-desktop-portal-hyprland \
     polkit noto-fonts noto-fonts-emoji noto-fonts-cjk-sans \
     brightnessctl grim slurp
   ```
6. Apply home config:
   ```bash
   home-manager switch --flake .#saml
   ```
7. Launcher for Hyprland on Arch (no greetd): use SDDM
   (`sudo pacman -S sddm`), or add `exec Hyprland` to TTY login.

## Notes / caveats
- `home/default.nix:55` hardcodes SSH key comment `@nixos` (cosmetic).
- Dolphin is in nix packages but needs KDE runtime libs; may be easier via
  pacman (`sudo pacman -S dolphin`).
- Linux users must be in `video` and `input` groups for Hyprland:
  `sudo usermod -aG video,input $USER`.

## Verification
- `home-manager switch --flake .#saml` exits 0.
- `~/.config/hypr/hyprland.lua` symlink exists and points into the store.
- `Hyprland` launches and `hyprctl version` reports the Nix-installed build.

# Desktop-only managed dotfiles and activation.
#
# Contains the Wayland/Hyprland stack (hypr, wofi, waybar, wallpapers), the
# dynamic theme-switch system (theme-switch.sh plus the palette files in
# `themes/*.json`), the screen-record toggle, and the `reapplyTheme` activation
# that re-applies the active theme after Home Manager writes its symlinks.
#
# This module is gitignored and stays local to the NixOS desktop. It is only
# imported when `isDesktop = true` (see `dotfiles.nix`), so a portable headless
# clone never references these files.
{ lib, pkgs, config, ... }:

{
  xdg.configFile = {
    "hypr/hyprland.lua".source = ../dotfiles/hypr/hyprland.lua;
    "hypr/hyprpaper.conf".source = ../dotfiles/hypr/hyprpaper.conf;

    "wofi/style.css" = {
      source = ../dotfiles/wofi/style.css;
      force = true;
    };
    "wofi/themes/tokyo-night.css".source = ../dotfiles/wofi/themes/tokyo-night.css;
    "wofi/themes/kanagawa-dragon.css".source = ../dotfiles/wofi/themes/kanagawa-dragon.css;
    "wofi/themes/gruvbox.css".source = ../dotfiles/wofi/themes/gruvbox.css;
    "wofi/themes/rose-pine-dawn.css".source = ../dotfiles/wofi/themes/rose-pine-dawn.css;

    "waybar/config".source = ../dotfiles/waybar/config;
    "waybar/style.css" = {
      source = ../dotfiles/waybar/style.css;
      force = true;
    };
    "waybar/themes/tokyo-night.css".source = ../dotfiles/waybar/themes/tokyo-night.css;
    "waybar/themes/kanagawa-dragon.css".source = ../dotfiles/waybar/themes/kanagawa-dragon.css;
    "waybar/themes/gruvbox.css".source = ../dotfiles/waybar/themes/gruvbox.css;
    "waybar/themes/rose-pine-dawn.css".source = ../dotfiles/waybar/themes/rose-pine-dawn.css;

    "themes/tokyo-night.json".source = ../dotfiles/themes/tokyo-night.json;
    "themes/kanagawa-dragon.json".source = ../dotfiles/themes/kanagawa-dragon.json;
    "themes/gruvbox.json".source = ../dotfiles/themes/gruvbox.json;
    "themes/rose-pine-dawn.json".source = ../dotfiles/themes/rose-pine-dawn.json;

    "wallpapers/.gitkeep".source = ../dotfiles/wallpapers/.gitkeep;

    "scripts/theme-switch.sh" = {
      source = ../dotfiles/scripts/theme-switch.sh;
      executable = true;
    };
    "scripts/record-toggle.sh" = {
      source = ../dotfiles/scripts/record-toggle.sh;
      executable = true;
    };
  };

  # Re-apply the active theme after Home Manager writes its symlinks.
  # This prevents the backup-file collision that happens when theme-switch
  # replaces Home Manager symlinks with regular copied theme files.
  home.activation.reapplyTheme = lib.hm.dag.entryAfter ["writeBoundary"] ''
    theme="tokyo-night"
    if [ -f "${config.home.homeDirectory}/.config/theme/current" ]; then
      theme=$(${pkgs.coreutils}/bin/cat "${config.home.homeDirectory}/.config/theme/current")
    fi
    $DRY_RUN_CMD ${pkgs.bash}/bin/bash "${config.home.homeDirectory}/.config/scripts/theme-switch.sh" "$theme"
  '';
}

# Managed dotfiles (portable subset).
#
# Links terminal-based config files from `dotfiles/` into `~/.config` via
# `xdg.configFile`. Desktop-only entries (Hyprland, wofi, waybar, wallpapers,
# the theme-switch system and screen-record toggle) live in
# `dotfiles-desktop.nix` and are only imported when `isDesktop = true`, so this
# portable module never references files that are absent on a headless clone.
{ lib, isDesktop ? false, ... }:

{
  imports = lib.optional isDesktop ./dotfiles-desktop.nix;

  # Deploy every skill under dotfiles/opencode/skills/<id>/SKILL.md to
  # ~/.config/opencode/skills (OpenCode's global skill scope). New skills are
  # picked up automatically by dropping a directory here — no edit needed.
  # Deploy every skill under dotfiles/opencode/skills/<id>/SKILL.md to
  # ~/.config/opencode/skills (OpenCode's global skill scope). New skills are
  # picked up automatically by dropping a directory here — no edit needed.
  xdg.configFile = {
    "alacritty/alacritty.toml".source = ../dotfiles/alacritty/alacritty.toml;
    "alacritty/themes/tokyo-night.toml".source = ../dotfiles/alacritty/themes/tokyo-night.toml;
    "alacritty/themes/kanagawa-dragon.toml".source = ../dotfiles/alacritty/themes/kanagawa-dragon.toml;
    "alacritty/themes/gruvbox.toml".source = ../dotfiles/alacritty/themes/gruvbox.toml;
    "alacritty/themes/rose-pine-dawn.toml".source = ../dotfiles/alacritty/themes/rose-pine-dawn.toml;

    # Neovim: deploy the whole directory recursively so runtime files
    # (lazy-lock.json, theme.txt) can live alongside managed symlinks.
    "nvim" = {
      source = ../dotfiles/nvim;
      recursive = true;
    };

    # opencode: only the user config is deployed. package.json / package-lock.json
    # / .gitignore are opencode's runtime package state (it manages them itself per
    # machine) and are gitignored, so deploying them as store symlinks would both
    # block opencode from updating them and reference files absent on a clone.
    "opencode/opencode.jsonc".source = ../dotfiles/opencode/opencode.jsonc;
    "tmux/tmux.conf".source = ../dotfiles/tmux/tmux.conf;
    "tmux/theme.conf" = {
      source = ../dotfiles/tmux/theme.conf;
      force = true;
    };
    "tmux/themes/tokyo-night.conf".source = ../dotfiles/tmux/themes/tokyo-night.conf;
    "tmux/themes/kanagawa-dragon.conf".source = ../dotfiles/tmux/themes/kanagawa-dragon.conf;
    "tmux/themes/gruvbox.conf".source = ../dotfiles/tmux/themes/gruvbox.conf;
    "tmux/themes/rose-pine-dawn.conf".source = ../dotfiles/tmux/themes/rose-pine-dawn.conf;
  } // lib.mapAttrs'
    (name: _: {
      name = "opencode/skills/${name}/SKILL.md";
      value.source = ../dotfiles/opencode/skills/${name}/SKILL.md;
    })
    (lib.filterAttrs (_: type: type == "directory")
      (builtins.readDir ../dotfiles/opencode/skills));
}

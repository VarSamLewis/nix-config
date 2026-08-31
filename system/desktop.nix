# Graphical desktop environment.
#
# This module sets up Hyprland as the Wayland compositor, a login greeter via
# greetd, and the supporting services that desktop applications expect
# (polkit, D-Bus, XDG portal).
{ inputs, pkgs, ... }:

{
  # Hyprland dynamic tiling compositor. We use the package from the upstream
  # Hyprland flake rather than the one bundled in nixpkgs to stay closer to
  # upstream releases.
  programs.hyprland = {
    enable = true;
    package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    xwayland.enable = true;  # Compatibility for X11-only applications.
  };

  # Minimal display manager. tuigreet provides a text-based login screen that
  # launches Hyprland automatically.
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd Hyprland";
        user = "greeter";
      };
    };
  };

  # polkit lets unprivileged users perform privileged actions after auth.
  # Required by Hyprland and many desktop apps.
  security.polkit.enable = true;

  # D-Bus is the inter-process message bus used by desktop applications.
  services.dbus.enable = true;

  # XDG desktop portal allows sandboxed apps and screen sharing to interact with
  # the host. programs.hyprland already registers the Hyprland portal, so we only
  # add the GTK fallback portal here. Explicitly naming the desktop in
  # config.hyprland replaces the previous wildcard config.common.default = "*",
  # which reduces dbus-broker warnings about duplicate portal implementations.
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.hyprland.default = [ "hyprland" "gtk" ];
  };

  # Wayland desktop session tools. These are installed system-wide because
  # they are tied to the compositor session and need to be available before
  # user login (e.g. for greetd) or interact with system-level services.
  environment.systemPackages = with pkgs; [
    grim          # Screenshot utility.
    slurp         # Screen region selector; often piped into grim.
    wf-recorder   # Wayland screen recorder.
    wofi          # Application launcher for Wayland.
    wtype         # Wayland virtual keyboard (used for PgUp/PgDown scroll emulation).
    waybar        # Status bar for Wayland compositors.
    hyprpaper     # Wallpaper daemon for Hyprland.
    mako          # Lightweight Wayland notification daemon.
    wl-clipboard  # Wayland copy/paste utilities (`wl-copy`, `wl-paste`).
    cliphist      # Clipboard history store / backend for the picker.
  ];

  # Install the chosen nerd font system-wide for terminals and status bars.
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];
}

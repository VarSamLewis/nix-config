# System-wide packages.
#
# Only packages that must be available system-wide are listed here. These are
# typically tools needed for system administration, hardware interaction, or
# services that run before user login. User applications and development tools
# belong in `home/packages.nix` instead.
{ pkgs, inputs, ... }:

{
  environment.systemPackages = with pkgs; [

    # ---------------------------- Core system tools ----------------------------
    git           # Version control (needed for system rebuilds).
    wget          # Download files over HTTP/FTP.
    curl          # Transfer data and test APIs.
    tmux          # Terminal multiplexer (useful for root shells).

    # ---------------------------- Bluetooth ----------------------------
    bluez         # Bluetooth stack tools (`bluetoothctl`).
    bluetui       # TUI for managing Bluetooth devices.

    # ---------------------------- Hardware control ----------------------------
    brightnessctl # Laptop screen brightness control (needs udev rules).
    pavucontrol   # PulseAudio volume control GUI (needs system audio access).

    # ---------------------------- Misc system utilities ----------------------------
    kdePackages.dolphin  # File manager (useful for root file operations).
  ];
}

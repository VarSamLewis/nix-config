# Bootloader configuration.
#
# systemd-boot is the UEFI boot manager recommended for most desktops and
# laptops. `canTouchEfiVariables` allows NixOS to register and update EFI boot
# entries.
{ ... }:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernel.sysctl."kernel.perf_event_paranoid" = 1;

  # Compressed RAM-backed swap prevents builds from exhausting physical memory.
  zramSwap = {
    enable = true;
    memoryPercent = 50;
  };
}

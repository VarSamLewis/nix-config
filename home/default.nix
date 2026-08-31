# User-level module aggregator.
#
# Importing this file pulls in every home-manager module under `home/`. Each
# module handles one concern (shell, dotfiles, etc.) for the main user account.
#
# `username` is a required parameter — it is injected by the caller (the NixOS
# home-manager module on this box, or `extraSpecialArgs` on a portable host).
# The portable subset never bakes in or discovers a user.
{ username, lib, pkgs, config, ... }:

{
  imports = [
    ./shell.nix
    ./git.nix
    ./dotfiles.nix
    ./ssh.nix
    ./packages.nix
  ];

  # home-manager core settings for this user.
  home.username = username;
  home.homeDirectory = "/home/${username}";
  home.stateVersion = "26.05";

  # Allow unfree packages (e.g. obsidian). Required for the standalone
  # `home-manager switch --flake .#saml` path, which does not import the
  # NixOS system modules (system/nix.nix sets this for nixos-rebuild).
  nixpkgs.config.allowUnfree = true;

  # Ensure lazy-lock.json is a regular writable file so Lazy.nvim can update
  # it at runtime. Home Manager deploys it as a symlink into the Nix store,
  # which Lazy cannot overwrite.
  home.activation.ensureWritableNvimLock = lib.hm.dag.entryAfter ["writeBoundary"] ''
    lockTarget="${config.home.homeDirectory}/.config/nvim/lazy-lock.json"
    lockSource="${../dotfiles/nvim/lazy-lock.json}"
    if [ -L "$lockTarget" ]; then
      $DRY_RUN_CMD rm "$lockTarget"
      $DRY_RUN_CMD cp "$lockSource" "$lockTarget"
    elif [ ! -f "$lockTarget" ]; then
      $DRY_RUN_CMD cp "$lockSource" "$lockTarget"
    fi
  '';

  # Generate an ed25519 SSH key with no passphrase if one does not exist, and
  # authorize the corresponding public key locally so the SSH daemon accepts
  # key-based logins for this account.
  home.activation.ensureEd25519Key = lib.hm.dag.entryAfter ["writeBoundary"] ''
    keyFile="${config.home.homeDirectory}/.ssh/id_ed25519"
    pubFile="$keyFile.pub"
    authFile="${config.home.homeDirectory}/.ssh/authorized_keys"
    sshDir="${config.home.homeDirectory}/.ssh"
    if [ ! -f "$keyFile" ]; then
      $DRY_RUN_CMD mkdir -p "$sshDir"
      $DRY_RUN_CMD chmod 700 "$sshDir"
      $DRY_RUN_CMD ${pkgs.openssh}/bin/ssh-keygen -t ed25519 -N "" -C "${username}@nixos" -f "$keyFile"
    fi
    if [ -f "$pubFile" ]; then
      $DRY_RUN_CMD mkdir -p "$sshDir"
      $DRY_RUN_CMD chmod 700 "$sshDir"
      pub=$(${pkgs.coreutils}/bin/cat "$pubFile")
      if [ ! -f "$authFile" ] || ! ${pkgs.gnugrep}/bin/grep -qF "$pub" "$authFile"; then
        $DRY_RUN_CMD ${pkgs.coreutils}/bin/printf '%s\n' "$pub" >> "$authFile"
      fi
      $DRY_RUN_CMD chmod 600 "$authFile"
    fi
  '';
}

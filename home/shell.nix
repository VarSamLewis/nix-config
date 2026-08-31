# Shell configuration.
#
# Sets up Zsh with completion, autosuggestions and syntax highlighting, plus
# the Starship prompt and zoxide directory jumper.
{ username, pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;           # Tab completion for commands and arguments.
    autosuggestion.enable = true;      # Greyed-out command suggestions as you type.
    syntaxHighlighting.enable = true;  # Colour valid/invalid commands in real time.

    shellAliases = {
      ls = "eza --icons --group-directories-first";
      ll = "eza -lah --icons --group-directories-first";
      tree = "eza --tree --icons";
      cat = "bat";
      find = "fd";
      grep = "rg";
      gs = "git status";
      ga = "git add";
      gc = "git commit";
      gp = "git push";
      gl = "git log --oneline --graph --decorate";
      t = "tmux";
      ta = "tmux attach";
      tn = "tmux new";
      tls = "tmux list-sessions";
      tk = "tmux kill-session";
      showkey = "cat ~/.ssh/id_ed25519.pub";
      zed = "zeditor";
    };

    # Commands run for every interactive Zsh shell, after home-manager has
    # set up its shell integration for starship and zoxide below.
    initContent = ''
    '';
  };

  # Declarative starship prompt and zoxide init. Home-manager wires these into
  # zsh correctly (via its own integration hooks), so no manual eval is needed.
  programs.starship.enable = true;
  programs.zoxide.enable = true;

  # Extra directories prepended to PATH for the user session.
  home.sessionPath = [ "$HOME/.opencode/bin" "$HOME/.local/bin" ];

  # Provide the `home-manager` CLI in the user profile. programs.home-manager.enable
  # does NOT expose the binary on PATH in this home-manager version (and its
  # internally-added copy conflicts with pkgs.home-manager), so we install the
  # nixpkgs CLI here instead. Activation for `nixos-rebuild` is handled by the
  # home-manager NixOS module in flake.nix, independent of this option.
  home.packages = [ pkgs.home-manager ];

  # Ensure standard XDG environment variables are set.
  xdg.enable = true;

  # NOTE: do NOT export LD_LIBRARY_PATH here. A global value shadows newer
  # libstdc++ versions required by nixpkgs-flake packages (e.g. hyprctl needs
  # GLIBCXX_3.4.35). Unpatched binaries are handled by nix-ld instead
  # (see system/binaries.nix).
  home.sessionVariables = { };
}

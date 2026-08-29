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

    # Commands run for every interactive Zsh shell.
    initContent = ''
      eval "$(starship init zsh)"
      eval "$(zoxide init zsh)"
    '';
  };

  # Extra directories prepended to PATH for the user session.
  home.sessionPath = [ "$HOME/.opencode/bin" "$HOME/.local/bin" ];

  # Enable the home-manager command-line tool in the user environment.
  programs.home-manager.enable = true;

  # Ensure standard XDG environment variables are set.
  xdg.enable = true;

  # NOTE: do NOT export LD_LIBRARY_PATH here. A global value shadows newer
  # libstdc++ versions required by nixpkgs-flake packages (e.g. hyprctl needs
  # GLIBCXX_3.4.35). Unpatched binaries are handled by nix-ld instead
  # (see system/binaries.nix).
  home.sessionVariables = { };
}

# System-wide packages.
#
# Everything listed here is installed into the system profile and becomes
# available in $PATH for all users. Packages are grouped by purpose so the list
# is easier to maintain as it grows.
{ pkgs, inputs, ... }:

{
  environment.systemPackages = with pkgs; [

    # ---------------------------- Terminals / clipboard ----------------------------
    kitty         # GPU-accelerated terminal emulator.
    alacritty     # Another fast GPU terminal emulator.
    wl-clipboard  # Wayland copy/paste utilities (`wl-copy`, `wl-paste`).
    cliphist      # Clipboard history store / backend for the picker.

    # ---------------------------- Web / editors ----------------------------
    firefox  # Web browser.
    # Zen browser flake provides 'default', 'beta', and 'twilight' variants.
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    firefox
    zed-editor      
    neovim      # Vim-based modal editor.
    vim         # Fallback editor.

    # ---------------------------- Wayland desktop utilities ----------------------------
    grim          # Screenshot utility.
    slurp         # Screen region selector; often piped into grim.
    wf-recorder   # Wayland screen recorder.
    wofi          # Application launcher for Wayland.
    wtype         # Wayland virtual keyboard (used for PgUp/PgDown scroll emulation).
    waybar        # Status bar for Wayland compositors.
    hyprpaper     # Wallpaper daemon for Hyprland.
    mako          # Lightweight Wayland notification daemon.
    brightnessctl # Laptop screen brightness control.
    pavucontrol   # PulseAudio volume control GUI (used by waybar click).

    # ---------------------------- Shell / CLI quality-of-life ----------------------------
    starship         # Fast, customisable shell prompt.
    zoxide           # Smarter `cd` command.
    eza              # Modern `ls` replacement.
    fd               # User-friendly `find` replacement.
    bat              # `cat` clone with syntax highlighting.
    ripgrep          # Fast code-searching tool (`rg`).
    jq               # Command-line JSON processor.
    xdg-utils        # Open files/URLs with the default app (`xdg-open`).

    # ---------------------------- Development tools ----------------------------
    git           # Version control.
    inputs.lore.packages.${pkgs.stdenv.hostPlatform.system}.default  # Epic Games Lore VCS.
    tmux          # Terminal multiplexer.
    wget          # Download files over HTTP/FTP.
    curl          # Transfer data and test APIs.
    python3       # Python interpreter.
    nodejs        # JS/TS runtime
    pypy3
    typescript
    uv            # Fast Python package/project manager.
    rustup        # Rust toolchain installer.
    rust-analyzer # Rust language server.
    go            # Go compiler.
    gopls         # Go language server.
    pyright       # Python language server.
    opencode      # AI coding agent
    gcc                          # g++, libstdc++
    clang-tools                  # clangd, clang-format, clang-tidy, clang++
    cmake
    ninja
    gnumake
    gdb
    vscode-extensions.vadimcn.vscode-lldb  # codelldb executable for nvim-dap
    sqlite
    duckdb
    visidata
    kdePackages.dolphin
    elmPackages.elm
    elmPackages.elm-format
    elmPackages.elm-test
    elmPackages.elm-review
    elmPackages.elm-language-server
    ocaml
    opam
    ocamlPackages.dune_3
    ocamlPackages.findlib
    ocamlPackages.ocamlformat
    ocamlPackages.ocaml-lsp
    julia
    perf

    # ---------------------------- Neovim language support ----------------------------
    # Language servers
    nixd                         # Nix language server.
    lua-language-server          # Lua language server.
    typescript-language-server   # TypeScript / JavaScript language server.
    bash-language-server         # Bash language server.
    vscode-langservers-extracted # JSON, HTML, CSS, ESLint language servers.
    yaml-language-server         # YAML language server.

    # Formatters
    ruff                         # Python formatter and linter.
    stylua                       # Lua formatter.
    nixfmt-rfc-style             # Nix formatter (provides `nixfmt`).
    prettierd                    # Fast JS/TS/JSON/YAML/Markdown formatter daemon.
    shfmt                        # Shell script formatter.

    # Linters
    shellcheck                   # Shell script linter.
    statix                       # Nix linter.

    # ---------------------------- Bluetooth ----------------------------
    bluez        # Bluetooth stack tools (`bluetoothctl`).
    bluetui
    # ---------------------------- Security / passwords ----------------------------
    seahorse     # GNOME keyring and SSH key GUI.
    keepassxc    # Password manager.

    # ---- Rand stuff ----- #
    openscad
    obsidian
    # ---------------------------- Misc ----------------------------
  ];
}

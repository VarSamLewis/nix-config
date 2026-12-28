# User-level packages.
#
# Packages installed into the user profile rather than the system profile.
# These are personal applications, development tools and CLI utilities that
# don't need to be available system-wide. They are only installed for the
# user who imports this module.
{ pkgs, inputs, ... }: {
  home.packages = with pkgs; [

    # ---------------------------- Window manager (Wayland) ----------------------------
    # Upstream Hyprland flake package. Also enabled at NixOS system level in
    # system/desktop.nix; listing it here lets standalone home-manager on
    # non-NixOS hosts (e.g. Arch) install it through Nix too. Additive on NixOS.
    inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland-unwrapped

    # ---------------------------- Terminals ----------------------------
    kitty # GPU-accelerated terminal emulator.
    alacritty # Another fast GPU terminal emulator.

    # ---------------------------- Web browsers ----------------------------
    firefox # Web browser.
    # Zen browser flake provides 'default', 'beta', and 'twilight' variants.
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default

    # ---------------------------- Editors / IDEs ----------------------------
    neovim # Vim-based modal editor.
    vim # Fallback editor.
    zed-editor # Modern collaborative editor.
    obsidian # Knowledge base and note-taking.

    # ---------------------------- Shell / CLI quality-of-life ----------------------------
    starship # Fast, customisable shell prompt.
    zoxide # Smarter `cd` command.
    eza # Modern `ls` replacement.
    fd # User-friendly `find` replacement.
    bat # `cat` clone with syntax highlighting.
    ripgrep # Fast code-searching tool (`rg`).
    jq # Command-line JSON processor.
    tmux # Terminal multiplexer.
    xdg-utils # Open files/URLs with the default app (`xdg-open`).

    # ---------------------------- Development tools ----------------------------
    # Lore's zstd-sys dependency needs pkg-config and system zstd at build time.
    (inputs.lore.packages.${pkgs.stdenv.hostPlatform.system}.default.overrideAttrs (old: {
      nativeBuildInputs = (old.nativeBuildInputs or []) ++ [ pkg-config ];
      buildInputs = (old.buildInputs or []) ++ [ zstd ];
    })) # Epic Games Lore VCS.
    wget # Download files over HTTP/FTP.
    curl # Transfer data and test APIs.
    python3 # Python interpreter.
    python3.pkgs.pip # Python package installer.
    nodejs # JS/TS runtime.
    pypy3 # Fast Python alternative.
    typescript # TypeScript compiler.
    uv # Fast Python package/project manager.
    rustup # Rust toolchain installer (includes rust-analyzer).
    go # Go compiler.
    gopls # Go language server.
    pyright # Python language server.
    inputs.opencode.packages.${pkgs.stdenv.hostPlatform.system}.default # AI coding agent.
    gcc # g++, libstdc++.
    clang-tools # clangd, clang-format, clang-tidy, clang++.
    cmake # Build system generator.
    ninja # Fast build system.
    gnumake # GNU Make.
    gdb # GNU debugger.
    vscode-extensions.vadimcn.vscode-lldb # codelldb executable for nvim-dap.
    sqlite # Lightweight database.
    duckdb # Analytical database.
    terraform # Infrastructure-as-code tool.
    visidata # Terminal spreadsheet/data explorer.
    kdePackages.dolphin # File manager.
    perf # Linux performance analysis.
    minikube
    google-cloud-sdk # Google Cloud CLI (`gcloud`).
    # azure-cli removed: depends on python3.14-fabric, which is marked broken
    # in this nixpkgs revision (eval error: "package 'python3.14-fabric' is
    # broken"). Re-add once the pin updates past it, or use `az` via
    # https://learn.microsoft.com/en-us/cli/azure/install-azure-cli-linux.
    gh
    btop

    # ---------------------------- Neovim language support ----------------------------
    # Language servers
    nixd # Nix language server.
    lua-language-server # Lua language server.
    typescript-language-server # TypeScript / JavaScript language server.
    bash-language-server # Bash language server.
    vscode-langservers-extracted # JSON, HTML, CSS, ESLint language servers.
    yaml-language-server # YAML language server.

    # Formatters
    ruff # Python formatter and linter.
    stylua # Lua formatter.
    nixfmt # Nix formatter.
    prettierd # Fast JS/TS/JSON/YAML/Markdown formatter daemon.
    shfmt # Shell script formatter.

    # Linters
    shellcheck # Shell script linter.
    statix # Nix linter.

    # ---------------------------- Security / passwords ----------------------------
    seahorse # GNOME keyring and SSH key GUI.
    keepassxc # Password manager.

    # ---------------------------- Misc ----------------------------
    openscad # 3D CAD modeller.
  ];
}

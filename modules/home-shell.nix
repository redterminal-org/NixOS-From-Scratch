{ config, lib, pkgs, ... }:

{
  home.sessionVariables = {
    GPTME_WORKSPACE = "${config.home.homeDirectory}/Dokumente/GPTme-Bibliothek";
    GPTME_CHAT_HISTORY = true;
    GPTME_BROWSER_EXECUTABLE_PATH = "$(which chromium)";
  };

  programs.bash = {
    enable = true;
    historyFile = "${config.home.homeDirectory}/.bash_history";
    historySize = 5000;
    initExtra = ''
      export GPG_TTY="$(tty)"
    ''
    + builtins.readFile ../config/bashrc;
  };

  programs.zsh = {
    enable = true;
    enableCompletion = false;
    initContent = lib.mkMerge [
      (lib.mkOrder 900 (builtins.readFile (
        if config.home.username == "root" then ../config/zshrc_root else ../config/zshrc
      )))
      (lib.mkOrder 1500 ''
        bindkey -M vicmd '^R' mcfly-history-widget
      '')
    ];
  };

  home.file.".LS_COLORS".source = ../config/LS_COLORS;

  home.activation.updateOhMyZsh = config.lib.dag.entryAfter [ "writeBoundary" ] ''
    zsh_dir="$HOME/.config/zsh"
    omz_url="https://github.com/ohmyzsh/ohmyzsh.git"
    if [ ! -e "$zsh_dir" ] && [ ! -L "$zsh_dir" ]; then
      run mkdir -p "$HOME/.config"
      run ${pkgs.coreutils}/bin/timeout 120s ${pkgs.coreutils}/bin/env GIT_TERMINAL_PROMPT=0 \
        ${pkgs.git}/bin/git clone "$omz_url" "$zsh_dir" \
        || echo "Warning: Oh My Zsh clone failed; will retry on next activation." >&2
    elif [ -d "$zsh_dir/.git" ] && \
      [ "$(${pkgs.git}/bin/git -C "$zsh_dir" remote get-url origin 2>/dev/null)" = "$omz_url" ]; then
      run ${pkgs.coreutils}/bin/timeout 120s ${pkgs.coreutils}/bin/env GIT_TERMINAL_PROMPT=0 \
        ${pkgs.git}/bin/git -C "$zsh_dir" pull --ff-only origin \
        || echo "Warning: Oh My Zsh update failed; keeping existing installation." >&2
    else
      echo "Warning: $zsh_dir is not an Oh My Zsh checkout from $omz_url; leaving it untouched." >&2
    fi
  '';

  programs.mcfly = {
    enable = true;
    enableBashIntegration = true;
    enableZshIntegration = true;
    keyScheme = "vim";
    interfaceView = "TOP";
  };

  programs.mpv = {
    enable = true;

    config = {
      save-position-on-quit = true;
    };
  };
}

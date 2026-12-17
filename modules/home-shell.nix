{ config, ... }:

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

  programs.mcfly = {
    enable = true;
    enableBashIntegration = true;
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

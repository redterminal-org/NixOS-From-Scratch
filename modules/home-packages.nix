{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    # Tools & Apps
    (pass.withExtensions (exts: [
      exts.pass-otp
    ]))
    oath-toolkit

    kitty
    yazi
    qutebrowser
    librewolf
    chromium
    pandoc
    freetube
    neomutt
    urlscan
    elinks
    mpv
    zathura
    wtype
    ansible
    gemget
    abook
    zbar
    tmux
    borgbackup
    python313Packages.gtts
    yt-dlp
    gh

    # Programming Languages
    python3
    pipx
    go

    # Notification System
    libnotify
    swaynotificationcenter

    # Gadgets
    todo-txt-cli
    rofimoji
  ];

  # Rogallo Install / Upgrade
  home.activation.updatePipxPackages = config.lib.dag.entryAfter [ "writeBoundary" ] ''
    ${pkgs.pipx}/bin/pipx upgrade rogallo || ${pkgs.pipx}/bin/pipx install rogallo
  '';
}

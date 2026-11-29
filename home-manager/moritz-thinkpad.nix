{ config, pkgs, ... }:
{
  imports = [
    ./common/catppuccin.nix
    ./common/firefox.nix
    ./common/font.nix
    ./common/ghostty.nix
    ./common/git.nix
    ./common/herdr.nix
    ./common/neovim.nix
    ./common/ssh.nix
    ./common/uv.nix
    ./common/zellij.nix
    ./common/zsh.nix
    ./nixos/hyprland
    ./nixos/ashell.nix
    ./nixos/batsignal.nix
    ./nixos/fuzzel.nix
    ./nixos/gtk.nix
    ./nixos/gtrash.nix
    ./nixos/imv.nix
    ./nixos/pass.nix
    ./nixos/qt.nix
    ./nixos/sops.nix
    ./nixos/xdg.nix
    ./nixos/zathura.nix
    ./nixos/gpg.nix
    ./nixos/kanshi.nix
    ./nixos/mako.nix
    ./nixos/pi.nix
    ./nixos/udiskie.nix
  ];

  programs = {
    home-manager.enable = true;
  };

  # packages without setup
  home.packages = with pkgs; [
    # gui
    lollypop # music player
    libreoffice # office suite
    darktable # photo editor
    picard # music tagger

    # cli tools and utils
    mpv # media player
    playerctl # media player controller
    signal-desktop # messaging app
    yt-dlp # video downloader
    android-file-transfer # transfer files to/from android
    hyprshot # screenshot utility
    brightnessctl # screen brightness control
    pandoc # document converter
    ghostscript # postscript and pdf interpreter
    htop # interactive process viewer
    libnotify # desktop notification library
    wl-clipboard # wayland clipboard utilities
    tree-sitter # parser generator for code in editor
    nodejs # javascript runtime
    cargo # rust package manager
    openjdk # java development kit
    claude-code # anthropics agent harness

    # personal scripts (pkgs directory)
    backup # system backup script
  ];

  home = {
    username = "moritz";
    homeDirectory = "/home/${config.home.username}";
    stateVersion = "26.05";
    persistence = {
      "/persist" = {
        directories = [
          "code"
          "downloads"
          "music"
          "notes"
          "pictures"
          "other"
          ".local"
          ".password-store"
          ".gnupg"
          ".ssh"
          ".config/mozilla/firefox"
          ".pi"
          ".pi-lens"
          ".claude"
          ".config/MusicBrainz"
          ".config/nvim"
          ".config/Signal"
          ".config/darktable"
          ".config/libreoffice"
          ".config/herdr"
        ];
      };
    };
  };

  # session variables
  home.sessionVariables = {
    LIBSEAT_BACKEND = "logind";
    QT_QPA_PLATFORM = "wayland;xcb";
    CLAUDE_CONFIG_DIR = "${config.home.homeDirectory}/.claude";
  };

  systemd.user.startServices = "sd-switch";
}

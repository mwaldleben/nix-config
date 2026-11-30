{ config, pkgs, ... }:
{
  imports = [
    ./common/catppuccin.nix
    ./common/direnv.nix
    ./common/firefox.nix
    ./common/font.nix
    ./common/ghostty.nix
    ./common/git.nix
    ./common/herdr.nix
    ./common/neovim.nix
    ./common/ssh.nix
    ./common/uv.nix
    ./common/zsh.nix
    ./nixos/hyprland
    ./nixos/ashell.nix
    ./nixos/batsignal.nix
    ./nixos/beets.nix
    ./nixos/fuzzel.nix
    ./nixos/gtk.nix
    ./nixos/gtrash.nix
    ./nixos/imv.nix
    ./nixos/qt.nix
    ./nixos/xdg.nix
    ./nixos/zathura.nix
    ./nixos/gpg.nix
    ./nixos/kanshi.nix
    ./nixos/mako.nix
    ./nixos/mpv.nix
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
    signal-desktop # messaging app
    bitwarden-desktop # password manager

    # cli tools and utils
    playerctl # media player controller
    yt-dlp # video downloader
    slsk-batchdl # audio downloader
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
          ".gnupg"
          ".ssh"
          ".pi"
          ".claude"
          ".config/nvim"
          ".config/Signal"
          ".config/Bitwarden"
          ".config/mozilla/firefox"
          ".config/darktable"
          ".config/libreoffice"
          ".config/herdr"
          ".config/beets"
          ".config/sldl"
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

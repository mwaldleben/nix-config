{ config, lib, ... }:
let
  color = name: lib.generators.mkLuaInline "colors.${name}";
in
{
  imports = [
    ./keybindings.nix
    ./hypridle.nix
    ./hyprlock.nix
    ./hyprpaper.nix
    ./hyprsunset.nix
  ];

  services.hyprpolkitagent.enable = true;

  # start hyprland after login on tty1
  programs.zsh.profileExtra = lib.mkAfter ''
    if [[ -z $WAYLAND_DISPLAY && $TTY == /dev/tty1 ]]; then
      exec ${config.wayland.windowManager.hyprland.package}/bin/start-hyprland
    fi
  '';

  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = true;
    xwayland.enable = true;
    settings = {
      config = {
        xwayland = {
          force_zero_scaling = true;
        };
        general = {
          gaps_in = 4;
          gaps_out = 8;
          border_size = 2;
          col = {
            active_border = color config.catppuccin.accent;
            inactive_border = color "surface0";
          };
        };
        dwindle = {
          preserve_split = true;
        };
        misc = {
          disable_hyprland_logo = true;
          disable_splash_rendering = true;
          disable_autoreload = true;
          allow_session_lock_restore = true;
          background_color = color "base";
        };
        input = {
          kb_layout = "us,ch";
          kb_options = "caps:escape,grp:switch,grp:ctrls_toggle";
          touchpad = {
            disable_while_typing = true;
          };
        };
        cursor = {
          inactive_timeout = 5;
        };
        decoration = {
          rounding = 8;
          blur = {
            enabled = false;
          };
          shadow = {
            enabled = false;
          };
        };
        animations = {
          enabled = false;
        };
      };
      # monitor setup (kanshi handles switching profiles)
      monitor = [
        {
          output = "eDP-1";
          mode = "2880x1800@60";
          position = "auto";
          scale = 1.5;
        }
        {
          output = "desc:LG Electronics LG HDR 4K";
          mode = "3840x2160@60";
          position = "auto";
          scale = 1.5;
        }
        # catch-all for unknown monitors
        {
          output = "";
          mode = "preferred";
          position = "auto";
          scale = "auto";
        }
      ];
    };
  };
}

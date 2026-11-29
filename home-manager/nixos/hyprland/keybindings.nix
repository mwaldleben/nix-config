{
  config,
  pkgs,
  lib,
  ...
}:
let
  workspaces = lib.range 1 9;
  directions = {
    h = "l";
    l = "r";
    k = "u";
    j = "d";
  };
  resizes = {
    h = {
      x = -30;
      y = 0;
    };
    l = {
      x = 30;
      y = 0;
    };
    k = {
      x = 0;
      y = -30;
    };
    j = {
      x = 0;
      y = 30;
    };
  };

  toLua = lib.generators.toLua { multiline = false; };
  dsp =
    name: args:
    lib.generators.mkLuaInline "hl.dsp.${name}(${lib.optionalString (args != null) (toLua args)})";
  bind = keys: dispatcher: {
    _args = [
      keys
      dispatcher
    ];
  };
  bindWith = options: keys: dispatcher: {
    _args = [
      keys
      dispatcher
      options
    ];
  };
  mouseBind = bindWith { mouse = true; };
  exec = keys: cmd: bind keys (dsp "exec_cmd" cmd);
  # also active on the lock screen
  execLocked = keys: cmd: bindWith { locked = true; } keys (dsp "exec_cmd" cmd);
  execRepeat =
    keys: cmd:
    bindWith {
      locked = true;
      repeating = true;
    } keys (dsp "exec_cmd" cmd);
in
{
  wayland.windowManager.hyprland.settings = {
    bind =
      let
        amixer = "${pkgs.alsa-utils}/bin/amixer";
        ashell = "${config.programs.ashell.package}/bin/ashell";
        firefox = "${config.programs.firefox.package}/bin/firefox";
        fuzzel = "${config.programs.fuzzel.package}/bin/fuzzel";
        hyprshot = "${pkgs.hyprshot}/bin/hyprshot";
        playerctl = "${pkgs.playerctl}/bin/playerctl";
        hyprlock = "${config.programs.hyprlock.package}/bin/hyprlock";
        pidof = "${pkgs.procps}/bin/pidof";
        lock = "${pidof} hyprlock || ${hyprlock}";
        terminal = "${config.programs.ghostty.package}/bin/ghostty";
        makoctl = "${config.services.mako.package}/bin/makoctl";
        kanshictl = "${config.services.kanshi.package}/bin/kanshictl";
        displayToggle = pkgs.writeShellScript "display-toggle" ''
          if ${kanshictl} status | ${pkgs.gnugrep}/bin/grep -q 'Current profile: both'; then
            ${kanshictl} switch docked
          else
            ${kanshictl} switch both
          fi
        '';
      in
      [
        (mouseBind "SUPER + mouse:272" (dsp "window.drag" null))
        (mouseBind "SUPER + mouse:273" (dsp "window.resize" null))

        (bind "SUPER + q" (dsp "window.close" null))
        (exec "SUPER + SHIFT + q" "${pkgs.hyprshutdown}/bin/hyprshutdown")
        (bind "SUPER + m" (dsp "window.fullscreen" { mode = "fullscreen"; }))

        # terminal
        (exec "SUPER + SHIFT + return" terminal)

        # browser
        (exec "SUPER + w" firefox)

        # launcher
        (exec "SUPER + o" "${fuzzel} --no-icons")

        # screen lock
        (exec "SUPER + backspace" lock)

        # notification manager
        (exec "SUPER + d" "${makoctl} dismiss")

        # volume control
        (execRepeat "SUPER + Up" "${ashell} msg volume-up")
        (execRepeat "SUPER + Down" "${ashell} msg volume-down")
        (execRepeat "XF86AudioRaiseVolume" "${ashell} msg volume-up")
        (execRepeat "XF86AudioLowerVolume" "${ashell} msg volume-down")
        (execLocked "XF86AudioMute" "${ashell} msg volume-toggle-mute")
        (execLocked "XF86AudioMicMute" "${ashell} msg microphone-toggle-mute; ${amixer} -c Generic_1 sset Capture toggle")

        # media control
        (execLocked "XF86AudioPlay" "${playerctl} play-pause")
        (execLocked "XF86AudioPause" "${playerctl} play-pause")
        (execLocked "XF86AudioNext" "${playerctl} next")
        (execLocked "XF86AudioPrev" "${playerctl} previous")

        # brightness control
        (execRepeat "XF86MonBrightnessUp" "${ashell} msg brightness-up")
        (execRepeat "XF86MonBrightnessDown" "${ashell} msg brightness-down")

        # screenshots
        (exec "Print" "${hyprshot} -m output")
        (exec "SHIFT + Print" "${hyprshot} -m region")

        (exec "SUPER + p" "${displayToggle}")
        (exec "switch:on:Lid Switch" "${kanshictl} switch docked")
      ]
      ++
        # change workspace
        (map (n: bind "SUPER + ${toString n}" (dsp "focus" { workspace = n; })) workspaces)
      ++

        # move window to workspace
        (map (
          n:
          bind "SUPER + SHIFT + ${toString n}" (
            dsp "window.move" {
              workspace = n;
              follow = false;
            }
          )
        ) workspaces)
      ++

        # move focus
        (lib.mapAttrsToList (
          key: direction: bind "SUPER + ${key}" (dsp "focus" { inherit direction; })
        ) directions)
      ++

        # resize window
        (lib.mapAttrsToList (
          key: resize: bind "SUPER + ALT + ${key}" (dsp "window.resize" (resize // { relative = true; }))
        ) resizes)
      ++

        # swap windows
        (lib.mapAttrsToList (
          key: direction: bind "SUPER + SHIFT + ${key}" (dsp "window.swap" { inherit direction; })
        ) directions);
  };
}

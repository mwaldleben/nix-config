{ pkgs, ... }:
{
  programs.mpv = {
    enable = true;
    scripts = [ pkgs.mpvScripts.mpris ]; # media keys
    config.hwdec = "auto-safe";
  };
}

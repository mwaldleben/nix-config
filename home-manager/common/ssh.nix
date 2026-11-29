{ ... }:
{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings."*" = {
      ServerAliveInterval = 60;
      # reuse an open connection to the same host
      ControlMaster = "auto";
      ControlPath = "~/.ssh/master-%C";
      ControlPersist = "10m";
    };
  };
}

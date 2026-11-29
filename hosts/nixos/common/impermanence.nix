{ inputs, ... }:
{
  imports = [ inputs.impermanence.nixosModules.impermanence ];

  environment.persistence = {
    "/persist" = {
      directories = [
        "/var/log"
        "/var/lib/bluetooth"
        "/var/lib/cups"
        "/var/lib/fwupd"
        "/var/lib/nixos"
        "/var/lib/systemd/coredump"
        "/var/lib/systemd/timers"
        "/etc/NetworkManager/system-connections"
        "/etc/ssh"
      ];
      files = [
        "/etc/machine-id"
      ];
    };
  };

  programs.fuse = {
    enable = true;
    userAllowOther = true;
  };
}

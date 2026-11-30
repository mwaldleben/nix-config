{ pkgs, ... }:
{
  services.gpg-agent = {
    enable = true;
    defaultCacheTtl = 3600;
    maxCacheTtl = 3600;
    enableScDaemon = true;
    enableZshIntegration = true;
    pinentry.package = pkgs.pinentry-qt;
    enableExtraSocket = true;
  };
}

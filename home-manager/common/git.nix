{ config, ... }:
{
  programs.git = {
    enable = true;
    settings = {
      init = {
        defaultBranch = "main";
      };
      pull.rebase = false;
      push.autoSetupRemote = true;
      diff.algorithm = "histogram";
      user = {
        email = "moritz@waldleben.ch";
        name = "Moritz Waldleben";
        signingKey = "${config.home.homeDirectory}/.ssh/id_ed25519.pub";
      };
      commit.gpgSign = true;
      gpg.format = "ssh";
    };
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
  };
}

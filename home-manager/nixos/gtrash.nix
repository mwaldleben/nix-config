{ pkgs, ... }:
{
  home.packages = [ pkgs.gtrash ];

  # every persisted directory is its own mount, without this each one gets a .Trash-1000
  home.sessionVariables.GTRASH_ONLY_HOME_TRASH = "true";

  programs.zsh.shellAliases.trash = "gtrash put";
}

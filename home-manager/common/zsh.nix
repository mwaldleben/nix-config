{
  config,
  lib,
  pkgs,
  ...
}:
{
  home.sessionVariables.EDITOR = "nvim";

  programs.zsh = {
    enable = true;
    dotDir = "${config.xdg.configHome}/zsh";
    autosuggestion.enable = true;
    enableCompletion = true;
    plugins = [
      {
        name = "zsh-nix-shell";
        file = "share/zsh-nix-shell/nix-shell.plugin.zsh";
        src = pkgs.zsh-nix-shell;
      }
    ];
    shellAliases = {
      ls = "ls --color=auto";
      ll = "ls -l --color=auto";
      vim = "nvim";
    }
    // lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
      zathura = "zathura --fork > /dev/null 2>&1";
    };
    history.path = "${config.xdg.stateHome}/zsh/history";
    initContent = ''
      # share history between open terminals
      setopt share_history

      # vim bindings
      bindkey -v
      bindkey -v '^?' backward-delete-char # in vi backspace binding is different 

      # history search
      bindkey "^p" history-beginning-search-backward
      bindkey "^n" history-beginning-search-forward

      # custom prompt
      prompt_nix_shell() {
        if [[ -n "$DIRENV_DIR" ]]; then
          echo -n "%F{yellow}(direnv)%f "
        elif [[ -n "$IN_NIX_SHELL" ]]; then
          echo -n "%F{yellow}(nix-shell)%f "
        fi
      }

      export VIRTUAL_ENV_DISABLE_PROMPT=1
      prompt_virtualenv() {
        local virtualenv_path="$VIRTUAL_ENV"
        if [[ -n $virtualenv_path ]]; then
          local env_name=$(basename "$virtualenv_path")
          echo -n "%F{magenta}($env_name)%f "
        fi
      }

      prompt_git_branch() {
        local branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
        if [[ -n $branch ]]; then
          echo -n " %F{green}($branch)%f"
        fi
      }

      setopt PROMPT_SUBST
      PROMPT='$(prompt_virtualenv)$(prompt_nix_shell)[%F{blue}%2~%f%b]$(prompt_git_branch)%# '
    '';
  };
}

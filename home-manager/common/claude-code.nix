{ ... }:
{
  programs.claude-code = {
    enable = true;
    settings = {
      cleanupPeriodDays = 30;
      tui = "fullscreen";
      env.CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC = "1";
    };
  };
}

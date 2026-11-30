{ config, ... }:
{
  programs.beets = {
    enable = true;
    settings = {
      directory = "${config.home.homeDirectory}/music";
      import.move = true;
      # ignore folder for music not managed by beets
      ignore = [
        "unmanaged"
      ];
      match.preferred.media = [
        "Digital Media|File"
        "CD"
      ];
      ftintitle.format = "(feat. {0})";
      plugins = [
        "musicbrainz"
        "fetchart"
        "embedart"
        "missing"
        "duplicates"
        "ftintitle"
      ];
    };
  };
}

{
  lib,
  pkgs,
  inputs,
  config,
  ...
}:
{
  programs.firefox = {
    enable = true;
    # firefox is installed with homebrew on macos
    package = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin null;
    policies = {
      DefaultDownloadDirectory = "${config.home.homeDirectory}/downloads";
      DisableFirefoxAccounts = true;
      DisplayBookmarksToolbar = "always";
      DisableFirefoxStudies = true;
      DisableTelemetry = true;
      FirefoxHome = {
        Search = true;
        Pocket = false;
        Snippets = false;
        TopSites = false;
        Highlights = false;
      };
      GenerativeAI.Enabled = false;
      NoDefaultBookmarks = true;
      OfferToSaveLogins = false;
      PasswordManagerEnabled = false;
      ExtensionUpdate = true;
    };
    profiles.default = {
      isDefault = true;
      search = {
        engines = {
          "ddg".metaData.alias = "@d";
          "google".metaData.alias = "@g";
        };
        force = true;
        default = "ddg";
        order = [
          "google"
          "ddg"
        ];
      };
      extensions = {
        packages = with inputs.firefox-addons.packages.${pkgs.stdenv.hostPlatform.system}; [
          bitwarden
          ublock-origin
          firefox-color
          dictionary-german
          french-dictionary
        ];
        force = true;
      };
      settings = {
        "browser.startup.homepage" = "https://duckduckgo.com";
        "browser.startup.page" = 3;
        "browser.search.region" = "CH";
        "sidebar.verticalTabs" = true;
      };
    };
  };
}

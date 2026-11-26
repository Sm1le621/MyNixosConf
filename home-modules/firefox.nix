{ pkgs, unstable, ... }:

let
  darkSoulsThemeId = "{51fd00e2-c195-4740-824f-c8e789b1c066}";
in
{
  programs.firefox = {
    enable = true;
    package = unstable.firefox;

    policies = {
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DontCheckDefaultBrowser = true;
      OfferToSaveLogins = true;
      ExtensionSettings = {
        "${darkSoulsThemeId}" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/${darkSoulsThemeId}/latest.xpi";
          installation_mode = "force_installed";
        };
      };
    };

    profiles.sm1le = {
      id = 0;
      isDefault = true;

      settings = {
        "extensions.activeThemeID" = darkSoulsThemeId;
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        "browser.startup.page" = 3;
        "browser.aboutConfig.showWarning" = false;
      };

      search = {
        force = true;
        default = "google";
        engines = {
          "Nix Packages" = {
            urls = [{ template = "https://search.nixos.org/packages?channel=unstable&query={searchTerms}"; }];
            icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
            definedAliases = [ "@np" ];
          };
          "Home Manager Options" = {
            urls = [{ template = "https://home-manager-options.extranix.com/?query={searchTerms}"; }];
            definedAliases = [ "@hm" ];
          };
        };
      };
    };
  };
}

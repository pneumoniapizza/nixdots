{...}: {
  # Firefox: Gotham colors only, UI stays stock. (Librewolf has its own minimal
  # setup in ../librewolf and reuses the same CSS.)
  #
  # Points at the existing profile dir (see ~/.config/mozilla/firefox/profiles.ini),
  # so logins and bookmarks stay.
  programs.firefox = {
    enable = true;
    profiles.default = {
      isDefault = true;
      name = "default";
      path = "mp9gn2oh.default";
      userChrome = builtins.readFile ./gotham-chrome.css;
      userContent = builtins.readFile ./gotham-content.css;
      settings = {
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        "extensions.activeThemeID" = "firefox-compact-dark@mozilla.org";
        "browser.theme.toolbar-theme" = 0; # dark
        "browser.theme.content-theme" = 0;
        "layout.css.prefers-color-scheme.content-override" = 0; # sites get prefers-color-scheme: dark
        "browser.display.background_color" = "#0a0f14";
        "browser.display.background_color.dark" = "#0a0f14";
        "browser.display.foreground_color" = "#99d1ce";
      };
    };
  };

  # Brave / Chromium: unpacked theme with the exact Gotham colors.
  # One-time: brave://extensions -> Developer mode -> "Load unpacked" ->
  #   ~/.config/brave-gotham-theme
  xdg.configFile."brave-gotham-theme".source = ./brave-theme;
}

{pkgs, ...}: {
  home.packages = [pkgs.pywalfox-native]; # `pywalfox update` is run by matugen

  # Firefox: stock UI, no custom CSS. Colors come from the Pywalfox extension
  # (theme API), fed by matugen via ~/.cache/wal/colors.json.
  # Points at the existing profile dir (see ~/.config/mozilla/firefox/profiles.ini),
  # so logins and bookmarks stay.
  programs.firefox = {
    enable = true;
    nativeMessagingHosts = [pkgs.pywalfox-native];
    policies.ExtensionSettings."pywalfox@frewacom.org" = {
      installation_mode = "force_installed";
      install_url = "https://addons.mozilla.org/firefox/downloads/latest/pywalfox/latest.xpi";
    };
    profiles.default = {
      isDefault = true;
      name = "default";
      path = "mp9gn2oh.default";
    };
  };
}

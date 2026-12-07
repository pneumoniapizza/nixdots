{...}: {
  # The foot *server* is started by niri (spawn-at-startup "foot" "--server");
  # windows are opened with `footclient` (Mod+Return, fuzzel, waybar clicks).
  programs.foot = {
    enable = true;
    settings = {
      main = {
        shell = "fish";
        title = "foot";
        include = "~/.config/foot/colors.ini";
        font = "Maple Mono NF:size=14";
        letter-spacing = 0;
        dpi-aware = false;
        pad = "20x20 center";
        bold-text-in-bright = false;
        gamma-correct-blending = false;
      };

      scrollback.lines = 10000;

      key-bindings = {
        scrollback-up-page = "Page_Up";
        scrollback-down-page = "Page_Down";
        search-start = "Control+Shift+f";
      };

      search-bindings = {
        cancel = "Escape";
        find-prev = "Shift+F3";
        find-next = "F3 Control+G";
      };
    };
  };

}

{...}: {
  # The foot *server* is started by niri (spawn-at-startup "foot" "--server");
  # windows are opened with `footclient` (Mod+Return, fuzzel, waybar clicks).
  programs.foot = {
    enable = true;
    settings = {
      main = {
        shell = "fish";
        title = "foot";
        font = "JetBrainsMono Nerd Font:size=14";
        letter-spacing = 0;
        dpi-aware = false;
        pad = "20x20 center";
        bold-text-in-bright = false;
        gamma-correct-blending = false;
      };

      colors-dark = {
        background = "1d2021";
        foreground = "ebdbb2";
        selection-foreground = "ebdbb2";
        selection-background = "504945";
        cursor = "1d2021 ebdbb2";
        urls = "fabd2f";

        regular0 = "282828"; # black
        regular1 = "cc241d"; # red
        regular2 = "98971a"; # green
        regular3 = "d79921"; # yellow
        regular4 = "458588"; # blue
        regular5 = "b16286"; # magenta
        regular6 = "689d6a"; # cyan
        regular7 = "a89984"; # white

        bright0 = "928374";
        bright1 = "fb4934";
        bright2 = "b8bb26";
        bright3 = "fabd2f";
        bright4 = "83a598";
        bright5 = "d3869b";
        bright6 = "8ec07c";
        bright7 = "ebdbb2";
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

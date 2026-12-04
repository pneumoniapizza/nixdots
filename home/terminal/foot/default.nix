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
        background = "0a0f14";
        foreground = "99d1ce";
        selection-foreground = "99d1ce";
        selection-background = "0a3749";
        cursor = "0a0f14 99d1ce";
        urls = "33859e";

        regular0 = "11151c"; # black
        regular1 = "c33027"; # red
        regular2 = "26a98b"; # green
        regular3 = "edb443"; # yellow
        regular4 = "3b8eab"; # blue
        regular5 = "888ca6"; # magenta
        regular6 = "33859e"; # cyan
        regular7 = "599cab"; # white

        bright0 = "3e7786";
        bright1 = "d26937";
        bright2 = "26a98b";
        bright3 = "edb443";
        bright4 = "3b8eab";
        bright5 = "888ca6";
        bright6 = "33859e";
        bright7 = "99d1ce";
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

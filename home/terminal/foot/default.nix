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
        background = "282a36";
        foreground = "f8f8f2";
        selection-foreground = "f8f8f2";
        selection-background = "44475a";
        cursor = "282a36 f8f8f2";
        urls = "bd93f9";

        regular0 = "343746"; # black
        regular1 = "ff5555"; # red
        regular2 = "74c7ec"; # green
        regular3 = "f1fa8c"; # yellow
        regular4 = "8be9fd"; # blue
        regular5 = "bd93f9"; # magenta
        regular6 = "ff79c6"; # cyan
        regular7 = "f8f8f2"; # white

        bright0 = "6272a4";
        bright1 = "ff5555";
        bright2 = "74c7ec";
        bright3 = "f1fa8c";
        bright4 = "8be9fd";
        bright5 = "bd93f9";
        bright6 = "ff79c6";
        bright7 = "f8f8f2";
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

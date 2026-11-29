{...}: {
  programs.zathura = {
    enable = true;

    options = {
      font = "JetBrainsMono Nerd Font 10";
      guioptions = "s"; # statusbar only, no scrollbars or inputbar clutter
      selection-clipboard = "clipboard";
      adjust-open = "best-fit";
      pages-per-row = 1;
      scroll-page-aware = true;
      statusbar-home-tilde = true;
      window-title-home-tilde = true;

      # recolor pages in dracula (toggle with Ctrl+R)
      recolor = true;
      recolor-keephue = true;
      highlight-transparency = 0.4;
    };

    extraConfig = ''
      set default-bg                  "#282a36"
      set default-fg                  "#f8f8f2"

      set statusbar-bg                "#21222c"
      set statusbar-fg                "#f8f8f2"

      set inputbar-bg                 "#21222c"
      set inputbar-fg                 "#f8f8f2"

      set notification-bg             "#343746"
      set notification-fg             "#f8f8f2"
      set notification-error-bg       "#64363f"
      set notification-error-fg       "#ff5555"
      set notification-warning-bg     "#64405e"
      set notification-warning-fg     "#ff79c6"

      set completion-bg               "#21222c"
      set completion-fg               "#b8bccf"
      set completion-group-bg         "#343746"
      set completion-group-fg         "#bd93f9"
      set completion-highlight-bg     "#bd93f9"
      set completion-highlight-fg     "#282a36"

      set index-bg                    "#282a36"
      set index-fg                    "#f8f8f2"
      set index-active-bg             "#bd93f9"
      set index-active-fg             "#282a36"

      set highlight-color             "#bd93f9"
      set highlight-fg                "#ff79c6"
      set highlight-active-color      "#ff79c6"

      set recolor-lightcolor          "#282a36"
      set recolor-darkcolor           "#f8f8f2"
    '';
  };
}

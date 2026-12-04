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

      # recolor pages in gotham (toggle with Ctrl+R)
      recolor = true;
      recolor-keephue = true;
      highlight-transparency = 0.4;
    };

    extraConfig = ''
      set default-bg                  "#0a0f14"
      set default-fg                  "#99d1ce"

      set statusbar-bg                "#11151c"
      set statusbar-fg                "#99d1ce"

      set inputbar-bg                 "#11151c"
      set inputbar-fg                 "#99d1ce"

      set notification-bg             "#091f2e"
      set notification-fg             "#99d1ce"
      set notification-error-bg       "#42191a"
      set notification-error-fg       "#c33027"
      set notification-warning-bg     "#462a1e"
      set notification-warning-fg     "#d26937"

      set completion-bg               "#11151c"
      set completion-fg               "#599cab"
      set completion-group-bg         "#091f2e"
      set completion-group-fg         "#33859e"
      set completion-highlight-bg     "#33859e"
      set completion-highlight-fg     "#0a0f14"

      set index-bg                    "#0a0f14"
      set index-fg                    "#99d1ce"
      set index-active-bg             "#33859e"
      set index-active-fg             "#0a0f14"

      set highlight-color             "#33859e"
      set highlight-fg                "#d26937"
      set highlight-active-color      "#d26937"

      set recolor-lightcolor          "#0a0f14"
      set recolor-darkcolor           "#99d1ce"
    '';
  };
}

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

      # recolor pages in gruvbox (toggle with Ctrl+R)
      recolor = true;
      recolor-keephue = true;
      highlight-transparency = 0.4;
    };

    extraConfig = ''
      set default-bg                  "#1d2021"
      set default-fg                  "#ebdbb2"

      set statusbar-bg                "#282828"
      set statusbar-fg                "#ebdbb2"

      set inputbar-bg                 "#282828"
      set inputbar-fg                 "#ebdbb2"

      set notification-bg             "#3c3836"
      set notification-fg             "#ebdbb2"
      set notification-error-bg       "#5b2b26"
      set notification-error-fg       "#fb4934"
      set notification-warning-bg     "#503d43"
      set notification-warning-fg     "#d3869b"

      set completion-bg               "#282828"
      set completion-fg               "#bdae93"
      set completion-group-bg         "#3c3836"
      set completion-group-fg         "#fabd2f"
      set completion-highlight-bg     "#fabd2f"
      set completion-highlight-fg     "#1d2021"

      set index-bg                    "#1d2021"
      set index-fg                    "#ebdbb2"
      set index-active-bg             "#fabd2f"
      set index-active-fg             "#1d2021"

      set highlight-color             "#fabd2f"
      set highlight-fg                "#d3869b"
      set highlight-active-color      "#d3869b"

      set recolor-lightcolor          "#1d2021"
      set recolor-darkcolor           "#ebdbb2"
    '';
  };
}

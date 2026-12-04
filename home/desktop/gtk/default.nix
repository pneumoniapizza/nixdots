{
  config,
  pkgs,
  ...
}: let
  p = import ../../theme/palette.nix;

  # adw-gtk3 and libadwaita both read these named colors, so one block themes
  # GTK3, GTK4 and libadwaita apps.
  css = ''
    @define-color accent_color ${p.cyan};
    @define-color accent_bg_color ${p.cyan};
    @define-color accent_fg_color ${p.bg};
    @define-color destructive_color ${p.red};
    @define-color destructive_bg_color ${p.red};
    @define-color destructive_fg_color ${p.fg};
    @define-color success_color ${p.green};
    @define-color success_bg_color ${p.green};
    @define-color success_fg_color ${p.bg};
    @define-color warning_color ${p.yellow};
    @define-color warning_bg_color ${p.yellow};
    @define-color warning_fg_color ${p.bg};
    @define-color error_color ${p.red};
    @define-color error_bg_color ${p.red};
    @define-color error_fg_color ${p.fg};

    @define-color window_bg_color ${p.bg};
    @define-color window_fg_color ${p.fg};
    @define-color view_bg_color ${p.bg};
    @define-color view_fg_color ${p.fg};
    @define-color headerbar_bg_color ${p.bgAlt};
    @define-color headerbar_fg_color ${p.fg};
    @define-color headerbar_border_color ${p.border};
    @define-color headerbar_backdrop_color ${p.bg};
    @define-color headerbar_shade_color ${p.border};
    @define-color card_bg_color ${p.bgAlt};
    @define-color card_fg_color ${p.fg};
    @define-color card_shade_color ${p.bgDim};
    @define-color dialog_bg_color ${p.bgAlt};
    @define-color dialog_fg_color ${p.fg};
    @define-color popover_bg_color ${p.bgAlt};
    @define-color popover_fg_color ${p.fg};
    @define-color sidebar_bg_color ${p.bgAlt};
    @define-color sidebar_fg_color ${p.fg};
    @define-color sidebar_backdrop_color ${p.bg};
    @define-color sidebar_shade_color ${p.bgDim};
    @define-color thumbnail_bg_color ${p.bgAlt};
    @define-color thumbnail_fg_color ${p.fg};
    @define-color shade_color ${p.bgDim};
    @define-color scrollbar_outline_color ${p.border};

    * { border-radius: 0; }
  '';

  # Qt: qt5ct/qt6ct with the Fusion style, which follows this palette fully.
  # Order: WindowText Button Light Midlight Dark Mid Text BrightText ButtonText
  #        Base Window Shadow Highlight HighlightedText Link LinkVisited
  #        AlternateBase NoRole ToolTipBase ToolTipText PlaceholderText
  a = c: "#ff${builtins.substring 1 6 c}";
  scheme = ''
    [ColorScheme]
    active_colors=${builtins.concatStringsSep ", " (map a [p.fg p.bgAlt p.border p.surface p.bgDim p.muted p.fg p.fg p.fg p.bg p.bgAlt p.bgDim p.cyan p.bg p.cyan p.magenta p.bgAlt p.fg p.bgAlt p.fg p.outline])}
    disabled_colors=${builtins.concatStringsSep ", " (map a [p.outline p.bgAlt p.border p.surface p.bgDim p.muted p.outline p.fg p.outline p.bg p.bgAlt p.bgDim p.border p.outline p.outline p.magenta p.bgAlt p.fg p.bgAlt p.outline p.muted])}
    inactive_colors=${builtins.concatStringsSep ", " (map a [p.fg p.bgAlt p.border p.surface p.bgDim p.muted p.fg p.fg p.fg p.bg p.bgAlt p.bgDim p.cyan p.bg p.cyan p.magenta p.bgAlt p.fg p.bgAlt p.fg p.outline])}
  '';
  qtct = ''
    [Appearance]
    color_scheme_path=${config.xdg.configHome}/qt6ct/colors/gotham.conf
    custom_palette=true
    standard_dialog=default
    style=Fusion
  '';
  qtct5 = builtins.replaceStrings ["qt6ct"] ["qt5ct"] qtct;
in {
  gtk = {
    enable = true;
    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Original-Classic";
      size = 20;
    };
    gtk3.extraConfig.gtk-application-prefer-dark-theme = 1;
    gtk3.extraCss = css;
    gtk4 = {
      theme = config.gtk.theme;
      extraConfig.gtk-application-prefer-dark-theme = 1;
      extraCss = css;
    };
  };

  dconf.settings."org/gnome/desktop/interface" = {
    color-scheme = "prefer-dark";
    gtk-theme = "adw-gtk3-dark";
  };

  qt = {
    enable = true;
    platformTheme.name = "qtct";
  };
  xdg.configFile."qt5ct/qt5ct.conf".text = qtct5;
  xdg.configFile."qt5ct/colors/gotham.conf".text = scheme;
  xdg.configFile."qt6ct/qt6ct.conf".text = qtct;
  xdg.configFile."qt6ct/colors/gotham.conf".text = scheme;
}

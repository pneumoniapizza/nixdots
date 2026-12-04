# Gotham, the canonical list of colors.
#
# Most apps in this repo (kitty, tmux, waybar, nvim, ...) keep a static copy of
# these values in their own config. The Nix-native modules (GTK, Qt, helix) import
# this file directly. When you change a color here, grep for the old hex.
#
# Gotham's own blue (#195466) is too dark for text, so `blue` is brightened to
# #3b8eab. `outline` is derived (halfway between `muted` and `fgDim`) and is
# used for comments, ansi bright black, and other low-emphasis text.
{
  bg = "#0a0f14";
  bgDim = "#070b0f"; # derived: below bg (menus, wells)
  bgAlt = "#11151c"; # bars, tab strips, popups
  surface = "#091f2e"; # raised surfaces, hover
  border = "#0a3749"; # borders, selection, inactive rings
  muted = "#245361";
  outline = "#3e7786";
  fgDim = "#599cab"; # secondary text
  fg = "#99d1ce";

  red = "#c33027";
  orange = "#d26937";
  yellow = "#edb443";
  green = "#26a98b";
  cyan = "#33859e";
  blue = "#3b8eab";
  violet = "#4e5166";
  magenta = "#888ca6";

  # roles used by the bars/terminal/editors
  primary = "#33859e"; # cyan: focus, cursor, active tab
  secondary = "#26a98b"; # green
  tertiary = "#d26937"; # orange: prefix/insert, warnings
  error = "#c33027";

  # primary/secondary/tertiary/error mixed 30% into bg
  primaryContainer = "#16323d";
  secondaryContainer = "#123d38";
  tertiaryContainer = "#462a1e";
  errorContainer = "#42191a";
}

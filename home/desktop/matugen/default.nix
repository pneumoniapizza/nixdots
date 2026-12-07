{
  config,
  pkgs,
  dotfiles,
  ...
}: let
  dir = "${dotfiles}/home/desktop/matugen";
  link = config.lib.file.mkOutOfStoreSymlink;
in {
  home.packages = [pkgs.matugen];

  # live-edit: change a template, run `matugen image <wallpaper> -m dark -t scheme-tonal-spot`
  xdg.configFile = {
    "matugen/config.toml".source = link "${dir}/config.toml";
    "matugen/templates".source = link "${dir}/templates";
  };
}

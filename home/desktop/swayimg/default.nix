{pkgs, ...}: {
  home.packages = [pkgs.swayimg];

  xdg.configFile."swayimg/init.lua".text = ''
    swayimg.text.size = 16
    swayimg.text.font = "JetBrainsMono Nerd Font"

    -- info overlay
    swayimg.text.color = 0xff99d1ce

    -- single image view
    swayimg.viewer.set_window_background(0xff0a0f14)
    swayimg.viewer.mark_color = 0xee33859e

    -- gallery (thumbnail grid)
    swayimg.gallery.window_color = 0xff0a0f14
    swayimg.gallery.unselected_color = 0xff11151c
    swayimg.gallery.selected_color = 0xff091f2e
    swayimg.gallery.border_color = 0xff33859e
    swayimg.gallery.mark_color = 0xee33859e
  '';
}

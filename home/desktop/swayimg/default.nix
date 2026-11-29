{pkgs, ...}: {
  home.packages = [pkgs.swayimg];

  xdg.configFile."swayimg/init.lua".text = ''
    swayimg.text.size = 16
    swayimg.text.font = "JetBrainsMono Nerd Font"

    -- info overlay
    swayimg.text.color = 0xfff8f8f2

    -- single image view
    swayimg.viewer.set_window_background(0xff282a36)
    swayimg.viewer.mark_color = 0xeebd93f9

    -- gallery (thumbnail grid)
    swayimg.gallery.window_color = 0xff282a36
    swayimg.gallery.unselected_color = 0xff21222c
    swayimg.gallery.selected_color = 0xff343746
    swayimg.gallery.border_color = 0xffbd93f9
    swayimg.gallery.mark_color = 0xeebd93f9
  '';
}

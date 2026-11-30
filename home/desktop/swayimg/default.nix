{pkgs, ...}: {
  home.packages = [pkgs.swayimg];

  xdg.configFile."swayimg/init.lua".text = ''
    swayimg.text.size = 16
    swayimg.text.font = "JetBrainsMono Nerd Font"

    -- info overlay
    swayimg.text.color = 0xffebdbb2

    -- single image view
    swayimg.viewer.set_window_background(0xff1d2021)
    swayimg.viewer.mark_color = 0xeefabd2f

    -- gallery (thumbnail grid)
    swayimg.gallery.window_color = 0xff1d2021
    swayimg.gallery.unselected_color = 0xff282828
    swayimg.gallery.selected_color = 0xff3c3836
    swayimg.gallery.border_color = 0xfffabd2f
    swayimg.gallery.mark_color = 0xeefabd2f
  '';
}

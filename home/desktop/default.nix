{pkgs, ...}: {
  home.packages = with pkgs; [
    awww
    playerctl
    brightnessctl
    cliphist
    wl-clipboard
    pwvucontrol # pavucontrol but in rust
    xwayland-satellite
    grim
    wl-screenrec
    libnotify

    waybar
    swayosd
    swaylock
    swayidle
    batsignal

    opencode # ai agent
  ];

  imports = [
    ./gtk
    ./matugen

    ./niri
    ./fuzzel
    ./dunst
    ./island
    ./waybar
    ./osd
    ./lock
    ./zathura
    # ./qutebrowser
    ./librewolf
    ./browsers
    ./swayimg
    ./mimeapps
    ./wallpaper
  ];
}

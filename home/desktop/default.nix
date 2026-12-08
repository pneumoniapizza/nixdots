{pkgs, ...}: {
  home.packages = with pkgs; [
    awww
    playerctl
    brightnessctl
    cliphist
    wl-clipboard
    pwvucontrol # pavucontrol but in rust
    xwayland-satellite
    libnotify

    opencode # ai agent
  ];

  imports = [
    ./gtk
    ./matugen

    ./niri
    ./island
    ./zathura
    # ./qutebrowser
    ./librewolf
    ./browsers
    ./swayimg
    ./mimeapps
    ./wallpaper
  ];
}

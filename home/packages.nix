{
  pkgs,
  inputs,
  ...
}: {
  home.packages = with pkgs; [
    spotify
    vesktop
    equibop
    brave-origin
    qbittorrent
    mpv
    ani-cli
    woomer

    # gaming and audio
    godot # why not
    audacity

    # daw
    reaper
    vital
  ];
}

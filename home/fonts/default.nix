{pkgs, ...}: {
  fonts.fontconfig = {
    enable = true;

    defaultFonts = {
      monospace = [
        "Maple Mono NF"
        "Symbols Nerd Font Mono"
      ];

      sansSerif = ["DejaVu Sans"];
      serif = ["DejaVu Serif"];
      emoji = ["Noto Color Emoji"];
    };
  };

  home.packages = with pkgs; [
    maple-mono.NF
    nerd-fonts.symbols-only
    noto-fonts-color-emoji
    material-symbols
  ];
}

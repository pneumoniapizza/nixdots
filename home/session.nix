{...}: {
  home.sessionVariables = {
    TERMINAL = "kitty";
  };
  services.udiskie = {
    enable = true;
    tray = "auto";
  };
}

{
  config,
  pkgs,
  ...
}: let
  stateDir = "${config.xdg.stateHome}/aria2";
  confFile = "${config.xdg.configHome}/aria2/aria2.conf";

  # builds the real config at start: static settings + an rpc-secret that lives
  # outside the nix store (generated once, kept in ~/.local/state/aria2/rpc-secret)
  prepare = pkgs.writeShellScript "aria2-prepare" ''
    set -eu
    mkdir -p "${stateDir}"
    touch "${stateDir}/session"
    if [ ! -s "${stateDir}/rpc-secret" ]; then
      (umask 077; ${pkgs.openssl}/bin/openssl rand -hex 16 > "${stateDir}/rpc-secret")
    fi
    (
      umask 077
      {
        cat "${confFile}"
        echo "rpc-secret=$(cat "${stateDir}/rpc-secret")"
      } > "$XDG_RUNTIME_DIR/aria2.conf"
    )
  '';
in {
  home.packages = [pkgs.ariang];

  programs.aria2 = {
    enable = true;
    settings = {
      dir = "${config.home.homeDirectory}/Downloads";

      # speed
      max-connection-per-server = 16;
      split = 16;
      min-split-size = "4M";
      max-concurrent-downloads = 5;

      # resume across restarts and reboots
      continue = true;
      input-file = "${stateDir}/session";
      save-session = "${stateDir}/session";
      save-session-interval = 60;
      auto-file-renaming = true;

      # rpc for AriaNg and browser extensions (localhost only, secret added at runtime)
      enable-rpc = true;
      rpc-listen-all = false;
      rpc-listen-port = 6800;
      rpc-allow-origin-all = true;
    };
  };

  systemd.user.services.aria2 = {
    Unit = {
      Description = "aria2 download daemon";
      After = ["network-online.target"];
    };
    Service = {
      ExecStartPre = "${prepare}";
      ExecStart = "${pkgs.aria2}/bin/aria2c --conf-path=%t/aria2.conf";
      Restart = "on-failure";
    };
    Install.WantedBy = ["default.target"];
  };

  # shows up in fuzzel, opens the local AriaNg page in your default browser
  xdg.desktopEntries.ariang = {
    name = "AriaNg";
    comment = "aria2 download manager";
    exec = "${pkgs.xdg-utils}/bin/xdg-open ${pkgs.ariang}/share/ariang/index.html";
    icon = "folder-download";
    categories = ["Network" "FileTransfer"];
    terminal = false;
  };
}

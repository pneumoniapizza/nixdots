{pkgs, ...}: {
  programs.tmux = {
    enable = true;
    prefix = "C-Space";
    shell = "${pkgs.fish}/bin/fish";
    terminal = "tmux-256color";
    keyMode = "vi";
    mouse = true;
    baseIndex = 1;
    escapeTime = 0; # no esc lag in nvim
    historyLimit = 50000;
    secureSocket = false; # fixed /tmp socket

    plugins = with pkgs.tmuxPlugins; [
      {
        plugin = resurrect;
        extraConfig = ''
          set -g @resurrect-capture-pane-contents 'on'
          set -g @resurrect-processes 'nvim'
        '';
      }
      extrakto # prefix+Tab
      tmux-thumbs # prefix+Space
      tmux-fzf # prefix+F
      {
        plugin = tmux-floax; # prefix+p
        extraConfig = ''
          set -g @floax-bind 'p'
          set -g @floax-width '80%'
          set -g @floax-height '80%'
        '';
      }
      {
        # keep last: it hooks into status-right to autosave
        plugin = continuum;
        extraConfig = ''
          set -g @continuum-restore 'off'
          set -g @continuum-save-interval '15'
        '';
      }
    ];

    extraConfig = ''
      # terminal
      set -as terminal-features ",foot*:RGB,xterm-kitty:RGB"
      set -g focus-events on        # nvim FocusGained -> checktime
      set -g allow-passthrough on
      set -g set-clipboard on

      # numbering
      setw -g pane-base-index 1
      set -g renumber-windows on

      # look: bare bottom bar on the terminal background, ANSI colours (kitty/matugen)
      set -g status on
      set -g status-position bottom
      set -g status-justify left
      set -g status-style "bg=default"
      set -g status-left ""
      set -g status-right " "
      set -g status-left-length 80
      set -g status-right-length 100
      set -g window-status-separator ""

      # inactive windows: dim name. current window: yellow dot + normal-fg name
      setw -g window-status-format "#[bg=default,fg=colour8]  #W "
      setw -g window-status-current-format "#[bg=default,fg=colour3] ● #[bg=default,fg=default]#W "

      set -g pane-border-style "fg=colour0"
      set -g pane-active-border-style "fg=colour8"
      set -g popup-border-lines rounded
      set -g menu-border-lines rounded

      # keys
      bind '|' split-window -h -c "#{pane_current_path}"
      bind - split-window -v -c "#{pane_current_path}"
      bind c new-window -c "#{pane_current_path}"
      bind -r H resize-pane -L 5
      bind -r J resize-pane -D 5
      bind -r K resize-pane -U 5
      bind -r L resize-pane -R 5

      # copy mode (wl-copy)
      bind v copy-mode
      bind -T copy-mode-vi v send -X begin-selection
      bind -T copy-mode-vi C-v send -X rectangle-toggle
      bind -T copy-mode-vi y send -X copy-pipe-and-cancel "wl-copy"
      bind -T copy-mode-vi MouseDragEnd1Pane send -X copy-pipe-and-cancel "wl-copy"

      # seamless Ctrl+h/j/k/l between nvim splits and tmux panes (pairs with nvim core/tmux.lua)
      is_vim="ps -o state= -o comm= -t '#{pane_tty}' | grep -iqE '^[^TXZ ]+ +(\\S+\\/)?g?\\.?(view|l?n?vim?x?|fzf)(diff)?(-wrapped)?$'"
      bind -n C-h if-shell "$is_vim" "send-keys C-h" "select-pane -L"
      bind -n C-j if-shell "$is_vim" "send-keys C-j" "select-pane -D"
      bind -n C-k if-shell "$is_vim" "send-keys C-k" "select-pane -U"
      bind -n C-l if-shell "$is_vim" "send-keys C-l" "select-pane -R"
      bind -T copy-mode-vi C-h select-pane -L
      bind -T copy-mode-vi C-j select-pane -D
      bind -T copy-mode-vi C-k select-pane -U
      bind -T copy-mode-vi C-l select-pane -R
      bind C-l send-keys C-l        # prefix+Ctrl+l = clear screen

      # colors come from matugen (generated file, -q = ignore if missing)
      source-file -q ~/.config/tmux/colors.conf
    '';
  };
}

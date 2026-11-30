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
          set -g @floax-border-color '#fabd2f'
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

      # sharp look
      set -g status on
      set -g status-position top
      set -g status-justify left
      set -g status-left-length 80
      set -g status-right-length 100
      set -g window-status-separator ""
      set -g pane-border-lines single
      set -g popup-border-lines single
      set -g menu-border-lines single

      # gruvbox palette used by the statusline below
      set -g @c_primary "#fabd2f"
      set -g @c_on_primary "#1d2021"
      set -g @c_secondary "#8ec07c"
      set -g @c_on_secondary "#1d2021"
      set -g @c_tertiary "#d3869b"
      set -g @c_on_tertiary "#1d2021"
      set -g @c_bar "#282828"
      set -g @c_seg "#4e4324"
      set -g @c_fg "#ebdbb2"
      set -g @c_dim "#bdae93"
      set -g @c_outline "#928374"

      # same flat, icon-free layout as the nvim statusline (core/statusline.lua):
      #   [ MODE ][ dir ] windows ........ host :: command [ time ][ date ]
      # mode block colors follow nvim: Normal = primary, Insert = tertiary (prefix held), Visual = secondary (copy mode)
      set -g @m_bg "#{?client_prefix,#{@c_tertiary},#{?pane_in_mode,#{@c_secondary},#{@c_primary}}}"
      set -g @m_fg "#{?client_prefix,#{@c_on_tertiary},#{?pane_in_mode,#{@c_on_secondary},#{@c_on_primary}}}"
      set -g @m_label "#{?client_prefix, PREFIX ,#{?pane_in_mode, COPY , #S }}"

      set -g status-left "#[bg=#{E:@m_bg},fg=#{E:@m_fg},bold]#{E:@m_label}#[bg=#{@c_seg},fg=#{@c_fg},nobold] #{b:pane_current_path} #[bg=#{@c_bar},fg=#{@c_dim}] "
      set -g status-right "#[bg=#{@c_bar},fg=#{@c_dim}]#h :: #{pane_current_command} #[bg=#{@c_seg},fg=#{@c_fg}] %H:%M #[bg=#{E:@m_bg},fg=#{E:@m_fg},bold] %d %b "

      # windows sit flat on the bar, the current one is bold in the mode color
      set -g window-status-format " #I #W#{?window_zoomed_flag, #[fg=#{@c_outline}]zoom,} "
      set -g window-status-current-format "#[fg=#{E:@m_bg},bold,nounderscore] #I #W#{?window_zoomed_flag, #[fg=#{@c_outline}]zoom,} "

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

      # gruvbox dark hard
      set -g status-style "bg=#282828,fg=#bdae93"
      set -g window-status-style "fg=#bdae93,bg=#282828"
      set -g window-status-current-style "bg=#282828,none"
      set -g window-status-activity-style "fg=#d3869b,bg=#282828"
      set -g window-status-bell-style "fg=#fb4934,bg=#282828,bold"
      set -g pane-border-style "fg=#504945"
      set -g pane-active-border-style "fg=#fabd2f"
      set -g display-panes-colour "#8ec07c"
      set -g display-panes-active-colour "#fabd2f"
      set -g message-style "bg=#3c3836,fg=#ebdbb2"
      set -g message-command-style "bg=#3c3836,fg=#fabd2f"
      set -g mode-style "bg=#5b4c25,fg=#fabd2f"
      set -g clock-mode-colour "#fabd2f"
      set -g menu-style "bg=#3c3836,fg=#ebdbb2"
      set -g menu-selected-style "bg=#fabd2f,fg=#1d2021"
      set -g menu-border-style "fg=#504945"
      set -g popup-style "bg=#282828"
      set -g popup-border-style "fg=#504945"
    '';
  };
}

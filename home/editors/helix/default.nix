{pkgs, ...}: let
  p = import ../../theme/palette.nix;
in {
  home.packages = with pkgs; [
    clang-tools # clangd + clang-format: C / C++
    rust-analyzer
    rustfmt # rust-analyzer formats via this
    gopls
    go # gopls formats via `gofmt`, bundled with the go toolchain
    haskell-language-server
    ormolu # explicit Haskell formatter (HLS's own formatting is inconsistent)
    vscode-langservers-extracted # html/css/json language servers
    typescript-language-server
    typescript
    pyright # python
    ruff
    prettier # formatter for html/css/json/js/ts
    taplo # TOML: LSP + native formatting
    nil # Nix language server
    nixpkgs-fmt # explicit Nix formatter (nil doesn't format on its own)
  ];

  programs.helix = {
    enable = true;

    themes.gotham = {
      "ui.background" = {bg = p.bg;};
      "ui.text" = p.fg;
      "ui.text.focus" = {fg = p.fg; bg = p.surface;};
      "ui.cursor" = {fg = p.bg; bg = p.fgDim;};
      "ui.cursor.primary" = {fg = p.bg; bg = p.fg;};
      "ui.cursor.match" = {fg = p.cyan; modifiers = ["bold" "underlined"];};
      "ui.selection" = {bg = p.border;};
      "ui.cursorline.primary" = {bg = p.bgAlt;};
      "ui.linenr" = {fg = p.muted;};
      "ui.linenr.selected" = {fg = p.cyan; modifiers = ["bold"];};
      "ui.statusline" = {fg = p.fgDim; bg = p.bgAlt;};
      "ui.statusline.inactive" = {fg = p.muted; bg = p.bgAlt;};
      "ui.statusline.normal" = {fg = p.bg; bg = p.cyan; modifiers = ["bold"];};
      "ui.statusline.insert" = {fg = p.bg; bg = p.orange; modifiers = ["bold"];};
      "ui.statusline.select" = {fg = p.bg; bg = p.green; modifiers = ["bold"];};
      "ui.popup" = {fg = p.fg; bg = p.bgAlt;};
      "ui.window" = {fg = p.border;};
      "ui.help" = {fg = p.fg; bg = p.bgAlt;};
      "ui.menu" = {fg = p.fgDim; bg = p.bgAlt;};
      "ui.menu.selected" = {fg = p.fg; bg = p.primaryContainer;};
      "ui.virtual.whitespace" = {fg = p.border;};
      "ui.virtual.ruler" = {bg = p.bgAlt;};
      "ui.virtual.inlay-hint" = {fg = p.muted;};
      "ui.virtual.indent-guide" = {fg = p.border;};

      comment = {fg = p.outline; modifiers = ["italic"];};
      keyword = p.magenta;
      "keyword.control" = p.magenta;
      "keyword.directive" = p.orange;
      operator = p.fgDim;
      punctuation = p.fgDim;
      string = p.green;
      "string.regexp" = p.orange;
      "string.special" = p.cyan;
      constant = p.orange;
      "constant.numeric" = p.yellow;
      "constant.builtin" = p.orange;
      "constant.character.escape" = p.cyan;
      type = p.yellow;
      "type.builtin" = p.yellow;
      function = p.blue;
      "function.macro" = p.cyan;
      variable = p.fg;
      "variable.builtin" = p.orange;
      "variable.parameter" = p.fg;
      namespace = p.cyan;
      attribute = p.cyan;
      tag = p.blue;
      label = p.cyan;
      constructor = p.yellow;

      "markup.heading" = {fg = p.cyan; modifiers = ["bold"];};
      "markup.bold" = {modifiers = ["bold"];};
      "markup.italic" = {modifiers = ["italic"];};
      "markup.link.url" = {fg = p.cyan; modifiers = ["underlined"];};
      "markup.link.text" = p.blue;
      "markup.raw" = p.green;
      "markup.quote" = p.outline;

      "diff.plus" = p.green;
      "diff.minus" = p.red;
      "diff.delta" = p.yellow;

      error = p.red;
      warning = p.yellow;
      info = p.blue;
      hint = p.cyan;
      "diagnostic.error" = {underline = {style = "curl"; color = p.red;};};
      "diagnostic.warning" = {underline = {style = "curl"; color = p.yellow;};};
      "diagnostic.info" = {underline = {style = "curl"; color = p.blue;};};
      "diagnostic.hint" = {underline = {style = "curl"; color = p.cyan;};};
    };
    settings = {
      theme = "gotham";
      editor = {
        true-color = true;
        color-modes = true;
        auto-format = true;
        line-number = "relative";
        cursor-shape = {
          normal = "block";
          insert = "bar";
          select = "underline";
        };
        lsp = {
          display-color-swatches = true;
        };
        soft-wrap = {
          enable = true;
          max-wrap = 25; # max characters allowed to be wrapped over the view width
          max-indent-retain = 40; # retain up to this much indentation on wrapped lines
          wrap-indicator = "↪ "; # shown at the start of a wrapped (continuation) line
        };
      };
    };

    languages = {
      language-server = {
        clangd.command = "clangd";
        rust-analyzer.command = "rust-analyzer";
        gopls.command = "gopls";
        haskell-language-server = {
          command = "haskell-language-server-wrapper";
          args = ["lsp"];
        };
        vscode-html-language-server = {
          command = "vscode-html-language-server";
          args = ["--stdio"];
        };
        vscode-css-language-server = {
          command = "vscode-css-language-server";
          args = ["--stdio"];
        };
        vscode-json-language-server = {
          command = "vscode-json-language-server";
          args = ["--stdio"];
        };
        typescript-language-server = {
          command = "typescript-language-server";
          args = ["--stdio"];
        };
        taplo = {
          command = "taplo";
          args = ["lsp" "stdio"];
        };
        pyright = {
          command = "pyright-langserver";
          args = ["--stdio"];
        };

        ruff = {
          command = "ruff";
          args = ["server"];
        };
        nil.command = "nil";
      };

      language = [
        {
          name = "c";
          language-servers = ["clangd"];
        }
        {
          name = "cpp";
          language-servers = ["clangd"];
        }
        {
          name = "rust";
          language-servers = ["rust-analyzer"];
        }
        {
          name = "go";
          language-servers = ["gopls"];
        }
        {
          name = "haskell";
          language-servers = ["haskell-language-server"];
          formatter = {command = "ormolu";};
        }
        {
          name = "html";
          language-servers = ["vscode-html-language-server"];
          formatter = {
            command = "prettier";
            args = ["--parser" "html"];
          };
        }
        {
          name = "css";
          language-servers = ["vscode-css-language-server"];
          formatter = {
            command = "prettier";
            args = ["--parser" "css"];
          };
        }
        {
          name = "javascript";
          language-servers = ["typescript-language-server"];
          formatter = {
            command = "prettier";
            args = ["--parser" "babel"];
          };
        }
        {
          name = "typescript";
          language-servers = ["typescript-language-server"];
          formatter = {
            command = "prettier";
            args = ["--parser" "typescript"];
          };
        }
        {
          name = "toml";
          language-servers = ["taplo"];
        }
        {
          name = "json";
          language-servers = ["vscode-json-language-server"];
          formatter = {
            command = "prettier";
            args = ["--parser" "json"];
          };
        }
        {
          name = "python";
          language-servers = [
            "ruff"
            "pyright"
          ];
          formatter = {
            command = "ruff";
            args = ["format" "-"];
          };
        }
        {
          name = "nix";
          language-servers = ["nil"];
          formatter = {command = "nixpkgs-fmt";};
        }
      ];
    };
  };
}

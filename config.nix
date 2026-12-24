# nvf module: your editor configuration. Edit here, then rebuild/run the package.
{
  pkgs,
  lib,
  ...
}:
{
  config.vim = {
    viAlias = true;
    vimAlias = true;

    enableLuaLoader = true;

    extraPackages = with pkgs; [
      tree-sitter
    ];

    globals = {
      mapleader = " ";
      maplocalleader = "\\";
    };

    keymaps = [
      {
        key = "<leader>e";
        mode = "n";
        silent = true;
        action = "<cmd>Neotree toggle<CR>";
        desc = "Toggle File Explorer";
      }
    ];

    options = {
      number = true;
      relativenumber = true;
      shiftwidth = 2;
      tabstop = 2;
      expandtab = true;
      autoindent = true;
      smartindent = true;
      wrap = false;
      ignorecase = true;
      smartcase = true;
      cursorline = true;
      termguicolors = true;
      signcolumn = "yes";
      scrolloff = 4;
      sidescrolloff = 8;
      undofile = true;
    };

    clipboard = {
      enable = true;
      providers.wl-copy.enable = !pkgs.stdenv.hostPlatform.isDarwin;
      providers.wl-copy.package = pkgs.wl-clipboard-rs;
      registers = "unnamedplus";
    };

    theme = {
      enable = true;
      name = "tokyonight";
      style = "moon";
    };

    statusline.lualine = {
      enable = true;
      setupOpts.options.theme = "tokyonight";
    };

    binds.whichKey.enable = true;
    notify.nvim-notify.enable = true;
    ui = {
      colorizer = {
        enable = true;
      };
      noice = {
        enable = true;
        setupOpts = {
          lsp = {
            signature.enabled = true;
          };
        };
      };
    };
    visuals = {
      nvim-web-devicons.enable = true;
      indent-blankline.enable = true;
    };

    filetree.neo-tree.enable = true;
    telescope.enable = true;
    autocomplete.blink-cmp = {
      enable = true;
      friendly-snippets.enable = true;
      setupOpts.signature.enabled = false;
    };
    autopairs.nvim-autopairs.enable = true;

    # Git integration
    git = {
      enable = true;
      gitsigns.enable = true;
    };

    treesitter = {
      enable = true;
      indent.enable = true;
      grammars = with pkgs.vimPlugins.nvim-treesitter.builtGrammars; [
        git_config
        git_rebase
        gitattributes
        gitcommit
        gitignore
      ];
    };

    lsp = {
      enable = true;
      inlayHints.enable = true;
      formatOnSave = true;
      trouble.enable = true;
      presets.harper.enable = true;
      lspSignature.enable = false;
    };

    languages = {
      enableTreesitter = true;
      enableFormat = true;
      enableExtraDiagnostics = true;
      html.enable = true;
      html.extraDiagnostics.enable = true;

      nix = {
        enable = true;
        format.type = [ "nixfmt" ];
        lsp.servers = [ "nixd" ];
      };
      yaml = {
        enable = true;
        lsp.enable = false;
        format.enable = false;
      };
      qml = {
        enable = true;
        lsp.enable = true;
        format.enable = true;
        treesitter.enable = true;
      };
      python.enable = true;
      rust.enable = true;
      lua.enable = true;
      bash.enable = true;
      markdown.enable = true;
    };

    formatter.conform-nvim = {
      enable = true;
      presets.prettier.enable = lib.mkForce false;
      presets.qmlformat.enable = true;
      setupOpts = {
        formatters_by_ft = {
          yaml = [ "yamlfmt" ];
        };
        default_format_opts.stop_after_first = true;

        formatters = {
          treefmt = {
            require_cwd = false;
          };
          alejandra.command = "${pkgs.alejandra}/bin/alejandra";
          yamlfmt = {
            command = lib.getExe pkgs.yamlfmt;
          };
        };
        format_on_save = {
          timeout_ms = 500;
          lsp_format = "fallback";
        };
      };
    };

    augroups = [
      {
        name = "QmlIndent";
        clear = true;
      }
    ];

    autocmds = [
      {
        event = [ "FileType" ];
        pattern = [
          "qml"
          "qmljs"
        ];
        group = "QmlIndent";
        callback = lib.generators.mkLuaInline ''
          function()
            vim.bo.indentexpr = ""
            vim.bo.smartindent = false
            vim.bo.cindent = true

            -- Prevent "property: value" from being treated as a C label (which snaps to column 0)
            vim.bo.cinkeys = "0{,0},0),0],!^F,o,O,e"
            vim.bo.cinoptions = "L0"

            -- Match qmlformat's default 4-space indentation
            vim.bo.expandtab = true
            vim.bo.shiftwidth = 4
            vim.bo.tabstop = 4
            vim.bo.softtabstop = 4
          end
        '';
      }
    ];

  };
}

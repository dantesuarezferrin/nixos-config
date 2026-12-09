{ pkgs, ... }: {
  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    opts = {
      number = true;
      relativenumber = true;
      tabstop = 4;
      shiftwidth = 4;
      softtabstop = 4;
      expandtab = true;
      smartindent = true;
      termguicolors = true;
      clipboard = "unnamedplus";
      cursorline = true;
      signcolumn = "yes";
      scrolloff = 8;
      ignorecase = true;
      smartcase = true;
    };

    globals.mapleader = " ";

    highlight = {
      Normal = { fg = "#e4e4e8"; bg = "#141416"; };
      NormalNC = { fg = "#e4e4e8"; bg = "#141416"; };
      NormalFloat = { fg = "#e4e4e8"; bg = "#1e1e22"; };
      FloatBorder = { fg = "#9e2a3b"; bg = "#1e1e22"; };
      SignColumn = { fg = "#8e8e98"; bg = "#141416"; };
      LineNr = { fg = "#6e6e78"; bg = "#141416"; };
      CursorLineNr = { fg = "#c93b4b"; bg = "#1e1e22"; bold = true; };
      CursorLine = { bg = "#1e1e22"; };
      Visual = { bg = "#5e1923"; };
      StatusLine = { fg = "#e4e4e8"; bg = "#1e1e22"; };
      StatusLineNC = { fg = "#8e8e98"; bg = "#141416"; };
      VertSplit = { fg = "#323238"; bg = "#141416"; };
      WinSeparator = { fg = "#323238"; bg = "#141416"; };
      Search = { fg = "#141416"; bg = "#c93b4b"; };
      IncSearch = { fg = "#141416"; bg = "#e04858"; };
      Pmenu = { fg = "#e4e4e8"; bg = "#1e1e22"; };
      PmenuSel = { fg = "#e4e4e8"; bg = "#9e2a3b"; };
      Statement = { fg = "#c93b4b"; };
      Keyword = { fg = "#c93b4b"; };
      Function = { fg = "#e4e4e8"; bold = true; };
      String = { fg = "#9ea894"; };
      Comment = { fg = "#757580"; italic = true; };
    };

    plugins = {
      treesitter = {
        enable = true;
        settings = {
          highlight.enable = true;
          indent.enable = true;
        };
      };

      lsp = {
        enable = true;
        servers = {
          clangd.enable = true;
          pyright.enable = true;
          nil_ls.enable = true;
          texlab.enable = true;
        };
      };

      cmp = {
        enable = true;
        autoEnableSources = true;
        settings = {
          sources = [
            { name = "nvim_lsp"; }
            { name = "path"; }
            { name = "buffer"; }
          ];
          mapping = {
            "<C-Space>" = "cmp.mapping.complete()";
            "<CR>" = "cmp.mapping.confirm({ select = true })";
            "<Tab>" = "cmp.mapping.select_next_item()";
            "<S-Tab>" = "cmp.mapping.select_prev_item()";
          };
        };
      };

      telescope = {
        enable = true;
        keymaps = {
          "<leader>ff" = "find_files";
          "<leader>fg" = "live_grep";
          "<leader>fb" = "buffers";
        };
      };

      vimtex = {
        enable = true;
        settings = {
          view_method = "zathura";
          compiler_method = "latexmk";
        };
      };

      nvim-autopairs = {
        enable = true;
      };

      alpha = {
        enable = true;
        theme = "dashboard";
      };

    };
    
    extraPackages = with pkgs; [
      ripgrep
      fd
      wl-clipboard
    ];
  };
}

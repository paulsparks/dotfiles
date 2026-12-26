let
  selectOpts = ''
    {
      behavior = cmp.SelectBehavior.Insert
    }
  '';
in
  {pkgs, ...}: {
    plugins = {
      cmp = {
        enable = true;
        settings = {
          autoEnableSources = true;
          performance = {
            debounce = 150;
          };
          sources = [
            {name = "path";}
            {
              name = "nvim_lsp";
              keywordLength = 1;
            }
            {
              name = "buffer";
              keywordLength = 3;
            }
            {name = "luasnip";}
          ];

          snippet.expand = "function(args) require('luasnip').lsp_expand(args.body) end";
          formatting = {
            fields = [
              "abbr"
              "kind"
              "menu"
            ];
            # format = lspkindFormat;
          };

          mapping = {
            "<Up>" = "cmp.mapping.select_prev_item(${selectOpts})";
            "<Down>" = "cmp.mapping.select_next_item(${selectOpts})";

            "<C-p>" = "cmp.mapping.select_prev_item(${selectOpts})";
            "<C-n>" = "cmp.mapping.select_next_item(${selectOpts})";

            "<C-u>" = "cmp.mapping.scroll_docs(-4)";
            "<C-d>" = "cmp.mapping.scroll_docs(4)";

            "<C-e>" = "cmp.mapping.abort()";
            "<C-y>" = "cmp.mapping.confirm({select = true})";
            "<CR>" = "cmp.mapping.confirm({select = false})";

            "<C-f>" = ''
              cmp.mapping(
                function(fallback)
                  if require("luasnip").jumpable(1) then
                    require("luasnip").jump(1)
                  else
                    fallback()
                  end
                end,
                { "i", "s" }
              )
            '';

            "<C-b>" = ''
              cmp.mapping(
                function(fallback)
                  if require("luasnip").jumpable(-1) then
                    require("luasnip").jump(-1)
                  else
                    fallback()
                  end
                end,
                { "i", "s" }
              )
            '';

            "<Tab>" = ''
              cmp.mapping(
                function(fallback)
                  local col = vim.fn.col('.') - 1

                  if cmp.visible() then
                    cmp.select_next_item({ behavior = cmp.SelectBehavior.Insert })
                  elseif col == 0 or vim.fn.getline('.'):sub(col, col):match('%s') then
                    fallback()
                  else
                    cmp.complete()
                  end
                end,
                { "i", "s" }
              )
            '';

            "<S-Tab>" = ''
              cmp.mapping(
                function(fallback)
                  if cmp.visible() then
                    cmp.select_prev_item({ behavior = cmp.SelectBehavior.Insert })
                  else
                    fallback()
                  end
                end,
                { "i", "s" }
              )
            '';
          };
          window = {
            completion = {
              border = "rounded";
              winhighlight = "Normal:Normal,FloatBorder:Normal,CursorLine:Visual,Search:None";
              zindex = 1001;
              scrolloff = 0;
              colOffset = 0;
              sidePadding = 1;
              scrollbar = true;
            };
            documentation = {
              border = "rounded";
              winhighlight = "Normal:Normal,FloatBorder:Normal,CursorLine:Visual,Search:None";
              zindex = 1001;
              maxHeight = 20;
            };
          };
        };
      };
      cmp-nvim-lsp.enable = true;
      lspkind.enable = true;
      lspkind.cmp.enable = true;
      luasnip.enable = true;
      cmp-buffer.enable = true;
      cmp-path.enable = true;
      cmp-treesitter.enable = true;
      dap.enable = true;
      none-ls = {
        enable = true;
        sources.formatting = {
          alejandra.enable = true;
          hclfmt.enable = true;
          just.enable = true;
          opentofu_fmt.enable = true;
          prettier.enable = true;
          rubocop.enable = true;
          sqlformat.enable = true;
          stylua.enable = true;
          yamlfmt.enable = true;
        };
        sources.diagnostics = {
          trivy.enable = true;
          yamllint.enable = true;
        };
      };

      conform-nvim = {
        enable = true;
        settings = {
          format_on_save = {
            lsp_format = "fallback";
            timeout_ms = 500;
          };
          notify_on_error = true;

          formatters_by_ft = {
            css = ["prettier"];
            html = ["prettier"];
            json = ["prettier"];
            just = ["just"];
            lua = ["stylua"];
            nix = ["alejandra"];
            ruby = ["rubocop"];
            terraform = ["tofu_fmt"];
            tf = ["tofu_fmt"];
            yaml = ["yamlfmt"];
          };
        };
      };

      lsp = {
        enable = true;
        inlayHints = true;
        keymaps = {
          # Neovim already provides [d / ]d (prev/next diagnostic) and <C-w>d (float);
          # <leader>cd (float) and <leader>cD (Trouble) are defined in keys.nix.
          diagnostic = {
            "<leader>cl" = "setloclist";
          };
          # gd / gr / gI / gy are defined globally in keys.nix via fzf-lua.
          lspBuf = {
            "K" = "hover";
            "gD" = "declaration";
            "<leader>ca" = "code_action";
            "<leader>cr" = "rename";
            "<leader>wl" = "list_workspace_folders";
            "<leader>wr" = "remove_workspace_folder";
            "<leader>wa" = "add_workspace_folder";
          };
        };
        preConfig = ''
          vim.diagnostic.config({
            virtual_text = false,
            severity_sort = true,
            float = {
              border = 'rounded',
              source = true,
            },
          })

          -- Rounded borders for hover / signature help / other floats (nvim 0.11+)
          vim.o.winborder = 'rounded'
        '';
        postConfig = ''
          local signs = { Error = " ", Warn = " ", Hint = " ", Info = " " }
          local text = {}
          for type, icon in pairs(signs) do
            text[vim.diagnostic.severity[type:upper()]] = icon
          end
          vim.diagnostic.config({ signs = { text = text } })
        '';
        servers = {
          jsonls.enable = true;
          marksman.enable = true;
          nil_ls = {
            enable = true;
            # Fetch missing flake inputs automatically instead of prompting every time
            settings.nix.flake.autoArchive = true;
          };
          nixd.enable = true;
          yamlls.enable = true;
          taplo.enable = true;
        };
      };

      trouble = {
        enable = true;
      };
    };
  }

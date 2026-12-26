{pkgs, ...}: {
  plugins = {
    bacon.enable = true;
    conform-nvim = {
      enable = true;
      settings = {formatters_by_ft.rust = ["rustfmt"];};
    };
    rustaceanvim = {
      enable = true;
      settings = {
        # Debug Rust via lldb-dap (used by the <leader>d* DAP keymaps / :RustLsp debuggables)
        dap.adapter = {
          type = "executable";
          name = "lldb";
          command = "${pkgs.lldb}/bin/lldb-dap";
        };
        tools.enable_clippy = true;
        server = {
          default_settings = {
            inlayHints = {lifetimeElisionHints = {enable = "always";};};
            rust-analyzer = {
              cargo = {allFeatures = true;};
              check = {command = "clippy";};
              files = {excludeDirs = ["target" ".git" ".cargo" ".github" ".direnv"];};
            };
          };
        };
      };
    };
  };
}

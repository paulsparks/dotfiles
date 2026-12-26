{ pkgs, ... }:

# Neovim configuration based on https://github.com/fred-drake/neovim
# The base config lives in ./nixvim, with every language profile enabled.
{
  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    imports = [
      ./nixvim
      ./nixvim/rust
      ./nixvim/csharp
      ./nixvim/golang
      ./nixvim/python
      ./nixvim/javascript
      ./nixvim/iac
    ];

    extraPackages = with pkgs; [
      sops
      ansible-lint
      # Only rust-analyzer: cargo/rustc/clippy/rustfmt come from rustup so each
      # project's rust-toolchain.toml (targets, components) is respected.
      rust-analyzer
    ];
  };
}

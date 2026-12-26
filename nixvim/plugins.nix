{pkgs, ...}: {
  extraPlugins = with pkgs.vimPlugins; [
    vim-dadbod # DB client
    vim-dadbod-completion # DB completion
    vim-dadbod-ui # DB UI
    vim-tmux-navigator # tmux navigation
    outline-nvim # Document outliner
  ];

  extraConfigLua = ''
    require("notify").setup({
      background_colour = "#000000",
    })

    require("outline").setup {}
  '';
}

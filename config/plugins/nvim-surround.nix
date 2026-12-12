{
  plugins.nvim-surround = {
    enable = true;
    # As of nvim-surround v4 the `keymaps` option was removed from setup();
    # keymaps are now plain `vim.keymap.set` bindings to the plugin's <Plug> maps.
    lazyLoad.settings.event = [
      "BufReadPost"
      "BufNewFile"
    ];
  };

  # Must be set before the plugin loads (init.lua runs before BufReadPost).
  extraConfigLua = ''
    vim.g.nvim_surround_no_visual_mappings = true
  '';

  keymaps = [
    {
      mode = "x";
      key = "gs";
      action = "<Plug>(nvim-surround-visual)";
      options = {
        desc = "Add a surrounding pair around a visual selection";
      };
    }
    {
      mode = "x";
      key = "gS";
      action = "<Plug>(nvim-surround-visual-line)";
      options = {
        desc = "Add a surrounding pair around a visual selection, on new lines";
      };
    }
  ];
}

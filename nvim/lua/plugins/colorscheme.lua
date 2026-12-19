return {
  {
    'sainnhe/everforest',
    lazy = false,
    priority = 1000,
    init = function()
      vim.g.everforest_background = 'medium'
      vim.g.everforest_enable_italic = 0
      vim.g.everforest_disable_italic_comment = 1
      vim.g.everforest_better_performance = 1
    end,
    config = function()
      vim.o.background = 'dark'
      vim.cmd.colorscheme 'everforest'
    end,
  },
}

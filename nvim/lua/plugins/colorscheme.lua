-- Everforest by sainnhe: https://github.com/sainnhe/everforest
-- Options: `:help everforest.txt`
return {
  {
    'sainnhe/everforest',
    lazy = false,
    priority = 1000,
    config = function()
      vim.g.everforest_background = 'medium' -- 'hard' | 'medium' | 'soft'
      vim.g.everforest_enable_italic = 0
      vim.g.everforest_disable_italic_comment = 1 -- matches your old Nord setup (no italics)
      vim.g.everforest_better_performance = 1

      vim.o.background = 'dark'
      vim.cmd.colorscheme 'everforest'
    end,
  },
}

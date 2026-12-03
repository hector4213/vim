return {
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local lualine = require("lualine")

      -- Custom mode display for Evil (Vim modes)
      local function evil_mode()
        local mode_map = {
          n = "NORMAL",
          i = "INSERT",
          v = "VISUAL",
          V = "V-LINE",
          [""] = "V-BLOCK",
          c = "COMMAND",
          R = "REPLACE",
          t = "TERMINAL",
        }
        local current_mode = vim.fn.mode()
        return " " .. (mode_map[current_mode] or current_mode)
      end

      lualine.setup({
        options = {
          theme = "auto",
          icons_enabled = true,
          component_separators = { "│", "│" },
          section_separators = { "", "" },
        },
        sections = {
          lualine_a = {
            { evil_mode, color = { gui = "bold" }, separator = { left = "", right = "" } },
          },
          lualine_b = { "branch", "diff" },
          lualine_c = { { "filename", path = 1 } },
          lualine_x = { "diagnostics", "encoding", "fileformat", "filetype" },
          lualine_y = { "progress" },
          lualine_z = { { "location", separator = { left = "", right = "" } } },
        },
        inactive_sections = {
          lualine_a = {},
          lualine_b = {},
          lualine_c = { "filename" },
          lualine_x = { "location" },
          lualine_y = {},
          lualine_z = {},
        },
      })
    end,
  },
}

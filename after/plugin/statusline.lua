local c = require("cj.palette")

local function mode_theme(accent)
  return {
    a = { fg = c.crust, bg = accent, gui = "bold" },
    b = { fg = c.subtext1, bg = c.surface0 },
    c = { fg = c.subtext0, bg = c.mantle },
  }
end

require("lualine").setup({
  options = {
    theme = {
      normal = mode_theme(c.yellow),
      insert = mode_theme(c.green),
      visual = mode_theme(c.mauve),
      replace = mode_theme(c.red),
      command = mode_theme(c.blue),
      terminal = mode_theme(c.teal),
      inactive = mode_theme(c.surface2),
    },
    globalstatus = true,
    component_separators = "",
    section_separators = { left = "", right = "" },
    disabled_filetypes = {
      statusline = { "alpha" },
      winbar = { "alpha", "NvimTree", "Trouble", "help", "qf", "terminal", "TelescopePrompt", "packer" },
    },
    refresh = { statusline = 1000, winbar = 1000 },
  },
  sections = {
    lualine_a = { { "mode", padding = { left = 2, right = 1 } } },
    lualine_b = {
      { "branch", icon = "" },
      { "diff", symbols = { added = "+", modified = "~", removed = "−" } },
    },
    lualine_c = {
      { "filename", path = 1, symbols = { modified = "●", readonly = "", unnamed = "Untitled" } },
      { "diagnostics", symbols = { error = "● ", warn = "● ", info = "● ", hint = "● " } },
    },
    lualine_x = {
      {
        function() return "REC @" .. vim.fn.reg_recording() end,
        cond = function() return vim.fn.reg_recording() ~= "" end,
        color = { fg = c.red },
      },
      { "searchcount" },
      { "filetype", colored = false, color = { fg = c.subtext0 } },
    },
    lualine_y = { "progress" },
    lualine_z = { { "location", padding = { left = 1, right = 2 } } },
  },
  winbar = {
    lualine_c = {
      { "filename", path = 1, color = { fg = c.subtext0, bg = c.base }, symbols = { modified = "●", readonly = "", unnamed = "Untitled" } },
    },
  },
  inactive_winbar = {
    lualine_c = { { "filename", path = 1, color = { fg = c.overlay0, bg = c.base } } },
  },
  extensions = { "nvim-tree", "quickfix", "fugitive" },
})

vim.diagnostic.config({
  severity_sort = true,
  update_in_insert = false,
  virtual_text = { prefix = "●", spacing = 2, source = "if_many" },
  float = { border = "rounded", source = true },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "●",
      [vim.diagnostic.severity.WARN] = "●",
      [vim.diagnostic.severity.INFO] = "●",
      [vim.diagnostic.severity.HINT] = "●",
    },
  },
})

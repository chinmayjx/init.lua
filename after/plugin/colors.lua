function TransparentTheme(opts)
  require(opts.module).setup({
    disable_background = true,
    transparent_background = true,
    transparent = true
  })
  vim.cmd.colorscheme(opts.theme)
  local groups = {
    'Normal',
    'NormalNC',
    'NormalFloat',
    'LineNr',
    'SignColumn',
    'TelescopeNormal',
    'TelescopeBorder',
    'TelescopePromptNormal',
    'DiagnosticVirtualTextError',
    'DiagnosticVirtualTextWarn',
    'DiagnosticVirtualTextHint',
    'DiagnosticVirtualTextInfo'
  }
  for i = 1, #groups do
    local x = vim.api.nvim_get_hl(0, { name = groups[i] })
    vim.api.nvim_set_hl(0, groups[i], vim.tbl_extend("force", x, { bg = "none" }))
  end
end

-- TransparentTheme({ module = "nightfox", theme = "nordfox" })
require("catppuccin").setup({
  flavour = "mocha",
  transparent_background = false,
  term_colors = true,
  color_overrides = { mocha = require("cj.palette") },
  styles = {
    comments = { "italic" },
    conditionals = {},
    keywords = { "italic" },
  },
  integrations = {
    alpha = true,
    cmp = true,
    gitsigns = true,
    nvimtree = true,
    telescope = { enabled = true },
    treesitter = true,
    treesitter_context = true,
    native_lsp = { enabled = true },
  },
  custom_highlights = function(c)
    return {
      NormalFloat = { fg = c.text, bg = c.mantle },
      FloatBorder = { fg = c.surface2, bg = c.mantle },
      FloatTitle = { fg = c.yellow, bg = c.mantle, bold = true },
      WinSeparator = { fg = c.surface0, bg = c.base },
      CursorLine = { bg = "#25292a" },
      CursorLineNr = { fg = c.yellow, bold = true },
      LineNr = { fg = c.surface2 },
      Visual = { bg = "#3c4642", bold = false },
      Search = { fg = c.yellow, bg = c.surface1 },
      IncSearch = { fg = c.crust, bg = c.yellow },
      MatchParen = { fg = c.yellow, bg = c.surface1, bold = true },
      StatusLine = { fg = c.text, bg = c.mantle },
      StatusLineNC = { fg = c.overlay0, bg = c.mantle },
      WinBar = { fg = c.subtext0, bg = c.base },
      WinBarNC = { fg = c.overlay0, bg = c.base },
      CjPath = { fg = c.overlay0 },
      CjFile = { fg = c.text, bold = true },
      CjModified = { fg = c.peach },
      CjDashboardTitle = { fg = c.yellow },
      CjDashboardLabel = { fg = c.green, bold = true },
      CjDashboardMuted = { fg = c.overlay1 },
      CjDashboardRule = { fg = c.surface2 },
      CjDashboardKey = { fg = c.yellow },
      TelescopeNormal = { fg = c.text, bg = c.mantle },
      TelescopeBorder = { fg = c.surface2, bg = c.mantle },
      TelescopePromptNormal = { fg = c.text, bg = c.surface0 },
      TelescopePromptBorder = { fg = c.surface0, bg = c.surface0 },
      TelescopePromptTitle = { fg = c.crust, bg = c.yellow, bold = true },
      TelescopePromptPrefix = { fg = c.yellow, bg = c.surface0 },
      TelescopeResultsTitle = { fg = c.mantle, bg = c.mantle },
      TelescopePreviewTitle = { fg = c.crust, bg = c.green, bold = true },
      TelescopeSelection = { fg = c.text, bg = c.surface0, bold = true },
      TelescopeSelectionCaret = { fg = c.yellow, bg = c.surface0 },
      TelescopeMatching = { fg = c.yellow, bold = true },
      NvimTreeNormal = { fg = c.subtext0, bg = c.mantle },
      NvimTreeNormalNC = { fg = c.subtext0, bg = c.mantle },
      NvimTreeEndOfBuffer = { fg = c.mantle, bg = c.mantle },
      NvimTreeWinSeparator = { fg = c.surface0, bg = c.mantle },
      NvimTreeRootFolder = { fg = c.yellow, bold = true },
      NvimTreeFolderName = { fg = c.subtext1 },
      NvimTreeOpenedFolderName = { fg = c.text, bold = true },
      NvimTreeFolderIcon = { fg = c.yellow },
      NvimTreeIndentMarker = { fg = c.surface2 },
      NvimTreeCursorLine = { bg = c.surface0 },
      TreesitterContext = { bg = c.mantle },
      TreesitterContextLineNumber = { fg = c.overlay1, bg = c.mantle },
      Pmenu = { fg = c.text, bg = c.mantle },
      PmenuSel = { fg = c.text, bg = c.surface1, bold = true },
      PmenuSbar = { bg = c.surface0 },
      PmenuThumb = { bg = c.surface2 },
      DiagnosticVirtualTextError = { fg = c.red, bg = c.base },
      DiagnosticVirtualTextWarn = { fg = c.yellow, bg = c.base },
      DiagnosticVirtualTextInfo = { fg = c.blue, bg = c.base },
      DiagnosticVirtualTextHint = { fg = c.teal, bg = c.base },
    }
  end,
})
vim.o.background = "dark"
vim.cmd.colorscheme("catppuccin-mocha")

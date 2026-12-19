local dashboard = require("alpha.themes.dashboard")

local function text(value, highlight)
  return { type = "text", val = value, opts = { position = "center", hl = highlight } }
end

local function button(shortcut, label, command)
  local item = dashboard.button(shortcut, label, command)
  item.opts.width = 48
  item.opts.hl = "Normal"
  item.opts.hl_shortcut = "CjDashboardKey"
  return item
end

local rule = text(string.rep("─", 48), "CjDashboardRule")

require("alpha").setup({
  layout = {
    {
      type = "group",
      opts = { position = "v_center" },
      val = {
        text("C H I N M A Y   /   W O R K S P A C E", "CjDashboardLabel"),
        { type = "padding", val = 2 },
        text({
          "███╗   ██╗ ███████╗  ██████╗  ██╗   ██╗ ██╗ ███╗   ███╗",
          "████╗  ██║ ██╔════╝ ██╔═══██╗ ██║   ██║ ██║ ████╗ ████║",
          "██╔██╗ ██║ █████╗   ██║   ██║ ██║   ██║ ██║ ██╔████╔██║",
          "██║╚██╗██║ ██╔══╝   ██║   ██║ ╚██╗ ██╔╝ ██║ ██║╚██╔╝██║",
          "██║ ╚████║ ███████╗ ╚██████╔╝  ╚████╔╝  ██║ ██║ ╚═╝ ██║",
          "╚═╝  ╚═══╝ ╚══════╝  ╚═════╝    ╚═══╝   ╚═╝ ╚═╝     ╚═╝",
        }, "CjDashboardTitle"),
        { type = "padding", val = 1 },
        text("A little quieter. A little sharper.", "CjDashboardMuted"),
        { type = "padding", val = 2 },
        rule,
        { type = "padding", val = 1 },
        {
          type = "group",
          opts = { spacing = 1 },
          val = {
            button("<C-p>", "   Find a file"),
            button("SPC t o", "   Recent files"),
            button("SPC t s", "󰱼   Search in project"),
            button(", p", "󰉋   Switch project"),
            button("n", "   New buffer", "<cmd>enew<CR>"),
            button("c", "   Configure", "<cmd>edit " .. vim.fn.fnameescape(vim.fn.stdpath("config") .. "/init.lua") .. "<CR>"),
          },
        },
        { type = "padding", val = 1 },
        rule,
        { type = "padding", val = 1 },
        text(function()
          return vim.fn.fnamemodify(vim.fn.getcwd(), ":~")
        end, "CjDashboardMuted"),
        { type = "padding", val = 1 },
        text("EMBER  /  NVIM " .. tostring(vim.version()), "CjDashboardRule"),
      },
    },
  },
  opts = { margin = 3 },
})

vim.api.nvim_create_user_command("Dashboard", function() require("alpha").start() end, {})

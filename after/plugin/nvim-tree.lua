vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

local defaultWidth = 34
local nvtree = require('nvim-tree')
local api = require('nvim-tree.api')
local tree = api.tree
local cj_telescope = require("cj.telescope")

local function grepInDir()
  local pth = tree.get_node_under_cursor().absolute_path
  if pth == nil then
    return
  end
  if vim.fn.isdirectory(pth) == 0 then
    pth = vim.fs.dirname(pth)
  end
  cj_telescope.liveGrep({ cwd = pth })
end

nvtree.setup({
  on_attach = function(bufnr)
    api.config.mappings.default_on_attach(bufnr)
    local map = function(mode, lhs, rhs)
      SMap(mode, lhs, rhs, { buffer = bufnr, nowait = true })
    end
    map("n", "<leader>s", grepInDir)
  end,
  sync_root_with_cwd = true,
  sort_by = "case_sensitive",
  renderer = {
    root_folder_label = function(path) return "  " .. vim.fn.fnamemodify(path, ":t") .. " /" end,
    group_empty = true,
    highlight_git = "name",
    indent_markers = { enable = true },
    icons = { git_placement = "after", modified_placement = "after" },
  },
  filters = { custom = { "^\\.DS_Store$", "^\\.backups$", "^\\.git$" } },
  modified = { enable = true },
  update_focused_file = { enable = true },
  view = {
    width = defaultWidth,
    side = 'right',
    signcolumn = "no",
    -- preserve_window_proportions = true,
  },
  actions = {
    open_file = {
      -- resize_window = false,
      window_picker = {
        enable = false
      }
    }
  },
  git = {
    ignore = false
  }
})
local wide = false
local WidthToggle = function()
  wide = not wide
  tree.resize(wide and defaultWidth * 2 or defaultWidth)
end

Map("n", "<leader>qq", function() tree.toggle({ path = vim.fn.getcwd() }) end)
Map("n", "<leader>qc", function() tree.open({ find_file = true }) end)
Map("n", "<C-q>", vim.cmd.NvimTreeOpen)
Map("n", "<leader>qw", WidthToggle)

local nvts = require('nvim-treesitter')

nvts.setup()

local ensure_installed = {
  'javascript', 'typescript', 'tsx', 'python', 'c', 'lua', 'vim', 'vimdoc', 'query',
  'json', 'yaml', 'toml', 'bash', 'markdown', 'markdown_inline', 'html', 'css', 'dockerfile', 'sql',
}
local max_filesize = 500 * 1024

local installed = {}
for _, l in ipairs(nvts.get_installed()) do installed[l] = true end
local missing = {}
for _, l in ipairs(ensure_installed) do
  if not installed[l] then
    table.insert(missing, l)
  end
end
if #missing > 0 then pcall(nvts.install, missing) end

local function too_big(buf)
  local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(buf))
  return ok and stats and stats.size > max_filesize
end

vim.api.nvim_create_autocmd('FileType', {
  callback = function(ev)
    local lang = vim.treesitter.language.get_lang(ev.match) or ev.match
    if too_big(ev.buf) then return end
    if not pcall(vim.treesitter.start, ev.buf, lang) then return end
    vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})

local stack = {}

local function select_node(node)
  local sr, sc, er, ec = node:range()
  vim.api.nvim_win_set_cursor(0, { sr + 1, sc })
  vim.cmd('normal! v')
  vim.api.nvim_win_set_cursor(0, { er + 1, math.max(ec - 1, 0) })
end

local function init_selection()
  local node = vim.treesitter.get_node()
  if not node then return end
  stack[vim.api.nvim_get_current_buf()] = { node }
  select_node(node)
end

local function grow(scope)
  local buf = vim.api.nvim_get_current_buf()
  local s = stack[buf]
  if not s or #s == 0 then return init_selection() end
  local node = s[#s]
  local next_node = node:parent()
  if scope then
    while next_node do
      local sr, _, er, _ = next_node:range()
      local psr, _, per, _ = node:range()
      if sr < psr or er > per then break end
      next_node = next_node:parent()
    end
  end
  if not next_node then return select_node(node) end
  table.insert(s, next_node)
  select_node(next_node)
end

local function shrink()
  local buf = vim.api.nvim_get_current_buf()
  local s = stack[buf]
  if not s or #s < 2 then return end
  table.remove(s)
  select_node(s[#s])
end

Map('n', '<leader>v', init_selection)
Map('x', '<M-]>', function() grow(false) end)
Map('x', '<M-}>', function() grow(true) end)
Map('x', '<M-[>', shrink)

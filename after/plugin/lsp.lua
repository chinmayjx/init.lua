local ui_border = 'rounded'

local setupUI = function(opts)
  ui_border = opts.border

  vim.diagnostic.config({
    float = { border = opts.border }
  })
end

local defaultKeymaps = function(opts)
  local buffer = opts.buffer or 0
  local map = function(m, lhs, rhs)
    local key_opts = {
      buffer = buffer,
      desc = "lsp.lua"
    }
    SMap(m, lhs, rhs, key_opts)
  end

  local async = function(fn)
    return function()
      fn({ async = true })
    end
  end

  map('n', 'K', function() vim.lsp.buf.hover({ border = ui_border }) end)
  map('n', 'gd', vim.lsp.buf.definition)
  map('n', 'gD', vim.lsp.buf.declaration)
  map('n', 'gi', vim.lsp.buf.implementation)
  map('n', 'go', vim.lsp.buf.type_definition)
  map('n', 'gs', function() vim.lsp.buf.signature_help({ border = ui_border }) end)
  map('n', '<leader><F2>', vim.lsp.buf.rename)
  map({ 'n', 'v' }, '<leader>ff', async(vim.lsp.buf.format))

  if vim.lsp.buf.range_code_action then
    map('x', '<leader>ca', vim.lsp.buf.range_code_action)
  else
    map('x', '<leader>ca', vim.lsp.buf.code_action)
  end

  map('n', '[d', function() vim.diagnostic.jump({ count = -1, float = true }) end)
  map('n', ']d', function() vim.diagnostic.jump({ count = 1, float = true }) end)
end

local mason = require("mason")
local mason_lspcfg = require("mason-lspconfig")
local neodev = require("neodev")
local cmp_nvim_lsp = require("cmp_nvim_lsp")

setupUI({ border = "rounded" })
mason.setup()
mason_lspcfg.setup({
  ensure_installed = { "pyright", "ts_ls", "lua_ls" }
})
neodev.setup({})

local lsp_capabilities = vim.lsp.protocol.make_client_capabilities()
lsp_capabilities = cmp_nvim_lsp.default_capabilities(lsp_capabilities)

local lsp_attach = function(client, bufnr)
  defaultKeymaps({ buffer = bufnr })
end

vim.lsp.config("*", { capabilities = lsp_capabilities })
-- neodev only hooks the old lspconfig setup() path, so lua_ls needs the Neovim runtime spelled out here.
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
      diagnostics = { globals = { "vim" } },
    },
  },
})
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("CjLspAttach", { clear = true }),
  callback = function(event)
    lsp_attach(vim.lsp.get_client_by_id(event.data.client_id), event.buf)
  end,
})

local lspconfig = require('lspconfig')
-- mason_lspcfg.setup_handlers({
--   function(server_name)
--     lspconfig[server_name].setup({
--       on_attach = lsp_attach,
--       capabilities = lsp_capabilities,
--     })
--   end,
-- })

SMap('n', '<leader>e', vim.diagnostic.open_float)
SMap('n', ']e', function() vim.diagnostic.jump({ count = 1, float = true }) end)
SMap('n', '[e', function() vim.diagnostic.jump({ count = -1, float = true }) end)
SMap({ 'n', 'v' }, '<leader>fg', ":Format<CR>")

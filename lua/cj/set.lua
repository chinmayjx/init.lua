vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.breakindent = true
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.autoread = true

vim.opt.autoindent = true
vim.opt.smartindent = true

vim.o.hlsearch = false
vim.opt.incsearch = true
vim.opt.termguicolors = true

vim.opt.scrolloff = 4
vim.opt.signcolumn = "yes"
vim.o.completeopt = 'menuone,noselect'

vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.timeout = false

vim.opt.mouse = "a"
vim.opt.ww = "<,>,[,],b,s"
vim.opt.wildignore = "*/node_modules/*,*/__pycache__/*"

vim.opt.guicursor = "n-v-c-ci-cr-sm:block,i-ve:ver25,r-o:hor20"

vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.o.foldnestmax = 10
vim.o.foldenable = false

vim.opt.cursorline = true
vim.opt.cursorlineopt = "number,line"
vim.opt.laststatus = 3
vim.opt.showmode = false
vim.opt.showcmd = false
vim.opt.numberwidth = 4
vim.opt.pumheight = 12
vim.opt.winborder = "rounded"
vim.opt.fillchars = { eob = " ", fold = " ", foldopen = "▾", foldclose = "▸", foldsep = " ", vert = "│" }
vim.opt.list = true
vim.opt.listchars = { tab = "  ", trail = "·", nbsp = "␣" }

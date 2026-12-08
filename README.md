# init.lua

My Neovim config, in Lua.

Plugin setup (LSP, completion, treesitter, telescope, nvim-tree, gitsigns and so on) is in `after/plugin/`. The rest of `lua/cj/` is my own:

- `mru.lua`: recent buffers per window, with a picker on Enter
- `session.lua`: per-project sessions, saved in `.cjvim/`
- `run.lua`: run the current file in a terminal split
- `python.lua`, `ts_util.lua`: run the pytest under the cursor, using treesitter
- `ipython.lua`: send the `# --` cell under the cursor to IPython
- `telescope.lua`: ripgrep search and small pickers
- `misc.lua`: a toggle terminal and other small helpers

To use it, clone into `~/.config/nvim` and run `:PackerSync`.

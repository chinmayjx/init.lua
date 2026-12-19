require('trouble').setup({ focus = true })
SMap('n', "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>")
SMap('n', "<leader>xw", "<cmd>Trouble diagnostics toggle<cr>")
SMap('n', "<leader>xd", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>")

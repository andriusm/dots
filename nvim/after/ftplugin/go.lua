vim.opt_local.tabstop = 4

vim.keymap.set("n", "<localleader>e", '<cmd>!go run %<CR>', { buffer = true })
vim.keymap.set("n", "<localleader>r", '<cmd>!go run ./...<CR>', { buffer = true })
vim.keymap.set("n", "<localleader>t", '<cmd>GoTest<CR>', { buffer = true })
vim.keymap.set("n", "<localleader>b", '<cmd>GoBuild<CR>', { buffer = true })
vim.keymap.set("n", "<localleader>j", '<cmd>lua AltGoFile()<CR>', { buffer = true })
vim.keymap.set("n", "<leader>tb", '<cmd>!go test -bench=.<CR>', { buffer = true })

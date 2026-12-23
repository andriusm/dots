vim.opt_local.tabstop = 4
vim.opt_local.colorcolumn = '120'
vim.opt_local.textwidth = 120

vim.keymap.set("n", "<localleader>x", '<cmd>lua DbMigrate()<CR>', { buffer = true })
vim.keymap.set("n", "<localleader>c", '<cmd>lua BundleInstall()<CR>', { buffer = true })
vim.keymap.set("n", "<localleader>j", '<cmd>lua AltRubyFile()<CR>', { buffer = true })
vim.keymap.set("n", "<localleader>m", '<cmd>lua PackwerkPackageFile()<CR>', { buffer = true })
vim.keymap.set("n", "<leader>xp", "<cmd>lua PackwerkCheck()<CR>", { buffer = true })
vim.keymap.set("n", "<leader>ro", "<cmd>lua BundleOutdated()<CR>", { buffer = true })
vim.keymap.set("n", "<leader>fo", require('toolbox.fs').find_owners_of_current_file, { buffer = true })
